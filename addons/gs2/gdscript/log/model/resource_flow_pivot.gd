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
class_name Gs2LogResourceFlowPivot
extends RefCounted


var pivot_type = null
var key = null
var units = null


func with_pivot_type(v) -> Gs2LogResourceFlowPivot:
    pivot_type = v
    return self


func with_key(v) -> Gs2LogResourceFlowPivot:
    key = v
    return self


func with_units(v) -> Gs2LogResourceFlowPivot:
    units = v
    return self


static func from_dict(data) -> Gs2LogResourceFlowPivot:
    if data == null:
        return null
    var ret = Gs2LogResourceFlowPivot.new()
    ret.pivot_type = null if data.get("pivotType") == null else str(data.get("pivotType"))
    ret.key = null if data.get("key") == null else str(data.get("key"))
    ret.units = null if data.get("units") == null else int(data.get("units"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["pivotType"] = pivot_type
    ret["key"] = key
    ret["units"] = units
    return ret