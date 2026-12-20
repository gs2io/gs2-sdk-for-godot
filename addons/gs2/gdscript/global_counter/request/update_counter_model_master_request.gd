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
class_name Gs2GlobalCounterUpdateCounterModelMasterRequest
extends Gs2Request


var namespace_name = null
var counter_name = null
var description = null
var metadata = null
var per_user_limit = null
var schedule_event_id = null
var minimum_shard_count = null
var rewards = null


func with_namespace_name(v) -> Gs2GlobalCounterUpdateCounterModelMasterRequest:
    namespace_name = v
    return self


func with_counter_name(v) -> Gs2GlobalCounterUpdateCounterModelMasterRequest:
    counter_name = v
    return self


func with_description(v) -> Gs2GlobalCounterUpdateCounterModelMasterRequest:
    description = v
    return self


func with_metadata(v) -> Gs2GlobalCounterUpdateCounterModelMasterRequest:
    metadata = v
    return self


func with_per_user_limit(v) -> Gs2GlobalCounterUpdateCounterModelMasterRequest:
    per_user_limit = v
    return self


func with_schedule_event_id(v) -> Gs2GlobalCounterUpdateCounterModelMasterRequest:
    schedule_event_id = v
    return self


func with_minimum_shard_count(v) -> Gs2GlobalCounterUpdateCounterModelMasterRequest:
    minimum_shard_count = v
    return self


func with_rewards(v) -> Gs2GlobalCounterUpdateCounterModelMasterRequest:
    rewards = v
    return self


static func from_dict(data) -> Gs2GlobalCounterUpdateCounterModelMasterRequest:
    if data == null:
        return null
    var ret = Gs2GlobalCounterUpdateCounterModelMasterRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.counter_name = null if data.get("counterName") == null else str(data.get("counterName"))
    ret.description = null if data.get("description") == null else str(data.get("description"))
    ret.metadata = null if data.get("metadata") == null else str(data.get("metadata"))
    ret.per_user_limit = null if data.get("perUserLimit") == null else int(data.get("perUserLimit"))
    ret.schedule_event_id = null if data.get("scheduleEventId") == null else str(data.get("scheduleEventId"))
    ret.minimum_shard_count = null if data.get("minimumShardCount") == null else int(data.get("minimumShardCount"))
    ret.rewards = null if data.get("rewards") == null else data.get("rewards").map(func(v): return Gs2GlobalCounterCounterReward.from_dict(v))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["counterName"] = counter_name
    ret["description"] = description
    ret["metadata"] = metadata
    ret["perUserLimit"] = per_user_limit
    ret["scheduleEventId"] = schedule_event_id
    ret["minimumShardCount"] = minimum_shard_count
    ret["rewards"] = null if rewards == null else rewards.map(func(v): return null if v == null else v.to_dict())
    return ret