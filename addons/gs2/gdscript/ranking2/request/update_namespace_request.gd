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
class_name Gs2Ranking2UpdateNamespaceRequest
extends Gs2Request


var namespace_name = null
var description = null
var transaction_setting = null
var transaction_setting_v2 = null
var put_global_ranking_score_script = null
var put_cluster_ranking_score_script = null
var put_subscribe_ranking_score_script = null
var log_setting = null


func with_namespace_name(v) -> Gs2Ranking2UpdateNamespaceRequest:
    namespace_name = v
    return self


func with_description(v) -> Gs2Ranking2UpdateNamespaceRequest:
    description = v
    return self


func with_transaction_setting(v) -> Gs2Ranking2UpdateNamespaceRequest:
    transaction_setting = v
    return self


func with_transaction_setting_v2(v) -> Gs2Ranking2UpdateNamespaceRequest:
    transaction_setting_v2 = v
    return self


func with_put_global_ranking_score_script(v) -> Gs2Ranking2UpdateNamespaceRequest:
    put_global_ranking_score_script = v
    return self


func with_put_cluster_ranking_score_script(v) -> Gs2Ranking2UpdateNamespaceRequest:
    put_cluster_ranking_score_script = v
    return self


func with_put_subscribe_ranking_score_script(v) -> Gs2Ranking2UpdateNamespaceRequest:
    put_subscribe_ranking_score_script = v
    return self


func with_log_setting(v) -> Gs2Ranking2UpdateNamespaceRequest:
    log_setting = v
    return self


static func from_dict(data) -> Gs2Ranking2UpdateNamespaceRequest:
    if data == null:
        return null
    var ret = Gs2Ranking2UpdateNamespaceRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.description = null if data.get("description") == null else str(data.get("description"))
    ret.transaction_setting = null if data.get("transactionSetting") == null else Gs2Ranking2TransactionSetting.from_dict(data.get("transactionSetting"))
    ret.transaction_setting_v2 = null if data.get("transactionSettingV2") == null else Gs2Ranking2TransactionSettingV2.from_dict(data.get("transactionSettingV2"))
    ret.put_global_ranking_score_script = null if data.get("putGlobalRankingScoreScript") == null else Gs2Ranking2ScriptSetting.from_dict(data.get("putGlobalRankingScoreScript"))
    ret.put_cluster_ranking_score_script = null if data.get("putClusterRankingScoreScript") == null else Gs2Ranking2ScriptSetting.from_dict(data.get("putClusterRankingScoreScript"))
    ret.put_subscribe_ranking_score_script = null if data.get("putSubscribeRankingScoreScript") == null else Gs2Ranking2ScriptSetting.from_dict(data.get("putSubscribeRankingScoreScript"))
    ret.log_setting = null if data.get("logSetting") == null else Gs2Ranking2LogSetting.from_dict(data.get("logSetting"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["description"] = description
    ret["transactionSetting"] = null if transaction_setting == null else transaction_setting.to_dict()
    ret["transactionSettingV2"] = null if transaction_setting_v2 == null else transaction_setting_v2.to_dict()
    ret["putGlobalRankingScoreScript"] = null if put_global_ranking_score_script == null else put_global_ranking_score_script.to_dict()
    ret["putClusterRankingScoreScript"] = null if put_cluster_ranking_score_script == null else put_cluster_ranking_score_script.to_dict()
    ret["putSubscribeRankingScoreScript"] = null if put_subscribe_ranking_score_script == null else put_subscribe_ranking_score_script.to_dict()
    ret["logSetting"] = null if log_setting == null else log_setting.to_dict()
    return ret