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
class_name Gs2FormationEzPropertyFormModel
extends RefCounted


var name = null
var metadata = null
var slots = []
var enable_unique_property_id = null
var unique_property_id_regex = null


func with_name(v) -> Gs2FormationEzPropertyFormModel:
    name = v
    return self


func with_metadata(v) -> Gs2FormationEzPropertyFormModel:
    metadata = v
    return self


func with_slots(v) -> Gs2FormationEzPropertyFormModel:
    slots = v
    return self


func with_enable_unique_property_id(v) -> Gs2FormationEzPropertyFormModel:
    enable_unique_property_id = v
    return self


func with_unique_property_id_regex(v) -> Gs2FormationEzPropertyFormModel:
    unique_property_id_regex = v
    return self


func to_model() -> Gs2FormationPropertyFormModel:
    var ret = Gs2FormationPropertyFormModel.new()
    ret.name = name
    ret.metadata = metadata
    ret.slots = null if slots == null else slots.map(func(v): return null if v == null else v.to_model())
    ret.enable_unique_property_id = enable_unique_property_id
    ret.unique_property_id_regex = unique_property_id_regex
    return ret


static func from_model(model) -> Gs2FormationEzPropertyFormModel:
    var ret = Gs2FormationEzPropertyFormModel.new()
    ret.name = model.name
    ret.metadata = model.metadata
    ret.slots = [] if model.slots == null else model.slots.map(func(v): return Gs2FormationEzSlotModel.from_model(v))
    ret.enable_unique_property_id = model.enable_unique_property_id
    ret.unique_property_id_regex = model.unique_property_id_regex
    return ret