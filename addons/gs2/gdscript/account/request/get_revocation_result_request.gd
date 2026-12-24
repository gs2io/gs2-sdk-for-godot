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
class_name Gs2AccountGetRevocationResultRequest
extends Gs2Request


var namespace_name = null
var schedule_key = null


func with_namespace_name(v) -> Gs2AccountGetRevocationResultRequest:
    namespace_name = v
    return self


func with_schedule_key(v) -> Gs2AccountGetRevocationResultRequest:
    schedule_key = v
    return self


static func from_dict(data) -> Gs2AccountGetRevocationResultRequest:
    if data == null:
        return null
    var ret = Gs2AccountGetRevocationResultRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.schedule_key = null if data.get("scheduleKey") == null else str(data.get("scheduleKey"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["scheduleKey"] = schedule_key
    return ret