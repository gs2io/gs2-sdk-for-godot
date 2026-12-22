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
class_name Gs2SeasonRatingEzDomain
extends RefCounted

signal change_rating_notification(
    notification: Gs2SeasonRatingChangeRatingNotification
)


var _domain: Gs2SeasonRating
var _connection: Gs2Connection

func _init(
    ez: Gs2EzDomainCore
):
    _domain = ez.gs2.season_rating
    _connection = ez.connection
    _domain.change_rating_notification.connect(
        func(notification): change_rating_notification.emit(notification)
    )


func namespace_(
    namespace_name
) -> Gs2SeasonRatingEzNamespaceDomain:
    return Gs2SeasonRatingEzNamespaceDomain.new(
        _domain.namespace_(
            namespace_name
        ),
        _connection
    )