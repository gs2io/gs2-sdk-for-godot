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
class_name Gs2GlobalCounterEzCounterReward
extends RefCounted


var threshold = 0
var acquire_actions = []
var minimum_contribution = 0


func with_threshold(v) -> Gs2GlobalCounterEzCounterReward:
    threshold = v
    return self


func with_acquire_actions(v) -> Gs2GlobalCounterEzCounterReward:
    acquire_actions = v
    return self


func with_minimum_contribution(v) -> Gs2GlobalCounterEzCounterReward:
    minimum_contribution = v
    return self


func to_model() -> Gs2GlobalCounterCounterReward:
    var ret = Gs2GlobalCounterCounterReward.new()
    ret.threshold = threshold
    ret.acquire_actions = null if acquire_actions == null else acquire_actions.map(func(v): return null if v == null else v.to_model())
    ret.minimum_contribution = minimum_contribution
    return ret


static func from_model(model) -> Gs2GlobalCounterEzCounterReward:
    var ret = Gs2GlobalCounterEzCounterReward.new()
    ret.threshold = 0 if model.threshold == null else model.threshold
    ret.acquire_actions = [] if model.acquire_actions == null else model.acquire_actions.map(func(v): return Gs2EzAcquireAction.from_model(v))
    ret.minimum_contribution = 0 if model.minimum_contribution == null else model.minimum_contribution
    return ret