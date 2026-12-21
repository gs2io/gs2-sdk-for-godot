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
class_name Gs2SeasonRatingEzUserDomain
extends RefCounted


var _domain: Gs2SeasonRatingUserDomain
var _connection: Gs2Connection
var next_page_token: Variant:
    get:
        return _domain.next_page_token
var namespace_name: Variant:
    get:
        return null if _domain == null else _domain.namespace_name
var user_id: Variant:
    get:
        return null if _domain == null else _domain.user_id


func _init(
    domain: Gs2SeasonRatingUserDomain,
    connection: Gs2Connection
):
    _domain = domain
    _connection = connection


func ballot(
    season_name,
    session_name,
    number_of_player,
    key_id
) -> Gs2SeasonRatingEzBallotDomain:
    return Gs2SeasonRatingEzBallotDomain.new(
        _domain.ballot(
            season_name,
            session_name,
            number_of_player,
            key_id
        ),
        _connection
    )


func participation(
    season_name
) -> Gs2SeasonRatingEzParticipationDomain:
    return Gs2SeasonRatingEzParticipationDomain.new(
        _domain.participation(
            season_name
        ),
        _connection
    )


func received_season_reward(
    season_name
) -> Gs2SeasonRatingEzReceivedSeasonRewardDomain:
    return Gs2SeasonRatingEzReceivedSeasonRewardDomain.new(
        _domain.received_season_reward(
            season_name
        ),
        _connection
    )