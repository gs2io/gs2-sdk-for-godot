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
class_name Gs2ChatEzUserDomain
extends RefCounted


var _domain: Gs2ChatUserDomain
var _connection: Gs2Connection
var next_page_token: Variant:
    get:
        return _domain.next_page_token
var namespace_name: Variant:
    get:
        return null if _domain == null else _domain.namespace_name
var user_id: Variant:
    get:
        return null if _domain == null else _domain.user_id


func _init(
    domain: Gs2ChatUserDomain,
    connection: Gs2Connection
):
    _domain = domain
    _connection = connection


func room(
    room_name,
    password = null
) -> Gs2ChatEzRoomDomain:
    return Gs2ChatEzRoomDomain.new(
        _domain.room(
            room_name,
            password
        ),
        _connection
    )


func subscribe(
    room_name
) -> Gs2ChatEzSubscribeDomain:
    return Gs2ChatEzSubscribeDomain.new(
        _domain.subscribe(
            room_name
        ),
        _connection
    )


func post_ban(
    post_ban_name
) -> Gs2ChatEzPostBanDomain:
    return Gs2ChatEzPostBanDomain.new(
        _domain.post_ban(
            post_ban_name
        ),
        _connection
    )