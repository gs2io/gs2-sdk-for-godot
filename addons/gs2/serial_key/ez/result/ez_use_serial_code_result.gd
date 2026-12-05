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
class_name Gs2SerialKeyEzUseSerialCodeResult
extends RefCounted


var item = null
var campaign_model = null
var revert_acquire_actions = []


static func from_model(model) -> Gs2SerialKeyEzUseSerialCodeResult:
    var ret = Gs2SerialKeyEzUseSerialCodeResult.new()
    ret.item = null if model.item == null else Gs2SerialKeyEzSerialKey.from_model(model.item)
    ret.campaign_model = null if model.campaign_model == null else Gs2SerialKeyEzCampaignModel.from_model(model.campaign_model)
    ret.revert_acquire_actions = [] if model.revert_acquire_actions == null else model.revert_acquire_actions.map(func(v): return Gs2EzAcquireAction.from_model(v))
    return ret