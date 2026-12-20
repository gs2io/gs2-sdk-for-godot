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
class_name Gs2GlobalCounterEzUserDomain
extends RefCounted


var _domain: Gs2GlobalCounterUserDomain
var _connection: Gs2Connection
var acquire_actions: Variant:
    get:
        return null if _domain.acquire_actions == null else _domain.acquire_actions.map(func(v): return Gs2EzAcquireAction.from_model(v))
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
    domain: Gs2GlobalCounterUserDomain,
    connection: Gs2Connection
):
    _domain = domain
    _connection = connection


func contribution(
    counter_name,
    target_id,
    season
) -> Gs2GlobalCounterEzContributionDomain:
    return Gs2GlobalCounterEzContributionDomain.new(
        _domain.contribution(
            counter_name,
            target_id,
            season
        ),
        _connection
    )


func received_reward(
    counter_name,
    target_id,
    season
) -> Gs2GlobalCounterEzReceivedRewardDomain:
    return Gs2GlobalCounterEzReceivedRewardDomain.new(
        _domain.received_reward(
            counter_name,
            target_id,
            season
        ),
        _connection
    )