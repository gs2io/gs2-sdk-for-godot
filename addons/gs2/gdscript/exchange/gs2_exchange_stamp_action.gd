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
class_name Gs2ExchangeStampAction
extends RefCounted


static func consume_action_to_request(action: Gs2ConsumeAction):
    if action.action == "Gs2Exchange:DeleteAwaitByUserId":
        return Gs2ExchangeDeleteAwaitByUserIdRequest.from_dict(JSON.parse_string(action.request))
    push_error("unknown action %s" % str(action.action))
    return null


static func verify_action_to_request(action: Gs2VerifyAction):
    push_error("unknown action %s" % str(action.action))
    return null


static func acquire_action_to_request(action: Gs2AcquireAction):
    if action.action == "Gs2Exchange:ExchangeByUserId":
        return Gs2ExchangeExchangeByUserIdRequest.from_dict(JSON.parse_string(action.request))
    if action.action == "Gs2Exchange:IncrementalExchangeByUserId":
        return Gs2ExchangeIncrementalExchangeByUserIdRequest.from_dict(JSON.parse_string(action.request))
    if action.action == "Gs2Exchange:CreateAwaitByUserId":
        return Gs2ExchangeCreateAwaitByUserIdRequest.from_dict(JSON.parse_string(action.request))
    if action.action == "Gs2Exchange:RestoreAwaitByUserId":
        return Gs2ExchangeRestoreAwaitByUserIdRequest.from_dict(JSON.parse_string(action.request))
    if action.action == "Gs2Exchange:AcquireForceByUserId":
        return Gs2ExchangeAcquireForceByUserIdRequest.from_dict(JSON.parse_string(action.request))
    if action.action == "Gs2Exchange:SkipByUserId":
        return Gs2ExchangeSkipByUserIdRequest.from_dict(JSON.parse_string(action.request))
    push_error("unknown action %s" % str(action.action))
    return null