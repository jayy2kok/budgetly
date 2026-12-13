//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:budgetly_api_client/src/date_serializer.dart';
import 'package:budgetly_api_client/src/model/date.dart';

import 'package:budgetly_api_client/src/model/auth_response.dart';
import 'package:budgetly_api_client/src/model/budget_summary.dart';
import 'package:budgetly_api_client/src/model/bulk_message_item.dart';
import 'package:budgetly_api_client/src/model/bulk_message_request.dart';
import 'package:budgetly_api_client/src/model/bulk_message_response.dart';
import 'package:budgetly_api_client/src/model/category.dart';
import 'package:budgetly_api_client/src/model/category_budget_breakdown.dart';
import 'package:budgetly_api_client/src/model/create_category_request.dart';
import 'package:budgetly_api_client/src/model/create_family_request.dart';
import 'package:budgetly_api_client/src/model/create_pattern_request.dart';
import 'package:budgetly_api_client/src/model/create_transaction_request.dart';
import 'package:budgetly_api_client/src/model/dashboard_data.dart';
import 'package:budgetly_api_client/src/model/device_platform.dart';
import 'package:budgetly_api_client/src/model/error_response.dart';
import 'package:budgetly_api_client/src/model/extraction_map.dart';
import 'package:budgetly_api_client/src/model/family_group.dart';
import 'package:budgetly_api_client/src/model/family_member.dart';
import 'package:budgetly_api_client/src/model/get_pattern_senders200_response_inner.dart';
import 'package:budgetly_api_client/src/model/google_sign_in_request.dart';
import 'package:budgetly_api_client/src/model/invite_request.dart';
import 'package:budgetly_api_client/src/model/invite_response.dart';
import 'package:budgetly_api_client/src/model/join_family_request.dart';
import 'package:budgetly_api_client/src/model/member_role.dart';
import 'package:budgetly_api_client/src/model/member_status.dart';
import 'package:budgetly_api_client/src/model/message.dart';
import 'package:budgetly_api_client/src/model/message_status.dart';
import 'package:budgetly_api_client/src/model/non_financial_category.dart';
import 'package:budgetly_api_client/src/model/parse_source.dart';
import 'package:budgetly_api_client/src/model/pattern_report_request.dart';
import 'package:budgetly_api_client/src/model/pattern_scope.dart';
import 'package:budgetly_api_client/src/model/pattern_source.dart';
import 'package:budgetly_api_client/src/model/pattern_stats_response.dart';
import 'package:budgetly_api_client/src/model/pattern_stats_response_top_senders_inner.dart';
import 'package:budgetly_api_client/src/model/refresh_token_request.dart';
import 'package:budgetly_api_client/src/model/register_device_request.dart';
import 'package:budgetly_api_client/src/model/rejected_pattern.dart';
import 'package:budgetly_api_client/src/model/report_pattern200_response.dart';
import 'package:budgetly_api_client/src/model/sms_pattern.dart';
import 'package:budgetly_api_client/src/model/source_type.dart';
import 'package:budgetly_api_client/src/model/split_method.dart';
import 'package:budgetly_api_client/src/model/transaction.dart';
import 'package:budgetly_api_client/src/model/transaction_page.dart';
import 'package:budgetly_api_client/src/model/transaction_type.dart';
import 'package:budgetly_api_client/src/model/update_budget_request.dart';
import 'package:budgetly_api_client/src/model/update_category_request.dart';
import 'package:budgetly_api_client/src/model/update_family_request.dart';
import 'package:budgetly_api_client/src/model/update_member_request.dart';
import 'package:budgetly_api_client/src/model/update_pattern_category_request.dart';
import 'package:budgetly_api_client/src/model/update_pattern_request.dart';
import 'package:budgetly_api_client/src/model/update_transaction_request.dart';
import 'package:budgetly_api_client/src/model/user.dart';

part 'serializers.g.dart';

@SerializersFor([
  AuthResponse,
  BudgetSummary,
  BulkMessageItem,
  BulkMessageRequest,
  BulkMessageResponse,
  Category,
  CategoryBudgetBreakdown,
  CreateCategoryRequest,
  CreateFamilyRequest,
  CreatePatternRequest,
  CreateTransactionRequest,
  DashboardData,
  DevicePlatform,
  ErrorResponse,
  ExtractionMap,
  FamilyGroup,
  FamilyMember,
  GetPatternSenders200ResponseInner,
  GoogleSignInRequest,
  InviteRequest,
  InviteResponse,
  JoinFamilyRequest,
  MemberRole,
  MemberStatus,
  Message,
  MessageStatus,
  NonFinancialCategory,
  ParseSource,
  PatternReportRequest,
  PatternScope,
  PatternSource,
  PatternStatsResponse,
  PatternStatsResponseTopSendersInner,
  RefreshTokenRequest,
  RegisterDeviceRequest,
  RejectedPattern,
  ReportPattern200Response,
  SmsPattern,
  SourceType,
  SplitMethod,
  Transaction,
  TransactionPage,
  TransactionType,
  UpdateBudgetRequest,
  UpdateCategoryRequest,
  UpdateFamilyRequest,
  UpdateMemberRequest,
  UpdatePatternCategoryRequest,
  UpdatePatternRequest,
  UpdateTransactionRequest,
  User,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Transaction)]),
        () => ListBuilder<Transaction>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Message)]),
        () => ListBuilder<Message>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(String)]),
        () => MapBuilder<String, String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(FamilyMember)]),
        () => ListBuilder<FamilyMember>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(CategoryBudgetBreakdown)]),
        () => ListBuilder<CategoryBudgetBreakdown>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(GetPatternSenders200ResponseInner)]),
        () => ListBuilder<GetPatternSenders200ResponseInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(PatternStatsResponseTopSendersInner)]),
        () => ListBuilder<PatternStatsResponseTopSendersInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(SmsPattern)]),
        () => ListBuilder<SmsPattern>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(num)]),
        () => MapBuilder<String, num>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BulkMessageItem)]),
        () => ListBuilder<BulkMessageItem>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(String)]),
        () => ListBuilder<String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(Category)]),
        () => ListBuilder<Category>(),
      )
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer())
    ).build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
