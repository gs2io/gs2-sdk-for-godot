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
class_name Gs2ChatEzPostBan
extends RefCounted


var name = null
var room_name = null
var release_at = 0


func with_name(v) -> Gs2ChatEzPostBan:
    name = v
    return self


func with_room_name(v) -> Gs2ChatEzPostBan:
    room_name = v
    return self


func with_release_at(v) -> Gs2ChatEzPostBan:
    release_at = v
    return self


func to_model() -> Gs2ChatPostBan:
    var ret = Gs2ChatPostBan.new()
    ret.name = name
    ret.room_name = room_name
    ret.release_at = release_at
    return ret


static func from_model(model) -> Gs2ChatEzPostBan:
    var ret = Gs2ChatEzPostBan.new()
    ret.name = model.name
    ret.room_name = model.room_name
    ret.release_at = 0 if model.release_at == null else model.release_at
    return ret