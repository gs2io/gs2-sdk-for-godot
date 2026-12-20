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
class_name Gs2GlobalCounterServiceCache
extends RefCounted


static func _parse(payload):
    if payload == null:
        return null
    if payload is Dictionary:
        return payload
    if payload is String and payload != "":
        return JSON.parse_string(payload)
    return null


static func put_user_data(
    cache: Gs2CacheDatabase,
    namespace_name,
    user_id,
    time_offset,
    kind: String,
    payload
):
    if kind == "contribution":
        var item = Gs2GlobalCounterContribution.from_dict(_parse(payload))
        if item == null:
            return null
        return Gs2GlobalCounterContributionCache.put_user_data(
            item,
            cache,
            namespace_name,
            user_id,
            time_offset
        )
    if kind == "receivedReward":
        var item = Gs2GlobalCounterReceivedReward.from_dict(_parse(payload))
        if item == null:
            return null
        return Gs2GlobalCounterReceivedRewardCache.put_user_data(
            item,
            cache,
            namespace_name,
            user_id,
            time_offset
        )
    return null


static func set_list_cached(
    cache: Gs2CacheDatabase,
    time_offset,
    kind: String,
    parent_key: String
) -> bool:
    if kind == "contribution":
        cache.set_list_cached("Gs2GlobalCounterContribution", parent_key)
        return true
    if kind == "receivedReward":
        cache.set_list_cached("Gs2GlobalCounterReceivedReward", parent_key)
        return true
    return false


# ネームスペースのマスターデータを丸ごと入れ替え、明示的に消すまで残す。戻り値は入れた件数。
# 購読者への通知は callbacks に足すので、全部入れ替えてから呼ぶ
static func replace_master_data(
    cache: Gs2CacheDatabase,
    namespace_name: String,
    entries: Array,
    callbacks: Array
) -> int:
    var prefix = "globalCounter:" + namespace_name + ":"
    var loaded = 0
    loaded += cache.replace_lists("Gs2GlobalCounterCounterModel", prefix, _master_data_items(entries, "counterModel", func(payload):
        var item = Gs2GlobalCounterCounterModel.from_dict(payload)
        return [
            Gs2GlobalCounterCounterModelCache.cache_parent_key(
                namespace_name,
                null
            ),
            Gs2GlobalCounterCounterModelCache.cache_key(
                item.name
            ),
            item,
        ]), callbacks)
    return loaded


# 読めないモデルが混ざった種別は、欠けた一覧を全件と見せないように空にして、今までどおり問い合わせさせる
static func _master_data_items(entries: Array, kind: String, to_item: Callable) -> Array:
    var items = []
    for entry in entries:
        if entry.kind != kind:
            continue
        var payload = _parse(entry.payload)
        if not payload is Dictionary:
            return []
        items.append(to_item.call(payload))
    return items


static func put_cache(
    cache: Gs2CacheDatabase,
    user_id,
    method: String,
    request_payload,
    result_payload
) -> void:
    if method == "describeNamespaces":
        Gs2GlobalCounterDescribeNamespacesMethodCache.put_cache(
            Gs2GlobalCounterDescribeNamespacesResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterDescribeNamespacesRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "createNamespace":
        Gs2GlobalCounterCreateNamespaceMethodCache.put_cache(
            Gs2GlobalCounterCreateNamespaceResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterCreateNamespaceRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getNamespaceStatus":
        Gs2GlobalCounterGetNamespaceStatusMethodCache.put_cache(
            Gs2GlobalCounterGetNamespaceStatusResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetNamespaceStatusRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getNamespace":
        Gs2GlobalCounterGetNamespaceMethodCache.put_cache(
            Gs2GlobalCounterGetNamespaceResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetNamespaceRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "updateNamespace":
        Gs2GlobalCounterUpdateNamespaceMethodCache.put_cache(
            Gs2GlobalCounterUpdateNamespaceResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterUpdateNamespaceRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "deleteNamespace":
        Gs2GlobalCounterDeleteNamespaceMethodCache.put_cache(
            Gs2GlobalCounterDeleteNamespaceResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterDeleteNamespaceRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getServiceVersion":
        Gs2GlobalCounterGetServiceVersionMethodCache.put_cache(
            Gs2GlobalCounterGetServiceVersionResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetServiceVersionRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "dumpUserDataByUserId":
        Gs2GlobalCounterDumpUserDataByUserIdMethodCache.put_cache(
            Gs2GlobalCounterDumpUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterDumpUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "checkDumpUserDataByUserId":
        Gs2GlobalCounterCheckDumpUserDataByUserIdMethodCache.put_cache(
            Gs2GlobalCounterCheckDumpUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterCheckDumpUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "cleanUserDataByUserId":
        Gs2GlobalCounterCleanUserDataByUserIdMethodCache.put_cache(
            Gs2GlobalCounterCleanUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterCleanUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "checkCleanUserDataByUserId":
        Gs2GlobalCounterCheckCleanUserDataByUserIdMethodCache.put_cache(
            Gs2GlobalCounterCheckCleanUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterCheckCleanUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "prepareImportUserDataByUserId":
        Gs2GlobalCounterPrepareImportUserDataByUserIdMethodCache.put_cache(
            Gs2GlobalCounterPrepareImportUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterPrepareImportUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "importUserDataByUserId":
        Gs2GlobalCounterImportUserDataByUserIdMethodCache.put_cache(
            Gs2GlobalCounterImportUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterImportUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "checkImportUserDataByUserId":
        Gs2GlobalCounterCheckImportUserDataByUserIdMethodCache.put_cache(
            Gs2GlobalCounterCheckImportUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterCheckImportUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getCounter":
        Gs2GlobalCounterGetCounterMethodCache.put_cache(
            Gs2GlobalCounterGetCounterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetCounterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getCounters":
        Gs2GlobalCounterGetCountersMethodCache.put_cache(
            Gs2GlobalCounterGetCountersResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetCountersRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "verifyCounterValueByUserId":
        Gs2GlobalCounterVerifyCounterValueByUserIdMethodCache.put_cache(
            Gs2GlobalCounterVerifyCounterValueByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterVerifyCounterValueByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "describeContributions":
        Gs2GlobalCounterDescribeContributionsMethodCache.put_cache(
            Gs2GlobalCounterDescribeContributionsResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterDescribeContributionsRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "describeContributionsByUserId":
        Gs2GlobalCounterDescribeContributionsByUserIdMethodCache.put_cache(
            Gs2GlobalCounterDescribeContributionsByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterDescribeContributionsByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getContribution":
        Gs2GlobalCounterGetContributionMethodCache.put_cache(
            Gs2GlobalCounterGetContributionResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetContributionRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getContributionByUserId":
        Gs2GlobalCounterGetContributionByUserIdMethodCache.put_cache(
            Gs2GlobalCounterGetContributionByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetContributionByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "increaseByUserId":
        Gs2GlobalCounterIncreaseByUserIdMethodCache.put_cache(
            Gs2GlobalCounterIncreaseByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterIncreaseByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "countUpByUserId":
        Gs2GlobalCounterCountUpByUserIdMethodCache.put_cache(
            Gs2GlobalCounterCountUpByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterCountUpByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "decreaseByUserId":
        Gs2GlobalCounterDecreaseByUserIdMethodCache.put_cache(
            Gs2GlobalCounterDecreaseByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterDecreaseByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "verifyContributionByUserId":
        Gs2GlobalCounterVerifyContributionByUserIdMethodCache.put_cache(
            Gs2GlobalCounterVerifyContributionByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterVerifyContributionByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "describeReceivedRewards":
        Gs2GlobalCounterDescribeReceivedRewardsMethodCache.put_cache(
            Gs2GlobalCounterDescribeReceivedRewardsResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterDescribeReceivedRewardsRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "describeReceivedRewardsByUserId":
        Gs2GlobalCounterDescribeReceivedRewardsByUserIdMethodCache.put_cache(
            Gs2GlobalCounterDescribeReceivedRewardsByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterDescribeReceivedRewardsByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getReceivedReward":
        Gs2GlobalCounterGetReceivedRewardMethodCache.put_cache(
            Gs2GlobalCounterGetReceivedRewardResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetReceivedRewardRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getReceivedRewardByUserId":
        Gs2GlobalCounterGetReceivedRewardByUserIdMethodCache.put_cache(
            Gs2GlobalCounterGetReceivedRewardByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetReceivedRewardByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "receiveReward":
        Gs2GlobalCounterReceiveRewardMethodCache.put_cache(
            Gs2GlobalCounterReceiveRewardResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterReceiveRewardRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "receiveRewardByUserId":
        Gs2GlobalCounterReceiveRewardByUserIdMethodCache.put_cache(
            Gs2GlobalCounterReceiveRewardByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterReceiveRewardByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "markReceivedByUserId":
        Gs2GlobalCounterMarkReceivedByUserIdMethodCache.put_cache(
            Gs2GlobalCounterMarkReceivedByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterMarkReceivedByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "describeCounterModelMasters":
        Gs2GlobalCounterDescribeCounterModelMastersMethodCache.put_cache(
            Gs2GlobalCounterDescribeCounterModelMastersResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterDescribeCounterModelMastersRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "createCounterModelMaster":
        Gs2GlobalCounterCreateCounterModelMasterMethodCache.put_cache(
            Gs2GlobalCounterCreateCounterModelMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterCreateCounterModelMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getCounterModelMaster":
        Gs2GlobalCounterGetCounterModelMasterMethodCache.put_cache(
            Gs2GlobalCounterGetCounterModelMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetCounterModelMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "updateCounterModelMaster":
        Gs2GlobalCounterUpdateCounterModelMasterMethodCache.put_cache(
            Gs2GlobalCounterUpdateCounterModelMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterUpdateCounterModelMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "deleteCounterModelMaster":
        Gs2GlobalCounterDeleteCounterModelMasterMethodCache.put_cache(
            Gs2GlobalCounterDeleteCounterModelMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterDeleteCounterModelMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "exportMaster":
        Gs2GlobalCounterExportMasterMethodCache.put_cache(
            Gs2GlobalCounterExportMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterExportMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getCurrentCounterMaster":
        Gs2GlobalCounterGetCurrentCounterMasterMethodCache.put_cache(
            Gs2GlobalCounterGetCurrentCounterMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetCurrentCounterMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "preUpdateCurrentCounterMaster":
        Gs2GlobalCounterPreUpdateCurrentCounterMasterMethodCache.put_cache(
            Gs2GlobalCounterPreUpdateCurrentCounterMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterPreUpdateCurrentCounterMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "updateCurrentCounterMaster":
        Gs2GlobalCounterUpdateCurrentCounterMasterMethodCache.put_cache(
            Gs2GlobalCounterUpdateCurrentCounterMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterUpdateCurrentCounterMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "updateCurrentCounterMasterFromGitHub":
        Gs2GlobalCounterUpdateCurrentCounterMasterFromGitHubMethodCache.put_cache(
            Gs2GlobalCounterUpdateCurrentCounterMasterFromGitHubResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterUpdateCurrentCounterMasterFromGitHubRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "describeCounterModels":
        Gs2GlobalCounterDescribeCounterModelsMethodCache.put_cache(
            Gs2GlobalCounterDescribeCounterModelsResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterDescribeCounterModelsRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getCounterModel":
        Gs2GlobalCounterGetCounterModelMethodCache.put_cache(
            Gs2GlobalCounterGetCounterModelResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2GlobalCounterGetCounterModelRequest.from_dict(_parse(request_payload))
        )
        return
    pass