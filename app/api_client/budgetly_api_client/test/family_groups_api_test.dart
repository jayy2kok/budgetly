import 'package:test/test.dart';
import 'package:budgetly_api_client/budgetly_api_client.dart';


/// tests for FamilyGroupsApi
void main() {
  final instance = BudgetlyApiClient().getFamilyGroupsApi();

  group(FamilyGroupsApi, () {
    // Create a new family group
    //
    //Future<FamilyGroup> createFamily(CreateFamilyRequest createFamilyRequest) async
    test('test createFamily', () async {
      // TODO
    });

    // Delete or leave family group
    //
    //Future deleteFamily(String id) async
    test('test deleteFamily', () async {
      // TODO
    });

    // Get family group details
    //
    //Future<FamilyGroup> getFamily(String id) async
    test('test getFamily', () async {
      // TODO
    });

    // Get the active family group for the authenticated user, or auto-create one if none exists.
    //
    //Future<FamilyGroup> getMyFamily() async
    test('test getMyFamily', () async {
      // TODO
    });

    // Generate invite link or send email invite (Admin only)
    //
    //Future<InviteResponse> inviteToFamily(String id, InviteRequest inviteRequest) async
    test('test inviteToFamily', () async {
      // TODO
    });

    // Join family via invite code
    //
    //Future<FamilyMember> joinFamily(String id, JoinFamilyRequest joinFamilyRequest) async
    test('test joinFamily', () async {
      // TODO
    });

    // Join family using only an invite code
    //
    // Resolves the family from the invite code itself, so clients that only have a code (QR scan, deep link) do not need to know the family id up front. 
    //
    //Future<FamilyMember> joinFamilyByCode(JoinFamilyRequest joinFamilyRequest) async
    test('test joinFamilyByCode', () async {
      // TODO
    });

    // List family members
    //
    //Future<BuiltList<FamilyMember>> listFamilyMembers(String id) async
    test('test listFamilyMembers', () async {
      // TODO
    });

    // Remove member from family
    //
    //Future removeMember(String id, String memberId) async
    test('test removeMember', () async {
      // TODO
    });

    // Update family settings (currency, alerts, name) - Admin only
    //
    //Future<FamilyGroup> updateFamily(String id, UpdateFamilyRequest updateFamilyRequest) async
    test('test updateFamily', () async {
      // TODO
    });

    // Update member role/permissions
    //
    //Future<FamilyMember> updateMember(String id, String memberId, UpdateMemberRequest updateMemberRequest) async
    test('test updateMember', () async {
      // TODO
    });

  });
}
