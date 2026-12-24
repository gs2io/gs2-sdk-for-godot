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
class_name Gs2AccountRevocationSetting
extends RefCounted


var revoke_on_delete_take_over = null
var revoke_on_delete_account = null


func with_revoke_on_delete_take_over(v) -> Gs2AccountRevocationSetting:
    revoke_on_delete_take_over = v
    return self


func with_revoke_on_delete_account(v) -> Gs2AccountRevocationSetting:
    revoke_on_delete_account = v
    return self


static func from_dict(data) -> Gs2AccountRevocationSetting:
    if data == null:
        return null
    var ret = Gs2AccountRevocationSetting.new()
    ret.revoke_on_delete_take_over = null if data.get("revokeOnDeleteTakeOver") == null else bool(data.get("revokeOnDeleteTakeOver"))
    ret.revoke_on_delete_account = null if data.get("revokeOnDeleteAccount") == null else bool(data.get("revokeOnDeleteAccount"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["revokeOnDeleteTakeOver"] = revoke_on_delete_take_over
    ret["revokeOnDeleteAccount"] = revoke_on_delete_account
    return ret