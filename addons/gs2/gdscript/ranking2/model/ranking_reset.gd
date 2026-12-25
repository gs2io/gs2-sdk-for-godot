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
class_name Gs2Ranking2RankingReset
extends RefCounted


var ranking_type = null
var ranking_name = null
var season = null
var reset_at = null


func with_ranking_type(v) -> Gs2Ranking2RankingReset:
    ranking_type = v
    return self


func with_ranking_name(v) -> Gs2Ranking2RankingReset:
    ranking_name = v
    return self


func with_season(v) -> Gs2Ranking2RankingReset:
    season = v
    return self


func with_reset_at(v) -> Gs2Ranking2RankingReset:
    reset_at = v
    return self


static func from_dict(data) -> Gs2Ranking2RankingReset:
    if data == null:
        return null
    var ret = Gs2Ranking2RankingReset.new()
    ret.ranking_type = null if data.get("rankingType") == null else str(data.get("rankingType"))
    ret.ranking_name = null if data.get("rankingName") == null else str(data.get("rankingName"))
    ret.season = null if data.get("season") == null else int(data.get("season"))
    ret.reset_at = null if data.get("resetAt") == null else int(data.get("resetAt"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["rankingType"] = ranking_type
    ret["rankingName"] = ranking_name
    ret["season"] = season
    ret["resetAt"] = reset_at
    return ret