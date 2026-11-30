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
class_name Gs2DictionaryVerifyEntryCountRequest
extends Gs2Request


var namespace_name = null
var access_token = null
var entry_model_names = null
var verify_type = null
var count = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2DictionaryVerifyEntryCountRequest:
    namespace_name = v
    return self


func with_access_token(v) -> Gs2DictionaryVerifyEntryCountRequest:
    access_token = v
    return self


func with_entry_model_names(v) -> Gs2DictionaryVerifyEntryCountRequest:
    entry_model_names = v
    return self


func with_verify_type(v) -> Gs2DictionaryVerifyEntryCountRequest:
    verify_type = v
    return self


func with_count(v) -> Gs2DictionaryVerifyEntryCountRequest:
    count = v
    return self


func with_duplication_avoider(v) -> Gs2DictionaryVerifyEntryCountRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2DictionaryVerifyEntryCountRequest:
    if data == null:
        return null
    var ret = Gs2DictionaryVerifyEntryCountRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.access_token = null if data.get("accessToken") == null else str(data.get("accessToken"))
    ret.entry_model_names = null if data.get("entryModelNames") == null else data.get("entryModelNames").map(func(v): return str(v))
    ret.verify_type = null if data.get("verifyType") == null else str(data.get("verifyType"))
    ret.count = null if data.get("count") == null else int(data.get("count"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["accessToken"] = access_token
    ret["entryModelNames"] = entry_model_names
    ret["verifyType"] = verify_type
    ret["count"] = count
    return ret