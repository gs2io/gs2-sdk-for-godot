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
class_name Gs2GlobalCounterEzCounter
extends RefCounted


var counter_id = null
var counter_name = null
var target_id = null
var season = 0
var value = 0
var updated_at = 0


func with_counter_id(v) -> Gs2GlobalCounterEzCounter:
    counter_id = v
    return self


func with_counter_name(v) -> Gs2GlobalCounterEzCounter:
    counter_name = v
    return self


func with_target_id(v) -> Gs2GlobalCounterEzCounter:
    target_id = v
    return self


func with_season(v) -> Gs2GlobalCounterEzCounter:
    season = v
    return self


func with_value(v) -> Gs2GlobalCounterEzCounter:
    value = v
    return self


func with_updated_at(v) -> Gs2GlobalCounterEzCounter:
    updated_at = v
    return self


func to_model() -> Gs2GlobalCounterCounter:
    var ret = Gs2GlobalCounterCounter.new()
    ret.counter_id = counter_id
    ret.counter_name = counter_name
    ret.target_id = target_id
    ret.season = season
    ret.value = value
    ret.updated_at = updated_at
    return ret


static func from_model(model) -> Gs2GlobalCounterEzCounter:
    var ret = Gs2GlobalCounterEzCounter.new()
    ret.counter_id = model.counter_id
    ret.counter_name = model.counter_name
    ret.target_id = model.target_id
    ret.season = 0 if model.season == null else model.season
    ret.value = 0 if model.value == null else model.value
    ret.updated_at = 0 if model.updated_at == null else model.updated_at
    return ret