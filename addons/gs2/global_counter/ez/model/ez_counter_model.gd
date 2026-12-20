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
class_name Gs2GlobalCounterEzCounterModel
extends RefCounted


var counter_model_id = null
var name = null
var metadata = null
var per_user_limit = 0
var schedule_event_id = null
var rewards = []


func with_counter_model_id(v) -> Gs2GlobalCounterEzCounterModel:
    counter_model_id = v
    return self


func with_name(v) -> Gs2GlobalCounterEzCounterModel:
    name = v
    return self


func with_metadata(v) -> Gs2GlobalCounterEzCounterModel:
    metadata = v
    return self


func with_per_user_limit(v) -> Gs2GlobalCounterEzCounterModel:
    per_user_limit = v
    return self


func with_schedule_event_id(v) -> Gs2GlobalCounterEzCounterModel:
    schedule_event_id = v
    return self


func with_rewards(v) -> Gs2GlobalCounterEzCounterModel:
    rewards = v
    return self


func to_model() -> Gs2GlobalCounterCounterModel:
    var ret = Gs2GlobalCounterCounterModel.new()
    ret.counter_model_id = counter_model_id
    ret.name = name
    ret.metadata = metadata
    ret.per_user_limit = per_user_limit
    ret.schedule_event_id = schedule_event_id
    ret.rewards = null if rewards == null else rewards.map(func(v): return null if v == null else v.to_model())
    return ret


static func from_model(model) -> Gs2GlobalCounterEzCounterModel:
    var ret = Gs2GlobalCounterEzCounterModel.new()
    ret.counter_model_id = model.counter_model_id
    ret.name = model.name
    ret.metadata = model.metadata
    ret.per_user_limit = 0 if model.per_user_limit == null else model.per_user_limit
    ret.schedule_event_id = model.schedule_event_id
    ret.rewards = [] if model.rewards == null else model.rewards.map(func(v): return Gs2GlobalCounterEzCounterReward.from_model(v))
    return ret