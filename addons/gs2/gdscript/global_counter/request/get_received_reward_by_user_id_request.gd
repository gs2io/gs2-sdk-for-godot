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
class_name Gs2GlobalCounterGetReceivedRewardByUserIdRequest
extends Gs2Request


var namespace_name = null
var user_id = null
var counter_name = null
var target_id = null
var season = null
var time_offset_token = null


func with_namespace_name(v) -> Gs2GlobalCounterGetReceivedRewardByUserIdRequest:
    namespace_name = v
    return self


func with_user_id(v) -> Gs2GlobalCounterGetReceivedRewardByUserIdRequest:
    user_id = v
    return self


func with_counter_name(v) -> Gs2GlobalCounterGetReceivedRewardByUserIdRequest:
    counter_name = v
    return self


func with_target_id(v) -> Gs2GlobalCounterGetReceivedRewardByUserIdRequest:
    target_id = v
    return self


func with_season(v) -> Gs2GlobalCounterGetReceivedRewardByUserIdRequest:
    season = v
    return self


func with_time_offset_token(v) -> Gs2GlobalCounterGetReceivedRewardByUserIdRequest:
    time_offset_token = v
    return self


static func from_dict(data) -> Gs2GlobalCounterGetReceivedRewardByUserIdRequest:
    if data == null:
        return null
    var ret = Gs2GlobalCounterGetReceivedRewardByUserIdRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.counter_name = null if data.get("counterName") == null else str(data.get("counterName"))
    ret.target_id = null if data.get("targetId") == null else str(data.get("targetId"))
    ret.season = null if data.get("season") == null else int(data.get("season"))
    ret.time_offset_token = null if data.get("timeOffsetToken") == null else str(data.get("timeOffsetToken"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["userId"] = user_id
    ret["counterName"] = counter_name
    ret["targetId"] = target_id
    ret["season"] = season
    ret["timeOffsetToken"] = time_offset_token
    return ret