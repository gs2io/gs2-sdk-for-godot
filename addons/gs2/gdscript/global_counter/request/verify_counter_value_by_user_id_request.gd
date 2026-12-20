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
class_name Gs2GlobalCounterVerifyCounterValueByUserIdRequest
extends Gs2Request


var namespace_name = null
var user_id = null
var counter_name = null
var target_id = null
var verify_type = null
var value = null
var multiply_value_specifying_quantity = null
var time_offset_token = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2GlobalCounterVerifyCounterValueByUserIdRequest:
    namespace_name = v
    return self


func with_user_id(v) -> Gs2GlobalCounterVerifyCounterValueByUserIdRequest:
    user_id = v
    return self


func with_counter_name(v) -> Gs2GlobalCounterVerifyCounterValueByUserIdRequest:
    counter_name = v
    return self


func with_target_id(v) -> Gs2GlobalCounterVerifyCounterValueByUserIdRequest:
    target_id = v
    return self


func with_verify_type(v) -> Gs2GlobalCounterVerifyCounterValueByUserIdRequest:
    verify_type = v
    return self


func with_value(v) -> Gs2GlobalCounterVerifyCounterValueByUserIdRequest:
    value = v
    return self


func with_multiply_value_specifying_quantity(v) -> Gs2GlobalCounterVerifyCounterValueByUserIdRequest:
    multiply_value_specifying_quantity = v
    return self


func with_time_offset_token(v) -> Gs2GlobalCounterVerifyCounterValueByUserIdRequest:
    time_offset_token = v
    return self


func with_duplication_avoider(v) -> Gs2GlobalCounterVerifyCounterValueByUserIdRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2GlobalCounterVerifyCounterValueByUserIdRequest:
    if data == null:
        return null
    var ret = Gs2GlobalCounterVerifyCounterValueByUserIdRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.counter_name = null if data.get("counterName") == null else str(data.get("counterName"))
    ret.target_id = null if data.get("targetId") == null else str(data.get("targetId"))
    ret.verify_type = null if data.get("verifyType") == null else str(data.get("verifyType"))
    ret.value = null if data.get("value") == null else int(data.get("value"))
    ret.multiply_value_specifying_quantity = null if data.get("multiplyValueSpecifyingQuantity") == null else bool(data.get("multiplyValueSpecifyingQuantity"))
    ret.time_offset_token = null if data.get("timeOffsetToken") == null else str(data.get("timeOffsetToken"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["userId"] = user_id
    ret["counterName"] = counter_name
    ret["targetId"] = target_id
    ret["verifyType"] = verify_type
    ret["value"] = value
    ret["multiplyValueSpecifyingQuantity"] = multiply_value_specifying_quantity
    ret["timeOffsetToken"] = time_offset_token
    return ret