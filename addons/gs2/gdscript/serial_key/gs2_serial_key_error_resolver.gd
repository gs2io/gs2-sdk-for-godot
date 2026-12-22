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
class_name Gs2SerialKeyErrorResolver
extends RefCounted


static func resolve(method: String, error: Gs2Exception) -> Gs2Exception:
    if error == null:
        return null
    match method:
        "VerifyCode", "VerifyCodeByUserId":
            if error.has_error_code("code.failedAttempt.locked"):
                return Gs2SerialKeyTooManyFailedAttemptsException.new(error)
        "Use", "UseByUserId":
            if error.has_error_code("code.status.invalid"):
                return Gs2SerialKeyAlreadyUsedException.new(error)
            elif error.has_error_code("code.code.notFound"):
                return Gs2SerialKeyCodeNotFoundException.new(error)
            elif error.has_error_code("code.failedAttempt.locked"):
                return Gs2SerialKeyTooManyFailedAttemptsException.new(error)
        "AcquireCampaignRewardByUserId":
            if error.has_error_code("code.code.notFound"):
                return Gs2SerialKeyCodeNotFoundException.new(error)
            elif error.has_error_code("code.campaignCode.disabled"):
                return Gs2SerialKeyCampaignCodeDisabledException.new(error)
            elif error.has_error_code("campaign.acquireActions.empty"):
                return Gs2SerialKeyNoCampaignRewardException.new(error)
        "InvalidateSerialKey", "ActivateSerialKey":
            if error.has_error_code("code.status.invalid"):
                return Gs2SerialKeyAlreadyUsedException.new(error)
            elif error.has_error_code("code.code.notFound"):
                return Gs2SerialKeyCodeNotFoundException.new(error)
    return error