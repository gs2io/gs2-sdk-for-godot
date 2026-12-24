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
class_name Gs2AccountRevocationResult
extends RefCounted


var revocation_result_id = null
var schedule_key = null
var user_id = null
var type = null
var trigger = null
var status = null
var reason = null
var attempts = null
var requested_at = null
var created_at = null
var revision = null


func with_revocation_result_id(v) -> Gs2AccountRevocationResult:
    revocation_result_id = v
    return self


func with_schedule_key(v) -> Gs2AccountRevocationResult:
    schedule_key = v
    return self


func with_user_id(v) -> Gs2AccountRevocationResult:
    user_id = v
    return self


func with_type(v) -> Gs2AccountRevocationResult:
    type = v
    return self


func with_trigger(v) -> Gs2AccountRevocationResult:
    trigger = v
    return self


func with_status(v) -> Gs2AccountRevocationResult:
    status = v
    return self


func with_reason(v) -> Gs2AccountRevocationResult:
    reason = v
    return self


func with_attempts(v) -> Gs2AccountRevocationResult:
    attempts = v
    return self


func with_requested_at(v) -> Gs2AccountRevocationResult:
    requested_at = v
    return self


func with_created_at(v) -> Gs2AccountRevocationResult:
    created_at = v
    return self


func with_revision(v) -> Gs2AccountRevocationResult:
    revision = v
    return self


static func get_region_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):account:(?<namespaceName>.+):revocationResult:(?<scheduleKey>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("region")


static func get_owner_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):account:(?<namespaceName>.+):revocationResult:(?<scheduleKey>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("ownerId")


static func get_namespace_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):account:(?<namespaceName>.+):revocationResult:(?<scheduleKey>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("namespaceName")


static func get_schedule_key_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):account:(?<namespaceName>.+):revocationResult:(?<scheduleKey>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("scheduleKey")


static func from_dict(data) -> Gs2AccountRevocationResult:
    if data == null:
        return null
    var ret = Gs2AccountRevocationResult.new()
    ret.revocation_result_id = null if data.get("revocationResultId") == null else str(data.get("revocationResultId"))
    ret.schedule_key = null if data.get("scheduleKey") == null else str(data.get("scheduleKey"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.type = null if data.get("type") == null else int(data.get("type"))
    ret.trigger = null if data.get("trigger") == null else str(data.get("trigger"))
    ret.status = null if data.get("status") == null else str(data.get("status"))
    ret.reason = null if data.get("reason") == null else str(data.get("reason"))
    ret.attempts = null if data.get("attempts") == null else int(data.get("attempts"))
    ret.requested_at = null if data.get("requestedAt") == null else int(data.get("requestedAt"))
    ret.created_at = null if data.get("createdAt") == null else int(data.get("createdAt"))
    ret.revision = null if data.get("revision") == null else int(data.get("revision"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["revocationResultId"] = revocation_result_id
    ret["scheduleKey"] = schedule_key
    ret["userId"] = user_id
    ret["type"] = type
    ret["trigger"] = trigger
    ret["status"] = status
    ret["reason"] = reason
    ret["attempts"] = attempts
    ret["requestedAt"] = requested_at
    ret["createdAt"] = created_at
    ret["revision"] = revision
    return ret