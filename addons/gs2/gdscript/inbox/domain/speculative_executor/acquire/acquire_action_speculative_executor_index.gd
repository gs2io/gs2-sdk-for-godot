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
class_name Gs2InboxAcquireActionSpeculativeExecutorIndex
extends RefCounted


static func execute(
    gs2,
    access_token,
    acquire_action: Gs2AcquireAction,
    rate_value
) -> Gs2AsyncResult:
    var action_string = acquire_action.action
    action_string = action_string.replace("{region}", gs2.rest_session.region)
    action_string = action_string.replace("{ownerId}", "" if gs2.rest_session.owner_id == null else gs2.rest_session.owner_id)
    action_string = action_string.replace("{userId}", "" if access_token == null or access_token.user_id == null else access_token.user_id)
    acquire_action.action = action_string
    if Gs2InboxSendMessageByUserIdSpeculativeExecutor.action() == acquire_action.action:
        var request = Gs2InboxSendMessageByUserIdRequest.from_dict(JSON.parse_string(acquire_action.request))
        if rate_value != 1:
            request = Gs2InboxMessageSendMessageByUserIdExecutable.rate(request, rate_value)
        return await Gs2InboxSendMessageByUserIdSpeculativeExecutor.execute(
            gs2,
            access_token,
            request
        )
    if Gs2InboxCloseMessageByUserIdSpeculativeExecutor.action() == acquire_action.action:
        var request = Gs2InboxCloseMessageByUserIdRequest.from_dict(JSON.parse_string(acquire_action.request))
        if rate_value != 1:
            request = Gs2InboxMessageCloseMessageByUserIdExecutable.rate(request, rate_value)
        return await Gs2InboxCloseMessageByUserIdSpeculativeExecutor.execute(
            gs2,
            access_token,
            request
        )
    if Gs2InboxRestoreMessageByUserIdSpeculativeExecutor.action() == acquire_action.action:
        var request = Gs2InboxRestoreMessageByUserIdRequest.from_dict(JSON.parse_string(acquire_action.request))
        if rate_value != 1:
            request = Gs2InboxMessageRestoreMessageByUserIdExecutable.rate(request, rate_value)
        return await Gs2InboxRestoreMessageByUserIdSpeculativeExecutor.execute(
            gs2,
            access_token,
            request
        )
    return Gs2AsyncResult.new(null, null)