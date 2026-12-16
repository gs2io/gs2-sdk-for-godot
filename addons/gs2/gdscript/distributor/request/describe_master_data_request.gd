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
class_name Gs2DistributorDescribeMasterDataRequest
extends Gs2Request


var targets = null
var page_token = null


func with_targets(v) -> Gs2DistributorDescribeMasterDataRequest:
    targets = v
    return self


func with_page_token(v) -> Gs2DistributorDescribeMasterDataRequest:
    page_token = v
    return self


static func from_dict(data) -> Gs2DistributorDescribeMasterDataRequest:
    if data == null:
        return null
    var ret = Gs2DistributorDescribeMasterDataRequest.new()
    ret.targets = null if data.get("targets") == null else data.get("targets").map(func(v): return Gs2DistributorMasterDataTarget.from_dict(v))
    ret.page_token = null if data.get("pageToken") == null else str(data.get("pageToken"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["targets"] = null if targets == null else targets.map(func(v): return null if v == null else v.to_dict())
    ret["pageToken"] = page_token
    return ret