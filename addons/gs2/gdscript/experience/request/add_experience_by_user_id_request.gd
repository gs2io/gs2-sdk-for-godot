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
class_name Gs2ExperienceAddExperienceByUserIdRequest
extends Gs2Request


var namespace_name = null
var user_id = null
var experience_name = null
var property_id = null
var experience_value = null
var truncate_experience_when_rank_up = null
var ignore_buff = null
var time_offset_token = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2ExperienceAddExperienceByUserIdRequest:
    namespace_name = v
    return self


func with_user_id(v) -> Gs2ExperienceAddExperienceByUserIdRequest:
    user_id = v
    return self


func with_experience_name(v) -> Gs2ExperienceAddExperienceByUserIdRequest:
    experience_name = v
    return self


func with_property_id(v) -> Gs2ExperienceAddExperienceByUserIdRequest:
    property_id = v
    return self


func with_experience_value(v) -> Gs2ExperienceAddExperienceByUserIdRequest:
    experience_value = v
    return self


func with_truncate_experience_when_rank_up(v) -> Gs2ExperienceAddExperienceByUserIdRequest:
    truncate_experience_when_rank_up = v
    return self


func with_ignore_buff(v) -> Gs2ExperienceAddExperienceByUserIdRequest:
    ignore_buff = v
    return self


func with_time_offset_token(v) -> Gs2ExperienceAddExperienceByUserIdRequest:
    time_offset_token = v
    return self


func with_duplication_avoider(v) -> Gs2ExperienceAddExperienceByUserIdRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2ExperienceAddExperienceByUserIdRequest:
    if data == null:
        return null
    var ret = Gs2ExperienceAddExperienceByUserIdRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.experience_name = null if data.get("experienceName") == null else str(data.get("experienceName"))
    ret.property_id = null if data.get("propertyId") == null else str(data.get("propertyId"))
    ret.experience_value = null if data.get("experienceValue") == null else int(data.get("experienceValue"))
    ret.truncate_experience_when_rank_up = null if data.get("truncateExperienceWhenRankUp") == null else bool(data.get("truncateExperienceWhenRankUp"))
    ret.ignore_buff = null if data.get("ignoreBuff") == null else bool(data.get("ignoreBuff"))
    ret.time_offset_token = null if data.get("timeOffsetToken") == null else str(data.get("timeOffsetToken"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["userId"] = user_id
    ret["experienceName"] = experience_name
    ret["propertyId"] = property_id
    ret["experienceValue"] = experience_value
    ret["truncateExperienceWhenRankUp"] = truncate_experience_when_rank_up
    ret["ignoreBuff"] = ignore_buff
    ret["timeOffsetToken"] = time_offset_token
    return ret