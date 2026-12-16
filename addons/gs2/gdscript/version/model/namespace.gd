# Copyright 2016 Game Server Services, Inc. or its affiliates. All Rights
# Reserved.
#
# Licensed under the Apache License, Version 2.0 (the "License").
# You may not use this file except in compliance with the License.
# A copy of the License is located at
#
#  http://www.apache.org/licenses/LICENSE-2.0
#
# or in the "license" file accompanying this file. This file is distributed
# on an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either
# express or implied. See the License for the specific language governing
# permissions and limitations under the License.
class_name Gs2VersionNamespace
extends RefCounted


var namespace_id = null
var name = null
var description = null
var transaction_setting = null
var transaction_setting_v2 = null
var assume_user_id = null
var enforce_on_all_requests = null
var enforcement_exempt_security_policy_id = null
var accept_version_script = null
var check_version_trigger_script_id = null
var log_setting = null
var created_at = null
var updated_at = null
var revision = null


func with_namespace_id(v) -> Gs2VersionNamespace:
    namespace_id = v
    return self


func with_name(v) -> Gs2VersionNamespace:
    name = v
    return self


func with_description(v) -> Gs2VersionNamespace:
    description = v
    return self


func with_transaction_setting(v) -> Gs2VersionNamespace:
    transaction_setting = v
    return self


func with_transaction_setting_v2(v) -> Gs2VersionNamespace:
    transaction_setting_v2 = v
    return self


func with_assume_user_id(v) -> Gs2VersionNamespace:
    assume_user_id = v
    return self


func with_enforce_on_all_requests(v) -> Gs2VersionNamespace:
    enforce_on_all_requests = v
    return self


func with_enforcement_exempt_security_policy_id(v) -> Gs2VersionNamespace:
    enforcement_exempt_security_policy_id = v
    return self


func with_accept_version_script(v) -> Gs2VersionNamespace:
    accept_version_script = v
    return self


func with_check_version_trigger_script_id(v) -> Gs2VersionNamespace:
    check_version_trigger_script_id = v
    return self


func with_log_setting(v) -> Gs2VersionNamespace:
    log_setting = v
    return self


func with_created_at(v) -> Gs2VersionNamespace:
    created_at = v
    return self


func with_updated_at(v) -> Gs2VersionNamespace:
    updated_at = v
    return self


func with_revision(v) -> Gs2VersionNamespace:
    revision = v
    return self


static func get_region_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):version:(?<namespaceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("region")


static func get_owner_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):version:(?<namespaceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("ownerId")


static func get_namespace_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):version:(?<namespaceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("namespaceName")


static func from_dict(data) -> Gs2VersionNamespace:
    if data == null:
        return null
    var ret = Gs2VersionNamespace.new()
    ret.namespace_id = null if data.get("namespaceId") == null else str(data.get("namespaceId"))
    ret.name = null if data.get("name") == null else str(data.get("name"))
    ret.description = null if data.get("description") == null else str(data.get("description"))
    ret.transaction_setting = null if data.get("transactionSetting") == null else Gs2VersionTransactionSetting.from_dict(data.get("transactionSetting"))
    ret.transaction_setting_v2 = null if data.get("transactionSettingV2") == null else Gs2VersionTransactionSettingV2.from_dict(data.get("transactionSettingV2"))
    ret.assume_user_id = null if data.get("assumeUserId") == null else str(data.get("assumeUserId"))
    ret.enforce_on_all_requests = null if data.get("enforceOnAllRequests") == null else bool(data.get("enforceOnAllRequests"))
    ret.enforcement_exempt_security_policy_id = null if data.get("enforcementExemptSecurityPolicyId") == null else str(data.get("enforcementExemptSecurityPolicyId"))
    ret.accept_version_script = null if data.get("acceptVersionScript") == null else Gs2VersionScriptSetting.from_dict(data.get("acceptVersionScript"))
    ret.check_version_trigger_script_id = null if data.get("checkVersionTriggerScriptId") == null else str(data.get("checkVersionTriggerScriptId"))
    ret.log_setting = null if data.get("logSetting") == null else Gs2VersionLogSetting.from_dict(data.get("logSetting"))
    ret.created_at = null if data.get("createdAt") == null else int(data.get("createdAt"))
    ret.updated_at = null if data.get("updatedAt") == null else int(data.get("updatedAt"))
    ret.revision = null if data.get("revision") == null else int(data.get("revision"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceId"] = namespace_id
    ret["name"] = name
    ret["description"] = description
    ret["transactionSetting"] = null if transaction_setting == null else transaction_setting.to_dict()
    ret["transactionSettingV2"] = null if transaction_setting_v2 == null else transaction_setting_v2.to_dict()
    ret["assumeUserId"] = assume_user_id
    ret["enforceOnAllRequests"] = enforce_on_all_requests
    ret["enforcementExemptSecurityPolicyId"] = enforcement_exempt_security_policy_id
    ret["acceptVersionScript"] = null if accept_version_script == null else accept_version_script.to_dict()
    ret["checkVersionTriggerScriptId"] = check_version_trigger_script_id
    ret["logSetting"] = null if log_setting == null else log_setting.to_dict()
    ret["createdAt"] = created_at
    ret["updatedAt"] = updated_at
    ret["revision"] = revision
    return ret