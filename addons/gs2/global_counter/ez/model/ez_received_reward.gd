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
class_name Gs2GlobalCounterEzReceivedReward
extends RefCounted


var counter_name = null
var user_id = null
var target_id = null
var season = 0
var received_thresholds = []


func with_counter_name(v) -> Gs2GlobalCounterEzReceivedReward:
    counter_name = v
    return self


func with_user_id(v) -> Gs2GlobalCounterEzReceivedReward:
    user_id = v
    return self


func with_target_id(v) -> Gs2GlobalCounterEzReceivedReward:
    target_id = v
    return self


func with_season(v) -> Gs2GlobalCounterEzReceivedReward:
    season = v
    return self


func with_received_thresholds(v) -> Gs2GlobalCounterEzReceivedReward:
    received_thresholds = v
    return self


func to_model() -> Gs2GlobalCounterReceivedReward:
    var ret = Gs2GlobalCounterReceivedReward.new()
    ret.counter_name = counter_name
    ret.user_id = user_id
    ret.target_id = target_id
    ret.season = season
    ret.received_thresholds = null if received_thresholds == null else received_thresholds.map(func(v): return v)
    return ret


static func from_model(model) -> Gs2GlobalCounterEzReceivedReward:
    var ret = Gs2GlobalCounterEzReceivedReward.new()
    ret.counter_name = model.counter_name
    ret.user_id = model.user_id
    ret.target_id = model.target_id
    ret.season = 0 if model.season == null else model.season
    ret.received_thresholds = [] if model.received_thresholds == null else model.received_thresholds.map(func(v): return v)
    return ret