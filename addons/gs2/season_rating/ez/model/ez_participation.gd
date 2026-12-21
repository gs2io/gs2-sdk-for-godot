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
class_name Gs2SeasonRatingEzParticipation
extends RefCounted


var season_name = null
var user_id = null
var created_at = 0


func with_season_name(v) -> Gs2SeasonRatingEzParticipation:
    season_name = v
    return self


func with_user_id(v) -> Gs2SeasonRatingEzParticipation:
    user_id = v
    return self


func with_created_at(v) -> Gs2SeasonRatingEzParticipation:
    created_at = v
    return self


func to_model() -> Gs2SeasonRatingParticipation:
    var ret = Gs2SeasonRatingParticipation.new()
    ret.season_name = season_name
    ret.user_id = user_id
    ret.created_at = created_at
    return ret


static func from_model(model) -> Gs2SeasonRatingEzParticipation:
    var ret = Gs2SeasonRatingEzParticipation.new()
    ret.season_name = model.season_name
    ret.user_id = model.user_id
    ret.created_at = 0 if model.created_at == null else model.created_at
    return ret