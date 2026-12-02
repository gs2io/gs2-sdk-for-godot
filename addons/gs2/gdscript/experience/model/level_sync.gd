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
class_name Gs2ExperienceLevelSync
extends RefCounted


var level_sync_id = null
var experience_name = null
var user_id = null
var property_ids = null
var capacity = null
var sync_rank_value = null
var created_at = null
var updated_at = null
var revision = null


func with_level_sync_id(v) -> Gs2ExperienceLevelSync:
    level_sync_id = v
    return self


func with_experience_name(v) -> Gs2ExperienceLevelSync:
    experience_name = v
    return self


func with_user_id(v) -> Gs2ExperienceLevelSync:
    user_id = v
    return self


func with_property_ids(v) -> Gs2ExperienceLevelSync:
    property_ids = v
    return self


func with_capacity(v) -> Gs2ExperienceLevelSync:
    capacity = v
    return self


func with_sync_rank_value(v) -> Gs2ExperienceLevelSync:
    sync_rank_value = v
    return self


func with_created_at(v) -> Gs2ExperienceLevelSync:
    created_at = v
    return self


func with_updated_at(v) -> Gs2ExperienceLevelSync:
    updated_at = v
    return self


func with_revision(v) -> Gs2ExperienceLevelSync:
    revision = v
    return self


static func get_region_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):experience:(?<namespaceName>.+):user:(?<userId>.+):levelSync:(?<experienceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("region")


static func get_owner_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):experience:(?<namespaceName>.+):user:(?<userId>.+):levelSync:(?<experienceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("ownerId")


static func get_namespace_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):experience:(?<namespaceName>.+):user:(?<userId>.+):levelSync:(?<experienceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("namespaceName")


static func get_user_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):experience:(?<namespaceName>.+):user:(?<userId>.+):levelSync:(?<experienceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("userId")


static func get_experience_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):experience:(?<namespaceName>.+):user:(?<userId>.+):levelSync:(?<experienceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("experienceName")


static func from_dict(data) -> Gs2ExperienceLevelSync:
    if data == null:
        return null
    var ret = Gs2ExperienceLevelSync.new()
    ret.level_sync_id = null if data.get("levelSyncId") == null else str(data.get("levelSyncId"))
    ret.experience_name = null if data.get("experienceName") == null else str(data.get("experienceName"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.property_ids = null if data.get("propertyIds") == null else data.get("propertyIds").map(func(v): return str(v))
    ret.capacity = null if data.get("capacity") == null else int(data.get("capacity"))
    ret.sync_rank_value = null if data.get("syncRankValue") == null else int(data.get("syncRankValue"))
    ret.created_at = null if data.get("createdAt") == null else int(data.get("createdAt"))
    ret.updated_at = null if data.get("updatedAt") == null else int(data.get("updatedAt"))
    ret.revision = null if data.get("revision") == null else int(data.get("revision"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["levelSyncId"] = level_sync_id
    ret["experienceName"] = experience_name
    ret["userId"] = user_id
    ret["propertyIds"] = property_ids
    ret["capacity"] = capacity
    ret["syncRankValue"] = sync_rank_value
    ret["createdAt"] = created_at
    ret["updatedAt"] = updated_at
    ret["revision"] = revision
    return ret