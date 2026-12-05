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
class_name Gs2EnhanceRestoreProgressByUserIdRequest
extends Gs2Request


var namespace_name = null
var user_id = null
var progress = null
var time_offset_token = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2EnhanceRestoreProgressByUserIdRequest:
    namespace_name = v
    return self


func with_user_id(v) -> Gs2EnhanceRestoreProgressByUserIdRequest:
    user_id = v
    return self


func with_progress(v) -> Gs2EnhanceRestoreProgressByUserIdRequest:
    progress = v
    return self


func with_time_offset_token(v) -> Gs2EnhanceRestoreProgressByUserIdRequest:
    time_offset_token = v
    return self


func with_duplication_avoider(v) -> Gs2EnhanceRestoreProgressByUserIdRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2EnhanceRestoreProgressByUserIdRequest:
    if data == null:
        return null
    var ret = Gs2EnhanceRestoreProgressByUserIdRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.progress = null if data.get("progress") == null else Gs2EnhanceProgress.from_dict(data.get("progress"))
    ret.time_offset_token = null if data.get("timeOffsetToken") == null else str(data.get("timeOffsetToken"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["userId"] = user_id
    ret["progress"] = null if progress == null else progress.to_dict()
    ret["timeOffsetToken"] = time_offset_token
    return ret