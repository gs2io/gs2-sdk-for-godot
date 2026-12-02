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
class_name Gs2ExperienceSetLevelSyncRequest
extends Gs2Request


var namespace_name = null
var access_token = null
var experience_name = null
var property_ids = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2ExperienceSetLevelSyncRequest:
    namespace_name = v
    return self


func with_access_token(v) -> Gs2ExperienceSetLevelSyncRequest:
    access_token = v
    return self


func with_experience_name(v) -> Gs2ExperienceSetLevelSyncRequest:
    experience_name = v
    return self


func with_property_ids(v) -> Gs2ExperienceSetLevelSyncRequest:
    property_ids = v
    return self


func with_duplication_avoider(v) -> Gs2ExperienceSetLevelSyncRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2ExperienceSetLevelSyncRequest:
    if data == null:
        return null
    var ret = Gs2ExperienceSetLevelSyncRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.access_token = null if data.get("accessToken") == null else str(data.get("accessToken"))
    ret.experience_name = null if data.get("experienceName") == null else str(data.get("experienceName"))
    ret.property_ids = null if data.get("propertyIds") == null else data.get("propertyIds").map(func(v): return str(v))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["accessToken"] = access_token
    ret["experienceName"] = experience_name
    ret["propertyIds"] = property_ids
    return ret