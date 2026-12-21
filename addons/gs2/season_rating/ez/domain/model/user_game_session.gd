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
class_name Gs2SeasonRatingEzUserGameSessionDomain
extends RefCounted


var _domain: Gs2SeasonRatingUserAccessTokenDomain
var _game_session: Variant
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
    domain: Gs2SeasonRatingUserAccessTokenDomain,
    game_session: Variant,
    connection: Gs2Connection
):
    _domain = domain
    _game_session = game_session
    _connection = connection


func participations(
) -> Gs2SeasonRatingEzListParticipationsIterator:
    return Gs2SeasonRatingEzListParticipationsIterator.new(
        _domain,
        _game_session,
        _connection
    )


func subscribe_participations(
    callback: Callable
) -> int:
    return _domain.subscribe_participations(
        func(items): callback.call([] if items == null else items.map(func(v): return Gs2SeasonRatingEzParticipation.from_model(v)))
    )


func unsubscribe_participations(
    callback_id: int
) -> void:
    _domain.unsubscribe_participations(
        callback_id
    )


func received_season_rewards(
) -> Gs2SeasonRatingEzListReceivedSeasonRewardsIterator:
    return Gs2SeasonRatingEzListReceivedSeasonRewardsIterator.new(
        _domain,
        _game_session,
        _connection
    )


func subscribe_received_season_rewards(
    callback: Callable
) -> int:
    return _domain.subscribe_received_season_rewards(
        func(items): callback.call([] if items == null else items.map(func(v): return Gs2SeasonRatingEzReceivedSeasonReward.from_model(v)))
    )


func unsubscribe_received_season_rewards(
    callback_id: int
) -> void:
    _domain.unsubscribe_received_season_rewards(
        callback_id
    )


func ballot(
    season_name,
    session_name,
    number_of_player,
    key_id
) -> Gs2SeasonRatingEzBallotGameSessionDomain:
    return Gs2SeasonRatingEzBallotGameSessionDomain.new(
        _domain.ballot(
            season_name,
            session_name,
            number_of_player,
            key_id
        ),
        _game_session,
        _connection
    )


func participation(
    season_name
) -> Gs2SeasonRatingEzParticipationGameSessionDomain:
    return Gs2SeasonRatingEzParticipationGameSessionDomain.new(
        _domain.participation(
            season_name
        ),
        _game_session,
        _connection
    )


func received_season_reward(
    season_name
) -> Gs2SeasonRatingEzReceivedSeasonRewardGameSessionDomain:
    return Gs2SeasonRatingEzReceivedSeasonRewardGameSessionDomain.new(
        _domain.received_season_reward(
            season_name
        ),
        _game_session,
        _connection
    )