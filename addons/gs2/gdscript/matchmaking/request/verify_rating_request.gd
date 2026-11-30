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
class_name Gs2MatchmakingVerifyRatingRequest
extends Gs2Request


var namespace_name = null
var access_token = null
var rating_name = null
var verify_type = null
var rate_value = null
var duplication_avoider = null


func with_namespace_name(v) -> Gs2MatchmakingVerifyRatingRequest:
    namespace_name = v
    return self


func with_access_token(v) -> Gs2MatchmakingVerifyRatingRequest:
    access_token = v
    return self


func with_rating_name(v) -> Gs2MatchmakingVerifyRatingRequest:
    rating_name = v
    return self


func with_verify_type(v) -> Gs2MatchmakingVerifyRatingRequest:
    verify_type = v
    return self


func with_rate_value(v) -> Gs2MatchmakingVerifyRatingRequest:
    rate_value = v
    return self


func with_duplication_avoider(v) -> Gs2MatchmakingVerifyRatingRequest:
    duplication_avoider = v
    return self


static func from_dict(data) -> Gs2MatchmakingVerifyRatingRequest:
    if data == null:
        return null
    var ret = Gs2MatchmakingVerifyRatingRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.access_token = null if data.get("accessToken") == null else str(data.get("accessToken"))
    ret.rating_name = null if data.get("ratingName") == null else str(data.get("ratingName"))
    ret.verify_type = null if data.get("verifyType") == null else str(data.get("verifyType"))
    ret.rate_value = null if data.get("rateValue") == null else float(data.get("rateValue"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["accessToken"] = access_token
    ret["ratingName"] = rating_name
    ret["verifyType"] = verify_type
    ret["rateValue"] = rate_value
    return ret