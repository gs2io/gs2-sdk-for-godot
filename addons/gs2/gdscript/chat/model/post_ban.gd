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
class_name Gs2ChatPostBan
extends RefCounted


var post_ban_id = null
var name = null
var user_id = null
var room_name = null
var reason = null
var release_at = null
var created_at = null
var revision = null


func with_post_ban_id(v) -> Gs2ChatPostBan:
    post_ban_id = v
    return self


func with_name(v) -> Gs2ChatPostBan:
    name = v
    return self


func with_user_id(v) -> Gs2ChatPostBan:
    user_id = v
    return self


func with_room_name(v) -> Gs2ChatPostBan:
    room_name = v
    return self


func with_reason(v) -> Gs2ChatPostBan:
    reason = v
    return self


func with_release_at(v) -> Gs2ChatPostBan:
    release_at = v
    return self


func with_created_at(v) -> Gs2ChatPostBan:
    created_at = v
    return self


func with_revision(v) -> Gs2ChatPostBan:
    revision = v
    return self


static func get_region_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):chat:(?<namespaceName>.+):user:(?<userId>.+):postBan:(?<postBanName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("region")


static func get_owner_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):chat:(?<namespaceName>.+):user:(?<userId>.+):postBan:(?<postBanName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("ownerId")


static func get_namespace_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):chat:(?<namespaceName>.+):user:(?<userId>.+):postBan:(?<postBanName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("namespaceName")


static func get_user_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):chat:(?<namespaceName>.+):user:(?<userId>.+):postBan:(?<postBanName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("userId")


static func get_post_ban_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):chat:(?<namespaceName>.+):user:(?<userId>.+):postBan:(?<postBanName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("postBanName")


static func from_dict(data) -> Gs2ChatPostBan:
    if data == null:
        return null
    var ret = Gs2ChatPostBan.new()
    ret.post_ban_id = null if data.get("postBanId") == null else str(data.get("postBanId"))
    ret.name = null if data.get("name") == null else str(data.get("name"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.room_name = null if data.get("roomName") == null else str(data.get("roomName"))
    ret.reason = null if data.get("reason") == null else str(data.get("reason"))
    ret.release_at = null if data.get("releaseAt") == null else int(data.get("releaseAt"))
    ret.created_at = null if data.get("createdAt") == null else int(data.get("createdAt"))
    ret.revision = null if data.get("revision") == null else int(data.get("revision"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["postBanId"] = post_ban_id
    ret["name"] = name
    ret["userId"] = user_id
    ret["roomName"] = room_name
    ret["reason"] = reason
    ret["releaseAt"] = release_at
    ret["createdAt"] = created_at
    ret["revision"] = revision
    return ret