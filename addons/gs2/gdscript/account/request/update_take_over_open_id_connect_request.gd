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
class_name Gs2AccountUpdateTakeOverOpenIdConnectRequest
extends Gs2Request


var namespace_name = null
var access_token = null
var type = null
var id_token = null
var authorization_code = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2AccountUpdateTakeOverOpenIdConnectRequest:
    namespace_name = v
    return self


func with_access_token(v) -> Gs2AccountUpdateTakeOverOpenIdConnectRequest:
    access_token = v
    return self


func with_type(v) -> Gs2AccountUpdateTakeOverOpenIdConnectRequest:
    type = v
    return self


func with_id_token(v) -> Gs2AccountUpdateTakeOverOpenIdConnectRequest:
    id_token = v
    return self


func with_authorization_code(v) -> Gs2AccountUpdateTakeOverOpenIdConnectRequest:
    authorization_code = v
    return self


func with_duplication_avoider(v) -> Gs2AccountUpdateTakeOverOpenIdConnectRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2AccountUpdateTakeOverOpenIdConnectRequest:
    if data == null:
        return null
    var ret = Gs2AccountUpdateTakeOverOpenIdConnectRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.access_token = null if data.get("accessToken") == null else str(data.get("accessToken"))
    ret.type = null if data.get("type") == null else int(data.get("type"))
    ret.id_token = null if data.get("idToken") == null else str(data.get("idToken"))
    ret.authorization_code = null if data.get("authorizationCode") == null else str(data.get("authorizationCode"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["accessToken"] = access_token
    ret["type"] = type
    ret["idToken"] = id_token
    ret["authorizationCode"] = authorization_code
    return ret