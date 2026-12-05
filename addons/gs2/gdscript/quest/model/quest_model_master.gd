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
class_name Gs2QuestQuestModelMaster
extends RefCounted


var quest_model_id = null
var quest_group_name = null
var name = null
var description = null
var metadata = null
var contents = null
var challenge_period_event_id = null
var first_complete_acquire_actions = null
var verify_actions = null
var consume_actions = null
var failed_acquire_actions_mode = null
var failed_acquire_actions = null
var premise_quest_names = null
var created_at = null
var updated_at = null
var revision = null


func with_quest_model_id(v) -> Gs2QuestQuestModelMaster:
    quest_model_id = v
    return self


func with_quest_group_name(v) -> Gs2QuestQuestModelMaster:
    quest_group_name = v
    return self


func with_name(v) -> Gs2QuestQuestModelMaster:
    name = v
    return self


func with_description(v) -> Gs2QuestQuestModelMaster:
    description = v
    return self


func with_metadata(v) -> Gs2QuestQuestModelMaster:
    metadata = v
    return self


func with_contents(v) -> Gs2QuestQuestModelMaster:
    contents = v
    return self


func with_challenge_period_event_id(v) -> Gs2QuestQuestModelMaster:
    challenge_period_event_id = v
    return self


func with_first_complete_acquire_actions(v) -> Gs2QuestQuestModelMaster:
    first_complete_acquire_actions = v
    return self


func with_verify_actions(v) -> Gs2QuestQuestModelMaster:
    verify_actions = v
    return self


func with_consume_actions(v) -> Gs2QuestQuestModelMaster:
    consume_actions = v
    return self


func with_failed_acquire_actions_mode(v) -> Gs2QuestQuestModelMaster:
    failed_acquire_actions_mode = v
    return self


func with_failed_acquire_actions(v) -> Gs2QuestQuestModelMaster:
    failed_acquire_actions = v
    return self


func with_premise_quest_names(v) -> Gs2QuestQuestModelMaster:
    premise_quest_names = v
    return self


func with_created_at(v) -> Gs2QuestQuestModelMaster:
    created_at = v
    return self


func with_updated_at(v) -> Gs2QuestQuestModelMaster:
    updated_at = v
    return self


func with_revision(v) -> Gs2QuestQuestModelMaster:
    revision = v
    return self


static func get_region_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):quest:(?<namespaceName>.+):group:(?<questGroupName>.+):quest:(?<questName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("region")


static func get_owner_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):quest:(?<namespaceName>.+):group:(?<questGroupName>.+):quest:(?<questName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("ownerId")


static func get_namespace_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):quest:(?<namespaceName>.+):group:(?<questGroupName>.+):quest:(?<questName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("namespaceName")


static func get_quest_group_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):quest:(?<namespaceName>.+):group:(?<questGroupName>.+):quest:(?<questName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("questGroupName")


static func get_quest_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):quest:(?<namespaceName>.+):group:(?<questGroupName>.+):quest:(?<questName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("questName")


static func from_dict(data) -> Gs2QuestQuestModelMaster:
    if data == null:
        return null
    var ret = Gs2QuestQuestModelMaster.new()
    ret.quest_model_id = null if data.get("questModelId") == null else str(data.get("questModelId"))
    ret.quest_group_name = null if data.get("questGroupName") == null else str(data.get("questGroupName"))
    ret.name = null if data.get("name") == null else str(data.get("name"))
    ret.description = null if data.get("description") == null else str(data.get("description"))
    ret.metadata = null if data.get("metadata") == null else str(data.get("metadata"))
    ret.contents = null if data.get("contents") == null else data.get("contents").map(func(v): return Gs2QuestContents.from_dict(v))
    ret.challenge_period_event_id = null if data.get("challengePeriodEventId") == null else str(data.get("challengePeriodEventId"))
    ret.first_complete_acquire_actions = null if data.get("firstCompleteAcquireActions") == null else data.get("firstCompleteAcquireActions").map(func(v): return Gs2AcquireAction.from_dict(v))
    ret.verify_actions = null if data.get("verifyActions") == null else data.get("verifyActions").map(func(v): return Gs2VerifyAction.from_dict(v))
    ret.consume_actions = null if data.get("consumeActions") == null else data.get("consumeActions").map(func(v): return Gs2ConsumeAction.from_dict(v))
    ret.failed_acquire_actions_mode = null if data.get("failedAcquireActionsMode") == null else str(data.get("failedAcquireActionsMode"))
    ret.failed_acquire_actions = null if data.get("failedAcquireActions") == null else data.get("failedAcquireActions").map(func(v): return Gs2AcquireAction.from_dict(v))
    ret.premise_quest_names = null if data.get("premiseQuestNames") == null else data.get("premiseQuestNames").map(func(v): return str(v))
    ret.created_at = null if data.get("createdAt") == null else int(data.get("createdAt"))
    ret.updated_at = null if data.get("updatedAt") == null else int(data.get("updatedAt"))
    ret.revision = null if data.get("revision") == null else int(data.get("revision"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["questModelId"] = quest_model_id
    ret["questGroupName"] = quest_group_name
    ret["name"] = name
    ret["description"] = description
    ret["metadata"] = metadata
    ret["contents"] = null if contents == null else contents.map(func(v): return null if v == null else v.to_dict())
    ret["challengePeriodEventId"] = challenge_period_event_id
    ret["firstCompleteAcquireActions"] = null if first_complete_acquire_actions == null else first_complete_acquire_actions.map(func(v): return null if v == null else v.to_dict())
    ret["verifyActions"] = null if verify_actions == null else verify_actions.map(func(v): return null if v == null else v.to_dict())
    ret["consumeActions"] = null if consume_actions == null else consume_actions.map(func(v): return null if v == null else v.to_dict())
    ret["failedAcquireActionsMode"] = failed_acquire_actions_mode
    ret["failedAcquireActions"] = null if failed_acquire_actions == null else failed_acquire_actions.map(func(v): return null if v == null else v.to_dict())
    ret["premiseQuestNames"] = premise_quest_names
    ret["createdAt"] = created_at
    ret["updatedAt"] = updated_at
    ret["revision"] = revision
    return ret