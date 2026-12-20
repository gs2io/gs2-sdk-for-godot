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
class_name Gs2GlobalCounterGetNamespaceStatusResult
extends RefCounted


var status = null
var metadata = null


func with_status(v) -> Gs2GlobalCounterGetNamespaceStatusResult:
    status = v
    return self


func with_metadata(v) -> Gs2GlobalCounterGetNamespaceStatusResult:
    metadata = v
    return self


static func from_dict(data) -> Gs2GlobalCounterGetNamespaceStatusResult:
    if data == null:
        return null
    var ret = Gs2GlobalCounterGetNamespaceStatusResult.new()
    ret.status = null if data.get("status") == null else str(data.get("status"))
    ret.metadata = null if data.get("metadata") == null else Gs2ResultMetadata.from_dict(data.get("metadata"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["status"] = status
    ret["metadata"] = null if metadata == null else metadata.to_dict()
    return ret