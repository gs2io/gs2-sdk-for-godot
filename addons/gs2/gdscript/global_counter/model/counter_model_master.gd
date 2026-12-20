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
class_name Gs2GlobalCounterCounterModelMaster
extends RefCounted


var counter_model_id = null
var name = null
var description = null
var metadata = null
var per_user_limit = null
var schedule_event_id = null
var minimum_shard_count = null
var rewards = null
var created_at = null
var updated_at = null
var revision = null


func with_counter_model_id(v) -> Gs2GlobalCounterCounterModelMaster:
    counter_model_id = v
    return self


func with_name(v) -> Gs2GlobalCounterCounterModelMaster:
    name = v
    return self


func with_description(v) -> Gs2GlobalCounterCounterModelMaster:
    description = v
    return self


func with_metadata(v) -> Gs2GlobalCounterCounterModelMaster:
    metadata = v
    return self


func with_per_user_limit(v) -> Gs2GlobalCounterCounterModelMaster:
    per_user_limit = v
    return self


func with_schedule_event_id(v) -> Gs2GlobalCounterCounterModelMaster:
    schedule_event_id = v
    return self


func with_minimum_shard_count(v) -> Gs2GlobalCounterCounterModelMaster:
    minimum_shard_count = v
    return self


func with_rewards(v) -> Gs2GlobalCounterCounterModelMaster:
    rewards = v
    return self


func with_created_at(v) -> Gs2GlobalCounterCounterModelMaster:
    created_at = v
    return self


func with_updated_at(v) -> Gs2GlobalCounterCounterModelMaster:
    updated_at = v
    return self


func with_revision(v) -> Gs2GlobalCounterCounterModelMaster:
    revision = v
    return self


static func get_region_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):globalCounter:(?<namespaceName>.+):master:model:(?<counterName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("region")


static func get_owner_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):globalCounter:(?<namespaceName>.+):master:model:(?<counterName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("ownerId")


static func get_namespace_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):globalCounter:(?<namespaceName>.+):master:model:(?<counterName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("namespaceName")


static func get_counter_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):globalCounter:(?<namespaceName>.+):master:model:(?<counterName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("counterName")


static func from_dict(data) -> Gs2GlobalCounterCounterModelMaster:
    if data == null:
        return null
    var ret = Gs2GlobalCounterCounterModelMaster.new()
    ret.counter_model_id = null if data.get("counterModelId") == null else str(data.get("counterModelId"))
    ret.name = null if data.get("name") == null else str(data.get("name"))
    ret.description = null if data.get("description") == null else str(data.get("description"))
    ret.metadata = null if data.get("metadata") == null else str(data.get("metadata"))
    ret.per_user_limit = null if data.get("perUserLimit") == null else int(data.get("perUserLimit"))
    ret.schedule_event_id = null if data.get("scheduleEventId") == null else str(data.get("scheduleEventId"))
    ret.minimum_shard_count = null if data.get("minimumShardCount") == null else int(data.get("minimumShardCount"))
    ret.rewards = null if data.get("rewards") == null else data.get("rewards").map(func(v): return Gs2GlobalCounterCounterReward.from_dict(v))
    ret.created_at = null if data.get("createdAt") == null else int(data.get("createdAt"))
    ret.updated_at = null if data.get("updatedAt") == null else int(data.get("updatedAt"))
    ret.revision = null if data.get("revision") == null else int(data.get("revision"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["counterModelId"] = counter_model_id
    ret["name"] = name
    ret["description"] = description
    ret["metadata"] = metadata
    ret["perUserLimit"] = per_user_limit
    ret["scheduleEventId"] = schedule_event_id
    ret["minimumShardCount"] = minimum_shard_count
    ret["rewards"] = null if rewards == null else rewards.map(func(v): return null if v == null else v.to_dict())
    ret["createdAt"] = created_at
    ret["updatedAt"] = updated_at
    ret["revision"] = revision
    return ret