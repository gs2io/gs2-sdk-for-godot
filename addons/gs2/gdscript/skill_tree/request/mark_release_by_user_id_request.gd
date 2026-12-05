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
class_name Gs2SkillTreeMarkReleaseByUserIdRequest
extends Gs2Request


var namespace_name = null
var user_id = null
var property_id = null
var node_model_names = null
var revert_acquire_actions = null
var time_offset_token = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2SkillTreeMarkReleaseByUserIdRequest:
    namespace_name = v
    return self


func with_user_id(v) -> Gs2SkillTreeMarkReleaseByUserIdRequest:
    user_id = v
    return self


func with_property_id(v) -> Gs2SkillTreeMarkReleaseByUserIdRequest:
    property_id = v
    return self


func with_node_model_names(v) -> Gs2SkillTreeMarkReleaseByUserIdRequest:
    node_model_names = v
    return self


func with_revert_acquire_actions(v) -> Gs2SkillTreeMarkReleaseByUserIdRequest:
    revert_acquire_actions = v
    return self


func with_time_offset_token(v) -> Gs2SkillTreeMarkReleaseByUserIdRequest:
    time_offset_token = v
    return self


func with_duplication_avoider(v) -> Gs2SkillTreeMarkReleaseByUserIdRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2SkillTreeMarkReleaseByUserIdRequest:
    if data == null:
        return null
    var ret = Gs2SkillTreeMarkReleaseByUserIdRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.property_id = null if data.get("propertyId") == null else str(data.get("propertyId"))
    ret.node_model_names = null if data.get("nodeModelNames") == null else data.get("nodeModelNames").map(func(v): return str(v))
    ret.revert_acquire_actions = null if data.get("revertAcquireActions") == null else data.get("revertAcquireActions").map(func(v): return Gs2AcquireAction.from_dict(v))
    ret.time_offset_token = null if data.get("timeOffsetToken") == null else str(data.get("timeOffsetToken"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["userId"] = user_id
    ret["propertyId"] = property_id
    ret["nodeModelNames"] = node_model_names
    ret["revertAcquireActions"] = null if revert_acquire_actions == null else revert_acquire_actions.map(func(v): return null if v == null else v.to_dict())
    ret["timeOffsetToken"] = time_offset_token
    return ret