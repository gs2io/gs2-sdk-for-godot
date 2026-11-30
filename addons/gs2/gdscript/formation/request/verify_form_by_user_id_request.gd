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
class_name Gs2FormationVerifyFormByUserIdRequest
extends Gs2Request


var namespace_name = null
var user_id = null
var mold_model_name = null
var index = null
var slot_name = null
var property_id_regex = null
var count_type = null
var verify_type = null
var count = null
var time_offset_token = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2FormationVerifyFormByUserIdRequest:
    namespace_name = v
    return self


func with_user_id(v) -> Gs2FormationVerifyFormByUserIdRequest:
    user_id = v
    return self


func with_mold_model_name(v) -> Gs2FormationVerifyFormByUserIdRequest:
    mold_model_name = v
    return self


func with_index(v) -> Gs2FormationVerifyFormByUserIdRequest:
    index = v
    return self


func with_slot_name(v) -> Gs2FormationVerifyFormByUserIdRequest:
    slot_name = v
    return self


func with_property_id_regex(v) -> Gs2FormationVerifyFormByUserIdRequest:
    property_id_regex = v
    return self


func with_count_type(v) -> Gs2FormationVerifyFormByUserIdRequest:
    count_type = v
    return self


func with_verify_type(v) -> Gs2FormationVerifyFormByUserIdRequest:
    verify_type = v
    return self


func with_count(v) -> Gs2FormationVerifyFormByUserIdRequest:
    count = v
    return self


func with_time_offset_token(v) -> Gs2FormationVerifyFormByUserIdRequest:
    time_offset_token = v
    return self


func with_duplication_avoider(v) -> Gs2FormationVerifyFormByUserIdRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2FormationVerifyFormByUserIdRequest:
    if data == null:
        return null
    var ret = Gs2FormationVerifyFormByUserIdRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.mold_model_name = null if data.get("moldModelName") == null else str(data.get("moldModelName"))
    ret.index = null if data.get("index") == null else int(data.get("index"))
    ret.slot_name = null if data.get("slotName") == null else str(data.get("slotName"))
    ret.property_id_regex = null if data.get("propertyIdRegex") == null else str(data.get("propertyIdRegex"))
    ret.count_type = null if data.get("countType") == null else str(data.get("countType"))
    ret.verify_type = null if data.get("verifyType") == null else str(data.get("verifyType"))
    ret.count = null if data.get("count") == null else int(data.get("count"))
    ret.time_offset_token = null if data.get("timeOffsetToken") == null else str(data.get("timeOffsetToken"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["userId"] = user_id
    ret["moldModelName"] = mold_model_name
    ret["index"] = index
    ret["slotName"] = slot_name
    ret["propertyIdRegex"] = property_id_regex
    ret["countType"] = count_type
    ret["verifyType"] = verify_type
    ret["count"] = count
    ret["timeOffsetToken"] = time_offset_token
    return ret