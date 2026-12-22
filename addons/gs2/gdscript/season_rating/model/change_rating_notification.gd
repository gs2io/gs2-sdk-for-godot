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
class_name Gs2SeasonRatingChangeRatingNotification
extends RefCounted


var namespace_name = null
var season_name = null
var user_id = null
var experience_namespace_name = null
var experience_name = null
var property_id = null


func with_namespace_name(v) -> Gs2SeasonRatingChangeRatingNotification:
    namespace_name = v
    return self


func with_season_name(v) -> Gs2SeasonRatingChangeRatingNotification:
    season_name = v
    return self


func with_user_id(v) -> Gs2SeasonRatingChangeRatingNotification:
    user_id = v
    return self


func with_experience_namespace_name(v) -> Gs2SeasonRatingChangeRatingNotification:
    experience_namespace_name = v
    return self


func with_experience_name(v) -> Gs2SeasonRatingChangeRatingNotification:
    experience_name = v
    return self


func with_property_id(v) -> Gs2SeasonRatingChangeRatingNotification:
    property_id = v
    return self


static func from_dict(data) -> Gs2SeasonRatingChangeRatingNotification:
    if data == null:
        return null
    var ret = Gs2SeasonRatingChangeRatingNotification.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.season_name = null if data.get("seasonName") == null else str(data.get("seasonName"))
    ret.user_id = null if data.get("userId") == null else str(data.get("userId"))
    ret.experience_namespace_name = null if data.get("experienceNamespaceName") == null else str(data.get("experienceNamespaceName"))
    ret.experience_name = null if data.get("experienceName") == null else str(data.get("experienceName"))
    ret.property_id = null if data.get("propertyId") == null else str(data.get("propertyId"))
    return ret