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
class_name Gs2QuestVerifyCompletedQuestListRequest
extends Gs2Request


var namespace_name = null
var access_token = null
var quest_group_name = null
var quest_name = null
var verify_type = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2QuestVerifyCompletedQuestListRequest:
    namespace_name = v
    return self


func with_access_token(v) -> Gs2QuestVerifyCompletedQuestListRequest:
    access_token = v
    return self


func with_quest_group_name(v) -> Gs2QuestVerifyCompletedQuestListRequest:
    quest_group_name = v
    return self


func with_quest_name(v) -> Gs2QuestVerifyCompletedQuestListRequest:
    quest_name = v
    return self


func with_verify_type(v) -> Gs2QuestVerifyCompletedQuestListRequest:
    verify_type = v
    return self


func with_duplication_avoider(v) -> Gs2QuestVerifyCompletedQuestListRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2QuestVerifyCompletedQuestListRequest:
    if data == null:
        return null
    var ret = Gs2QuestVerifyCompletedQuestListRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.access_token = null if data.get("accessToken") == null else str(data.get("accessToken"))
    ret.quest_group_name = null if data.get("questGroupName") == null else str(data.get("questGroupName"))
    ret.quest_name = null if data.get("questName") == null else str(data.get("questName"))
    ret.verify_type = null if data.get("verifyType") == null else str(data.get("verifyType"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["accessToken"] = access_token
    ret["questGroupName"] = quest_group_name
    ret["questName"] = quest_name
    ret["verifyType"] = verify_type
    return ret