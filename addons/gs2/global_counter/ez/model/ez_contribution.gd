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
class_name Gs2GlobalCounterEzContribution
extends RefCounted


var counter_name = null
var user_id = null
var target_id = null
var season = 0
var value = 0


func with_counter_name(v) -> Gs2GlobalCounterEzContribution:
    counter_name = v
    return self


func with_user_id(v) -> Gs2GlobalCounterEzContribution:
    user_id = v
    return self


func with_target_id(v) -> Gs2GlobalCounterEzContribution:
    target_id = v
    return self


func with_season(v) -> Gs2GlobalCounterEzContribution:
    season = v
    return self


func with_value(v) -> Gs2GlobalCounterEzContribution:
    value = v
    return self


func to_model() -> Gs2GlobalCounterContribution:
    var ret = Gs2GlobalCounterContribution.new()
    ret.counter_name = counter_name
    ret.user_id = user_id
    ret.target_id = target_id
    ret.season = season
    ret.value = value
    return ret


static func from_model(model) -> Gs2GlobalCounterEzContribution:
    var ret = Gs2GlobalCounterEzContribution.new()
    ret.counter_name = model.counter_name
    ret.user_id = model.user_id
    ret.target_id = model.target_id
    ret.season = 0 if model.season == null else model.season
    ret.value = 0 if model.value == null else model.value
    return ret