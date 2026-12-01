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
class_name Gs2FormationUpdatePropertyFormModelMasterRequest
extends Gs2Request


var namespace_name = null
var property_form_model_name = null
var description = null
var metadata = null
var slots = null
var enable_unique_property_id = null
var unique_property_id_regex = null


func with_namespace_name(v) -> Gs2FormationUpdatePropertyFormModelMasterRequest:
    namespace_name = v
    return self


func with_property_form_model_name(v) -> Gs2FormationUpdatePropertyFormModelMasterRequest:
    property_form_model_name = v
    return self


func with_description(v) -> Gs2FormationUpdatePropertyFormModelMasterRequest:
    description = v
    return self


func with_metadata(v) -> Gs2FormationUpdatePropertyFormModelMasterRequest:
    metadata = v
    return self


func with_slots(v) -> Gs2FormationUpdatePropertyFormModelMasterRequest:
    slots = v
    return self


func with_enable_unique_property_id(v) -> Gs2FormationUpdatePropertyFormModelMasterRequest:
    enable_unique_property_id = v
    return self


func with_unique_property_id_regex(v) -> Gs2FormationUpdatePropertyFormModelMasterRequest:
    unique_property_id_regex = v
    return self


static func from_dict(data) -> Gs2FormationUpdatePropertyFormModelMasterRequest:
    if data == null:
        return null
    var ret = Gs2FormationUpdatePropertyFormModelMasterRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.property_form_model_name = null if data.get("propertyFormModelName") == null else str(data.get("propertyFormModelName"))
    ret.description = null if data.get("description") == null else str(data.get("description"))
    ret.metadata = null if data.get("metadata") == null else str(data.get("metadata"))
    ret.slots = null if data.get("slots") == null else data.get("slots").map(func(v): return Gs2FormationSlotModel.from_dict(v))
    ret.enable_unique_property_id = null if data.get("enableUniquePropertyId") == null else str(data.get("enableUniquePropertyId"))
    ret.unique_property_id_regex = null if data.get("uniquePropertyIdRegex") == null else str(data.get("uniquePropertyIdRegex"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["propertyFormModelName"] = property_form_model_name
    ret["description"] = description
    ret["metadata"] = metadata
    ret["slots"] = null if slots == null else slots.map(func(v): return null if v == null else v.to_dict())
    ret["enableUniquePropertyId"] = enable_unique_property_id
    ret["uniquePropertyIdRegex"] = unique_property_id_regex
    return ret