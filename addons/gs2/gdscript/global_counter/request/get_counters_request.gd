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
class_name Gs2GlobalCounterGetCountersRequest
extends Gs2Request


var namespace_name = null
var counter_name = null
var target_ids = null
var season = null


func with_namespace_name(v) -> Gs2GlobalCounterGetCountersRequest:
    namespace_name = v
    return self


func with_counter_name(v) -> Gs2GlobalCounterGetCountersRequest:
    counter_name = v
    return self


func with_target_ids(v) -> Gs2GlobalCounterGetCountersRequest:
    target_ids = v
    return self


func with_season(v) -> Gs2GlobalCounterGetCountersRequest:
    season = v
    return self


static func from_dict(data) -> Gs2GlobalCounterGetCountersRequest:
    if data == null:
        return null
    var ret = Gs2GlobalCounterGetCountersRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.counter_name = null if data.get("counterName") == null else str(data.get("counterName"))
    ret.target_ids = null if data.get("targetIds") == null else data.get("targetIds").map(func(v): return str(v))
    ret.season = null if data.get("season") == null else int(data.get("season"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["counterName"] = counter_name
    ret["targetIds"] = target_ids
    ret["season"] = season
    return ret