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
class_name Gs2SeasonRatingReceivedSeasonReward
extends RefCounted


var received_season_reward_id = null
var season_name = null
var user_id = null
var received_at = null
var revision = null


func with_received_season_reward_id(v) -> Gs2SeasonRatingReceivedSeasonReward:
    received_season_reward_id = v
    return self


func with_season_name(v) -> Gs2SeasonRatingReceivedSeasonReward:
    season_name = v
    return self


func with_user_id(v) -> Gs2SeasonRatingReceivedSeasonReward:
    user_id = v
    return self


func with_received_at(v) -> Gs2SeasonRatingReceivedSeasonReward:
    received_at = v
    return self


func with_revision(v) -> Gs2SeasonRatingReceivedSeasonReward:
    revision = v
    return self


static func get_region_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):seasonRating:(?<namespaceName>.+):user:(?<userId>.+):reward:received:(?<seasonName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("region")


static func get_owner_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):seasonRating:(?<namespaceName>.+):user:(?<userId>.+):reward:received:(?<seasonName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("ownerId")


static func get_namespace_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):seasonRating:(?<namespaceName>.+):user:(?<userId>.+):reward:received:(?<seasonName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("namespaceName")


static func get_user_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):seasonRating:(?<namespaceName>.+):user:(?<userId>.+):reward:received:(?<seasonName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("userId")


static func get_season_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):seasonRating:(?<namespaceName>.+):user:(?<userId>.+):reward:received:(?<seasonName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("seasonName")


static func from_dict(data) -> Gs2SeasonRatingReceivedSeasonReward:
    if data == null:
        return null
    var ret = Gs2SeasonRatingReceivedSeasonReward.new()
    ret.received_season_reward_id = null if data.get("receivedSeasonRewardId") == null else str(data.get("receivedSeasonRewardId"))
    ret.season_name = null if data.get("seasonName") == null else str(data.get("seasonName"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.received_at = null if data.get("receivedAt") == null else int(data.get("receivedAt"))
    ret.revision = null if data.get("revision") == null else int(data.get("revision"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["receivedSeasonRewardId"] = received_season_reward_id
    ret["seasonName"] = season_name
    ret["userId"] = user_id
    ret["receivedAt"] = received_at
    ret["revision"] = revision
    return ret