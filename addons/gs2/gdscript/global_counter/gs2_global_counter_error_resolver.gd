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
class_name Gs2GlobalCounterErrorResolver
extends RefCounted


static func resolve(method: String, error: Gs2Exception) -> Gs2Exception:
    if error == null:
        return null
    match method:
        "IncreaseByUserId", "CountUpByUserId":
            if error.has_error_code("globalCounter.counter.outOfPeriod"):
                return Gs2GlobalCounterOutOfPeriodException.new(error)
            elif error.has_error_code("globalCounter.contribution.limitExceeded"):
                return Gs2GlobalCounterPerUserLimitExceededException.new(error)
        "DecreaseByUserId":
            if error.has_error_code("globalCounter.counter.outOfPeriod"):
                return Gs2GlobalCounterOutOfPeriodException.new(error)
            elif error.has_error_code("globalCounter.contribution.notEnough"):
                return Gs2GlobalCounterNotEnoughContributionException.new(error)
        "ReceiveReward", "ReceiveRewardByUserId":
            if error.has_error_code("globalCounter.reward.thresholdNotReached"):
                return Gs2GlobalCounterThresholdNotReachedException.new(error)
            elif error.has_error_code("globalCounter.contribution.notEnough"):
                return Gs2GlobalCounterNotEnoughContributionException.new(error)
            elif error.has_error_code("globalCounter.reward.alreadyReceived"):
                return Gs2GlobalCounterRewardAlreadyReceivedException.new(error)
        "MarkReceivedByUserId":
            if error.has_error_code("globalCounter.reward.alreadyReceived"):
                return Gs2GlobalCounterRewardAlreadyReceivedException.new(error)
    return error