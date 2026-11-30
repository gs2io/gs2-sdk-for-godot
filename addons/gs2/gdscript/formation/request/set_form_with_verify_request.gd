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
class_name Gs2FormationSetFormWithVerifyRequest
extends Gs2Request


var namespace_name = null
var access_token = null
var mold_model_name = null
var index = null
var slots = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2FormationSetFormWithVerifyRequest:
    namespace_name = v
    return self


func with_access_token(v) -> Gs2FormationSetFormWithVerifyRequest:
    access_token = v
    return self


func with_mold_model_name(v) -> Gs2FormationSetFormWithVerifyRequest:
    mold_model_name = v
    return self


func with_index(v) -> Gs2FormationSetFormWithVerifyRequest:
    index = v
    return self


func with_slots(v) -> Gs2FormationSetFormWithVerifyRequest:
    slots = v
    return self


func with_duplication_avoider(v) -> Gs2FormationSetFormWithVerifyRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2FormationSetFormWithVerifyRequest:
    if data == null:
        return null
    var ret = Gs2FormationSetFormWithVerifyRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.access_token = null if data.get("accessToken") == null else str(data.get("accessToken"))
    ret.mold_model_name = null if data.get("moldModelName") == null else str(data.get("moldModelName"))
    ret.index = null if data.get("index") == null else int(data.get("index"))
    ret.slots = null if data.get("slots") == null else data.get("slots").map(func(v): return Gs2FormationSlot.from_dict(v))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["accessToken"] = access_token
    ret["moldModelName"] = mold_model_name
    ret["index"] = index
    ret["slots"] = null if slots == null else slots.map(func(v): return null if v == null else v.to_dict())
    return ret