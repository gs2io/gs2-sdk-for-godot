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
class_name Gs2DeployStackParameter
extends RefCounted


var name = null
var value = null
var use_previous_value = null


func with_name(v) -> Gs2DeployStackParameter:
    name = v
    return self


func with_value(v) -> Gs2DeployStackParameter:
    value = v
    return self


func with_use_previous_value(v) -> Gs2DeployStackParameter:
    use_previous_value = v
    return self


static func from_dict(data) -> Gs2DeployStackParameter:
    if data == null:
        return null
    var ret = Gs2DeployStackParameter.new()
    ret.name = null if data.get("name") == null else str(data.get("name"))
    ret.value = null if data.get("value") == null else str(data.get("value"))
    ret.use_previous_value = null if data.get("usePreviousValue") == null else bool(data.get("usePreviousValue"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["name"] = name
    ret["value"] = value
    ret["usePreviousValue"] = use_previous_value
    return ret