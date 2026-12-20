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
class_name Gs2GlobalCounterContribution
extends RefCounted


var contribution_id = null
var counter_name = null
var user_id = null
var target_id = null
var season = null
var value = null
var created_at = null
var updated_at = null
var revision = null


func with_contribution_id(v) -> Gs2GlobalCounterContribution:
    contribution_id = v
    return self


func with_counter_name(v) -> Gs2GlobalCounterContribution:
    counter_name = v
    return self


func with_user_id(v) -> Gs2GlobalCounterContribution:
    user_id = v
    return self


func with_target_id(v) -> Gs2GlobalCounterContribution:
    target_id = v
    return self


func with_season(v) -> Gs2GlobalCounterContribution:
    season = v
    return self


func with_value(v) -> Gs2GlobalCounterContribution:
    value = v
    return self


func with_created_at(v) -> Gs2GlobalCounterContribution:
    created_at = v
    return self


func with_updated_at(v) -> Gs2GlobalCounterContribution:
    updated_at = v
    return self


func with_revision(v) -> Gs2GlobalCounterContribution:
    revision = v
    return self


static func get_region_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):globalCounter:(?<namespaceName>.+):user:(?<userId>.+):contribution:(?<counterName>.+):(?<targetId>.+):(?<season>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("region")


static func get_owner_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):globalCounter:(?<namespaceName>.+):user:(?<userId>.+):contribution:(?<counterName>.+):(?<targetId>.+):(?<season>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("ownerId")


static func get_namespace_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):globalCounter:(?<namespaceName>.+):user:(?<userId>.+):contribution:(?<counterName>.+):(?<targetId>.+):(?<season>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("namespaceName")


static func get_user_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):globalCounter:(?<namespaceName>.+):user:(?<userId>.+):contribution:(?<counterName>.+):(?<targetId>.+):(?<season>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("userId")


static func get_counter_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):globalCounter:(?<namespaceName>.+):user:(?<userId>.+):contribution:(?<counterName>.+):(?<targetId>.+):(?<season>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("counterName")


static func get_target_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):globalCounter:(?<namespaceName>.+):user:(?<userId>.+):contribution:(?<counterName>.+):(?<targetId>.+):(?<season>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("targetId")


static func get_season_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):globalCounter:(?<namespaceName>.+):user:(?<userId>.+):contribution:(?<counterName>.+):(?<targetId>.+):(?<season>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("season")


static func from_dict(data) -> Gs2GlobalCounterContribution:
    if data == null:
        return null
    var ret = Gs2GlobalCounterContribution.new()
    ret.contribution_id = null if data.get("contributionId") == null else str(data.get("contributionId"))
    ret.counter_name = null if data.get("counterName") == null else str(data.get("counterName"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.target_id = null if data.get("targetId") == null else str(data.get("targetId"))
    ret.season = null if data.get("season") == null else int(data.get("season"))
    ret.value = null if data.get("value") == null else int(data.get("value"))
    ret.created_at = null if data.get("createdAt") == null else int(data.get("createdAt"))
    ret.updated_at = null if data.get("updatedAt") == null else int(data.get("updatedAt"))
    ret.revision = null if data.get("revision") == null else int(data.get("revision"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["contributionId"] = contribution_id
    ret["counterName"] = counter_name
    ret["userId"] = user_id
    ret["targetId"] = target_id
    ret["season"] = season
    ret["value"] = value
    ret["createdAt"] = created_at
    ret["updatedAt"] = updated_at
    ret["revision"] = revision
    return ret