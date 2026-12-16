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
class_name Gs2DistributorEzDomain
extends RefCounted

signal auto_run_stamp_sheet_notification(
    notification: Gs2DistributorAutoRunStampSheetNotification
)

signal auto_run_transaction_notification(
    notification: Gs2DistributorAutoRunTransactionNotification
)


var _domain: Gs2Distributor
var _connection: Gs2Connection

func _init(
    ez: Gs2EzDomainCore
):
    _domain = ez.gs2.distributor
    _connection = ez.connection
    _domain.auto_run_stamp_sheet_notification.connect(
        func(notification): auto_run_stamp_sheet_notification.emit(notification)
    )
    _domain.auto_run_transaction_notification.connect(
        func(notification): auto_run_transaction_notification.emit(notification)
    )


func namespace_(
    namespace_name
) -> Gs2DistributorEzNamespaceDomain:
    return Gs2DistributorEzNamespaceDomain.new(
        _domain.namespace_(
            namespace_name
        ),
        _connection
    )


func load_user_data(game_session) -> Gs2AsyncResult:
    return await _domain.load_user_data(game_session.access_token)


# targets: Array[Gs2DistributorEzMasterDataTarget]
func load_master_data(targets: Array) -> Gs2AsyncResult:
    return await _domain.load_master_data(targets.map(func(v): return v.to_model()))