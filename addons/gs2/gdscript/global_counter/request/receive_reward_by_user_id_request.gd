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
class_name Gs2GlobalCounterReceiveRewardByUserIdRequest
extends Gs2Request


var namespace_name = null
var user_id = null
var counter_name = null
var target_id = null
var threshold = null
var config = null
var time_offset_token = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2GlobalCounterReceiveRewardByUserIdRequest:
    namespace_name = v
    return self


func with_user_id(v) -> Gs2GlobalCounterReceiveRewardByUserIdRequest:
    user_id = v
    return self


func with_counter_name(v) -> Gs2GlobalCounterReceiveRewardByUserIdRequest:
    counter_name = v
    return self


func with_target_id(v) -> Gs2GlobalCounterReceiveRewardByUserIdRequest:
    target_id = v
    return self


func with_threshold(v) -> Gs2GlobalCounterReceiveRewardByUserIdRequest:
    threshold = v
    return self


func with_config(v) -> Gs2GlobalCounterReceiveRewardByUserIdRequest:
    config = v
    return self


func with_time_offset_token(v) -> Gs2GlobalCounterReceiveRewardByUserIdRequest:
    time_offset_token = v
    return self


func with_duplication_avoider(v) -> Gs2GlobalCounterReceiveRewardByUserIdRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2GlobalCounterReceiveRewardByUserIdRequest:
    if data == null:
        return null
    var ret = Gs2GlobalCounterReceiveRewardByUserIdRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.counter_name = null if data.get("counterName") == null else str(data.get("counterName"))
    ret.target_id = null if data.get("targetId") == null else str(data.get("targetId"))
    ret.threshold = null if data.get("threshold") == null else int(data.get("threshold"))
    ret.config = null if data.get("config") == null else data.get("config").map(func(v): return Gs2GlobalCounterConfig.from_dict(v))
    ret.time_offset_token = null if data.get("timeOffsetToken") == null else str(data.get("timeOffsetToken"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["userId"] = user_id
    ret["counterName"] = counter_name
    ret["targetId"] = target_id
    ret["threshold"] = threshold
    ret["config"] = null if config == null else config.map(func(v): return null if v == null else v.to_dict())
    ret["timeOffsetToken"] = time_offset_token
    return ret