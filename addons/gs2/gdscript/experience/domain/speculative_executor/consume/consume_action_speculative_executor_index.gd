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
class_name Gs2ExperienceConsumeActionSpeculativeExecutorIndex
extends RefCounted


static func execute(
    gs2,
    access_token,
    consume_action: Gs2ConsumeAction,
    rate_value
) -> Gs2AsyncResult:
    var action_string = consume_action.action
    action_string = action_string.replace("{region}", gs2.rest_session.region)
    action_string = action_string.replace("{ownerId}", "" if gs2.rest_session.owner_id == null else gs2.rest_session.owner_id)
    action_string = action_string.replace("{userId}", "" if access_token == null or access_token.user_id == null else access_token.user_id)
    consume_action.action = action_string
    if Gs2ExperienceSubExperienceByUserIdSpeculativeExecutor.action() == consume_action.action:
        var request = Gs2ExperienceSubExperienceByUserIdRequest.from_dict(JSON.parse_string(consume_action.request))
        if rate_value != 1:
            request = Gs2ExperienceStatusSubExperienceByUserIdExecutable.rate(request, rate_value)
        return await Gs2ExperienceSubExperienceByUserIdSpeculativeExecutor.execute(
            gs2,
            access_token,
            request
        )
    if Gs2ExperienceSubRankCapByUserIdSpeculativeExecutor.action() == consume_action.action:
        var request = Gs2ExperienceSubRankCapByUserIdRequest.from_dict(JSON.parse_string(consume_action.request))
        if rate_value != 1:
            request = Gs2ExperienceStatusSubRankCapByUserIdExecutable.rate(request, rate_value)
        return await Gs2ExperienceSubRankCapByUserIdSpeculativeExecutor.execute(
            gs2,
            access_token,
            request
        )
    if Gs2ExperienceDeleteStatusByUserIdSpeculativeExecutor.action() == consume_action.action:
        var request = Gs2ExperienceDeleteStatusByUserIdRequest.from_dict(JSON.parse_string(consume_action.request))
        if rate_value != 1:
            request = Gs2ExperienceStatusDeleteStatusByUserIdExecutable.rate(request, rate_value)
        return await Gs2ExperienceDeleteStatusByUserIdSpeculativeExecutor.execute(
            gs2,
            access_token,
            request
        )
    if Gs2ExperienceSubLevelSyncCapacityByUserIdSpeculativeExecutor.action() == consume_action.action:
        var request = Gs2ExperienceSubLevelSyncCapacityByUserIdRequest.from_dict(JSON.parse_string(consume_action.request))
        if rate_value != 1:
            request = Gs2ExperienceLevelSyncSubLevelSyncCapacityByUserIdExecutable.rate(request, rate_value)
        return await Gs2ExperienceSubLevelSyncCapacityByUserIdSpeculativeExecutor.execute(
            gs2,
            access_token,
            request
        )
    return Gs2AsyncResult.new(null, null)