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
class_name Gs2Ranking2IgnoreUser
extends RefCounted


var user_id = null
var created_at = null


func with_user_id(v) -> Gs2Ranking2IgnoreUser:
    user_id = v
    return self


func with_created_at(v) -> Gs2Ranking2IgnoreUser:
    created_at = v
    return self


static func from_dict(data) -> Gs2Ranking2IgnoreUser:
    if data == null:
        return null
    var ret = Gs2Ranking2IgnoreUser.new()
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.created_at = null if data.get("createdAt") == null else int(data.get("createdAt"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["userId"] = user_id
    ret["createdAt"] = created_at
    return ret