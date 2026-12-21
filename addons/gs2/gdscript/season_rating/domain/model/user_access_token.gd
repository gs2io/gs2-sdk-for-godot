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
class_name Gs2SeasonRatingUserAccessTokenDomain
extends RefCounted

var _gs2: Gs2DomainCore
var _client: Gs2SeasonRatingRestClient
var namespace_name: Variant = null
var access_token: Gs2AuthAccessToken
var user_id: Variant:
    get:
        return null if access_token == null else access_token.user_id
var next_page_token: Variant = null


func _init(
    gs2: Gs2DomainCore,
    namespace_name_,
    access_token_
):
    _gs2 = gs2
    _client = Gs2SeasonRatingRestClient.new(gs2.rest_session)
    namespace_name = namespace_name_
    access_token = access_token_
func ballot(
    season_name,
    session_name,
    number_of_player,
    key_id
) -> Gs2SeasonRatingBallotAccessTokenDomain:
    return Gs2SeasonRatingBallotAccessTokenDomain.new(
        _gs2,
        namespace_name,
        access_token,
        season_name,
        session_name,
        number_of_player,
        key_id
    )


func participations(
) -> Gs2SeasonRatingDescribeParticipationsIterator:
    return Gs2SeasonRatingDescribeParticipationsIterator.new(
        _gs2,
        _client,
        namespace_name,
        access_token
    )


func subscribe_participations(
    callback: Callable
) -> int:
    return _gs2.cache.list_subscribe(
        "Gs2SeasonRatingParticipation",
        Gs2SeasonRatingParticipationCache.cache_parent_key(
            namespace_name,
            user_id,
            null if access_token == null else access_token.time_offset
        ),
        callback
    )


func unsubscribe_participations(
    callback_id: int
) -> void:
    _gs2.cache.list_unsubscribe(
        "Gs2SeasonRatingParticipation",
        Gs2SeasonRatingParticipationCache.cache_parent_key(
            namespace_name,
            user_id,
            null if access_token == null else access_token.time_offset
        ),
        callback_id
    )


func invalidate_participations(
) -> void:
    _gs2.cache.clear_list_cache(
        "Gs2SeasonRatingParticipation",
        Gs2SeasonRatingParticipationCache.cache_parent_key(
            namespace_name,
            user_id,
            null if access_token == null else access_token.time_offset
        )
    )
func participation(
    season_name
) -> Gs2SeasonRatingParticipationAccessTokenDomain:
    return Gs2SeasonRatingParticipationAccessTokenDomain.new(
        _gs2,
        namespace_name,
        access_token,
        season_name
    )


func received_season_rewards(
) -> Gs2SeasonRatingDescribeReceivedSeasonRewardsIterator:
    return Gs2SeasonRatingDescribeReceivedSeasonRewardsIterator.new(
        _gs2,
        _client,
        namespace_name,
        access_token
    )


func subscribe_received_season_rewards(
    callback: Callable
) -> int:
    return _gs2.cache.list_subscribe(
        "Gs2SeasonRatingReceivedSeasonReward",
        Gs2SeasonRatingReceivedSeasonRewardCache.cache_parent_key(
            namespace_name,
            user_id,
            null if access_token == null else access_token.time_offset
        ),
        callback
    )


func unsubscribe_received_season_rewards(
    callback_id: int
) -> void:
    _gs2.cache.list_unsubscribe(
        "Gs2SeasonRatingReceivedSeasonReward",
        Gs2SeasonRatingReceivedSeasonRewardCache.cache_parent_key(
            namespace_name,
            user_id,
            null if access_token == null else access_token.time_offset
        ),
        callback_id
    )


func invalidate_received_season_rewards(
) -> void:
    _gs2.cache.clear_list_cache(
        "Gs2SeasonRatingReceivedSeasonReward",
        Gs2SeasonRatingReceivedSeasonRewardCache.cache_parent_key(
            namespace_name,
            user_id,
            null if access_token == null else access_token.time_offset
        )
    )
func received_season_reward(
    season_name
) -> Gs2SeasonRatingReceivedSeasonRewardAccessTokenDomain:
    return Gs2SeasonRatingReceivedSeasonRewardAccessTokenDomain.new(
        _gs2,
        namespace_name,
        access_token,
        season_name
    )