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
class_name Gs2SkillTreeServiceCache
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
    if kind == "status":
        var item = Gs2SkillTreeStatus.from_dict(_parse(payload))
        if item == null:
            return null
        return Gs2SkillTreeStatusCache.put_user_data(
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
    if kind == "status":
        cache.set_list_cached("Gs2SkillTreeStatus", parent_key)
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
    var prefix = "skillTree:" + namespace_name + ":"
    var loaded = 0
    loaded += cache.replace_lists("Gs2SkillTreeNodeModel", prefix, _master_data_items(entries, "nodeModel", func(payload):
        var item = Gs2SkillTreeNodeModel.from_dict(payload)
        return [
            Gs2SkillTreeNodeModelCache.cache_parent_key(
                namespace_name,
                null
            ),
            Gs2SkillTreeNodeModelCache.cache_key(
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
        Gs2SkillTreeDescribeNamespacesMethodCache.put_cache(
            Gs2SkillTreeDescribeNamespacesResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeDescribeNamespacesRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "createNamespace":
        Gs2SkillTreeCreateNamespaceMethodCache.put_cache(
            Gs2SkillTreeCreateNamespaceResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeCreateNamespaceRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getNamespaceStatus":
        Gs2SkillTreeGetNamespaceStatusMethodCache.put_cache(
            Gs2SkillTreeGetNamespaceStatusResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeGetNamespaceStatusRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getNamespace":
        Gs2SkillTreeGetNamespaceMethodCache.put_cache(
            Gs2SkillTreeGetNamespaceResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeGetNamespaceRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "updateNamespace":
        Gs2SkillTreeUpdateNamespaceMethodCache.put_cache(
            Gs2SkillTreeUpdateNamespaceResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeUpdateNamespaceRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "deleteNamespace":
        Gs2SkillTreeDeleteNamespaceMethodCache.put_cache(
            Gs2SkillTreeDeleteNamespaceResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeDeleteNamespaceRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getServiceVersion":
        Gs2SkillTreeGetServiceVersionMethodCache.put_cache(
            Gs2SkillTreeGetServiceVersionResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeGetServiceVersionRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "dumpUserDataByUserId":
        Gs2SkillTreeDumpUserDataByUserIdMethodCache.put_cache(
            Gs2SkillTreeDumpUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeDumpUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "checkDumpUserDataByUserId":
        Gs2SkillTreeCheckDumpUserDataByUserIdMethodCache.put_cache(
            Gs2SkillTreeCheckDumpUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeCheckDumpUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "cleanUserDataByUserId":
        Gs2SkillTreeCleanUserDataByUserIdMethodCache.put_cache(
            Gs2SkillTreeCleanUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeCleanUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "checkCleanUserDataByUserId":
        Gs2SkillTreeCheckCleanUserDataByUserIdMethodCache.put_cache(
            Gs2SkillTreeCheckCleanUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeCheckCleanUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "prepareImportUserDataByUserId":
        Gs2SkillTreePrepareImportUserDataByUserIdMethodCache.put_cache(
            Gs2SkillTreePrepareImportUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreePrepareImportUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "importUserDataByUserId":
        Gs2SkillTreeImportUserDataByUserIdMethodCache.put_cache(
            Gs2SkillTreeImportUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeImportUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "checkImportUserDataByUserId":
        Gs2SkillTreeCheckImportUserDataByUserIdMethodCache.put_cache(
            Gs2SkillTreeCheckImportUserDataByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeCheckImportUserDataByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "describeNodeModels":
        Gs2SkillTreeDescribeNodeModelsMethodCache.put_cache(
            Gs2SkillTreeDescribeNodeModelsResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeDescribeNodeModelsRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getNodeModel":
        Gs2SkillTreeGetNodeModelMethodCache.put_cache(
            Gs2SkillTreeGetNodeModelResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeGetNodeModelRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "describeNodeModelMasters":
        Gs2SkillTreeDescribeNodeModelMastersMethodCache.put_cache(
            Gs2SkillTreeDescribeNodeModelMastersResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeDescribeNodeModelMastersRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "createNodeModelMaster":
        Gs2SkillTreeCreateNodeModelMasterMethodCache.put_cache(
            Gs2SkillTreeCreateNodeModelMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeCreateNodeModelMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getNodeModelMaster":
        Gs2SkillTreeGetNodeModelMasterMethodCache.put_cache(
            Gs2SkillTreeGetNodeModelMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeGetNodeModelMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "updateNodeModelMaster":
        Gs2SkillTreeUpdateNodeModelMasterMethodCache.put_cache(
            Gs2SkillTreeUpdateNodeModelMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeUpdateNodeModelMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "deleteNodeModelMaster":
        Gs2SkillTreeDeleteNodeModelMasterMethodCache.put_cache(
            Gs2SkillTreeDeleteNodeModelMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeDeleteNodeModelMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "markReleaseByUserId":
        Gs2SkillTreeMarkReleaseByUserIdMethodCache.put_cache(
            Gs2SkillTreeMarkReleaseByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeMarkReleaseByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "release":
        Gs2SkillTreeReleaseMethodCache.put_cache(
            Gs2SkillTreeReleaseResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeReleaseRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "releaseByUserId":
        Gs2SkillTreeReleaseByUserIdMethodCache.put_cache(
            Gs2SkillTreeReleaseByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeReleaseByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "describeStatuses":
        Gs2SkillTreeDescribeStatusesMethodCache.put_cache(
            Gs2SkillTreeDescribeStatusesResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeDescribeStatusesRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "describeStatusesByUserId":
        Gs2SkillTreeDescribeStatusesByUserIdMethodCache.put_cache(
            Gs2SkillTreeDescribeStatusesByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeDescribeStatusesByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getStatus":
        Gs2SkillTreeGetStatusMethodCache.put_cache(
            Gs2SkillTreeGetStatusResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeGetStatusRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getStatusByUserId":
        Gs2SkillTreeGetStatusByUserIdMethodCache.put_cache(
            Gs2SkillTreeGetStatusByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeGetStatusByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "verifyStatus":
        Gs2SkillTreeVerifyStatusMethodCache.put_cache(
            Gs2SkillTreeVerifyStatusResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeVerifyStatusRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "verifyStatusByUserId":
        Gs2SkillTreeVerifyStatusByUserIdMethodCache.put_cache(
            Gs2SkillTreeVerifyStatusByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeVerifyStatusByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "reset":
        Gs2SkillTreeResetMethodCache.put_cache(
            Gs2SkillTreeResetResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeResetRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "resetByUserId":
        Gs2SkillTreeResetByUserIdMethodCache.put_cache(
            Gs2SkillTreeResetByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeResetByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "markResetByUserId":
        Gs2SkillTreeMarkResetByUserIdMethodCache.put_cache(
            Gs2SkillTreeMarkResetByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeMarkResetByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "restoreStatusByUserId":
        Gs2SkillTreeRestoreStatusByUserIdMethodCache.put_cache(
            Gs2SkillTreeRestoreStatusByUserIdResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeRestoreStatusByUserIdRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "exportMaster":
        Gs2SkillTreeExportMasterMethodCache.put_cache(
            Gs2SkillTreeExportMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeExportMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "getCurrentTreeMaster":
        Gs2SkillTreeGetCurrentTreeMasterMethodCache.put_cache(
            Gs2SkillTreeGetCurrentTreeMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeGetCurrentTreeMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "preUpdateCurrentTreeMaster":
        Gs2SkillTreePreUpdateCurrentTreeMasterMethodCache.put_cache(
            Gs2SkillTreePreUpdateCurrentTreeMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreePreUpdateCurrentTreeMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "updateCurrentTreeMaster":
        Gs2SkillTreeUpdateCurrentTreeMasterMethodCache.put_cache(
            Gs2SkillTreeUpdateCurrentTreeMasterResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeUpdateCurrentTreeMasterRequest.from_dict(_parse(request_payload))
        )
        return
    if method == "updateCurrentTreeMasterFromGitHub":
        Gs2SkillTreeUpdateCurrentTreeMasterFromGitHubMethodCache.put_cache(
            Gs2SkillTreeUpdateCurrentTreeMasterFromGitHubResult.from_dict(_parse(result_payload)),
            cache,
            user_id,
            null,
            Gs2SkillTreeUpdateCurrentTreeMasterFromGitHubRequest.from_dict(_parse(request_payload))
        )
        return
    pass