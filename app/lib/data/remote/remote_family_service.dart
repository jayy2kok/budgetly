import 'package:budgetly_api_client/budgetly_api_client.dart' as sdk;
import '../../models/family_group.dart';
import '../../models/family_invite.dart';
import '../../models/family_member.dart';
import '../../models/user.dart';
import '../family_service.dart';
import 'api_client.dart';

/// Real API implementation of [FamilyService] backed by the OpenAPI-generated
/// [sdk.FamilyGroupsApi].
class RemoteFamilyService implements FamilyService {
  final sdk.FamilyGroupsApi _api =
      sdk.FamilyGroupsApi(ApiClient.instance.dio, sdk.standardSerializers);

  /// Fetches (or auto-creates) the authenticated user's family group.
  Future<FamilyGroup> getMyFamily() async {
    return _toDomainGroup((await _api.getMyFamily()).data!);
  }

  @override
  Future<FamilyGroup> createFamily(Map<String, dynamic> data) async {
    final result = await _api.createFamily(
      createFamilyRequest: sdk.CreateFamilyRequest(
        (b) {
          b.name = data['name'] as String;
          final avatarInitial = data['avatarInitial'];
          if (avatarInitial != null) b.avatarInitial = avatarInitial as String;
          final defaultCurrency = data['defaultCurrency'];
          if (defaultCurrency != null) {
            b.defaultCurrency = defaultCurrency as String;
          }
          final monthlyBudgetLimit = data['monthlyBudgetLimit'];
          if (monthlyBudgetLimit != null) {
            b.monthlyBudgetLimit = (monthlyBudgetLimit as num).toDouble();
          }
        },
      ),
    );
    return _toDomainGroup(result.data!);
  }

  @override
  Future<FamilyGroup> getFamily(String familyId) async {
    return _toDomainGroup((await _api.getFamily(id: familyId)).data!);
  }

  @override
  Future<FamilyGroup> updateFamily(
      String familyId, Map<String, dynamic> updates) async {
    final result = await _api.updateFamily(
      id: familyId,
      updateFamilyRequest: sdk.UpdateFamilyRequest(
        (b) {
          final name = updates['name'];
          if (name != null) b.name = name as String;
          final avatarInitial = updates['avatarInitial'];
          if (avatarInitial != null) b.avatarInitial = avatarInitial as String;
          final defaultCurrency = updates['defaultCurrency'];
          if (defaultCurrency != null) {
            b.defaultCurrency = defaultCurrency as String;
          }
          final regionFormat = updates['regionFormat'];
          if (regionFormat != null) b.regionFormat = regionFormat as String;
          final expenseAlertsEnabled = updates['expenseAlertsEnabled'];
          if (expenseAlertsEnabled != null) {
            b.expenseAlertsEnabled = expenseAlertsEnabled as bool;
          }
          final monthlyBudgetLimit = updates['monthlyBudgetLimit'];
          if (monthlyBudgetLimit != null) {
            b.monthlyBudgetLimit = (monthlyBudgetLimit as num).toDouble();
          }
        },
      ),
    );
    return _toDomainGroup(result.data!);
  }

  @override
  Future<void> deleteFamily(String familyId) async {
    await _api.deleteFamily(id: familyId);
  }

  @override
  Future<List<FamilyMember>> getMembers(String familyId) async {
    final list = (await _api.listFamilyMembers(id: familyId)).data!;
    return list.map(_toDomainMember).toList();
  }

  @override
  Future<FamilyInvite> inviteFamily(
    String familyId,
    Map<String, dynamic> request,
  ) async {
    final result = await _api.inviteToFamily(
      id: familyId,
      inviteRequest: sdk.InviteRequest(
        (b) {
          final email = request['email'];
          if (email != null) b.email = email as String;
          final method = request['method'];
          if (method != null) {
            b.method = sdk.InviteRequestMethodEnum.valueOf(method as String);
          }
        },
      ),
    );
    final invite = result.data!;
    return FamilyInvite(
      inviteCode: invite.inviteCode,
      inviteLink: invite.inviteLink,
      expiresAt: invite.expiresAt,
    );
  }

  @override
  Future<FamilyMember> joinFamily(String inviteCode) async {
    final result = await _api.joinFamilyByCode(
      joinFamilyRequest: sdk.JoinFamilyRequest((b) => b.inviteCode = inviteCode),
    );
    return _toDomainMember(result.data!);
  }

  FamilyGroup _toDomainGroup(sdk.FamilyGroup g) => FamilyGroup(
        id: g.id!,
        name: g.name!,
        avatarInitial: g.avatarInitial,
        defaultCurrency: g.defaultCurrency ?? 'INR',
        regionFormat: g.regionFormat ?? 'IN',
        expenseAlertsEnabled: g.expenseAlertsEnabled ?? true,
        monthlyBudgetLimit: g.monthlyBudgetLimit ?? 0,
        createdByUserId: g.createdByUserId ?? '',
        createdAt: g.createdAt!,
      );

  FamilyMember _toDomainMember(sdk.FamilyMember m) => FamilyMember(
        id: m.id!,
        userId: m.userId!,
        familyGroupId: m.familyGroupId!,
        user: m.user == null ? null : _toDomainUser(m.user!),
        role: switch (m.role) {
          sdk.MemberRole.ADMIN => MemberRole.admin,
          sdk.MemberRole.MEMBER => MemberRole.member,
          _ => MemberRole.member,
        },
        status: switch (m.status) {
          sdk.MemberStatus.ACTIVE => MemberStatus.active,
          sdk.MemberStatus.INVITED => MemberStatus.invited,
          sdk.MemberStatus.REMOVED => MemberStatus.removed,
          _ => MemberStatus.invited,
        },
        joinedAt: m.joinedAt!,
      );

  User _toDomainUser(sdk.User u) => User(
        id: u.id!,
        googleId: u.googleId!,
        displayName: u.displayName!,
        email: u.email!,
        avatarUrl: u.avatarUrl,
        createdAt: u.createdAt!,
      );
}