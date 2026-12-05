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
class_name Gs2LogResourceFlowLink
extends RefCounted


var source = null
var target = null
var value = null
var units = null
var amount = null


func with_source(v) -> Gs2LogResourceFlowLink:
    source = v
    return self


func with_target(v) -> Gs2LogResourceFlowLink:
    target = v
    return self


func with_value(v) -> Gs2LogResourceFlowLink:
    value = v
    return self


func with_units(v) -> Gs2LogResourceFlowLink:
    units = v
    return self


func with_amount(v) -> Gs2LogResourceFlowLink:
    amount = v
    return self


static func from_dict(data) -> Gs2LogResourceFlowLink:
    if data == null:
        return null
    var ret = Gs2LogResourceFlowLink.new()
    ret.source = null if data.get("source") == null else int(data.get("source"))
    ret.target = null if data.get("target") == null else int(data.get("target"))
    ret.value = null if data.get("value") == null else float(data.get("value"))
    ret.units = null if data.get("units") == null else int(data.get("units"))
    ret.amount = null if data.get("amount") == null else float(data.get("amount"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["source"] = source
    ret["target"] = target
    ret["value"] = value
    ret["units"] = units
    ret["amount"] = amount
    return ret