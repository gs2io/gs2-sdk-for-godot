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
## GS2-Version のメンテナンスで止められたリクエスト（状態 426、詳細が version.maintenance.<名前>.error.maintenance）。
## Gs2UpgradeRequiredException を継承するので、それを扱うコードはそのまま動く。タイトルに戻ってバージョンチェックを
## やり直すと、結果に実施中のメンテナンス（表示する文言など）が返る。再試行しても通らない。
class_name Gs2MaintenanceException
extends Gs2UpgradeRequiredException


func _init(source: Gs2Exception = null):
    super(source)


## 426 のエラーが GS2-Version のメンテナンスか。
static func is_maintenance(errors: Array[Gs2RequestError]) -> bool:
    for error in errors:
        if error != null and error.message is String and error.message.begins_with("version.maintenance."):
            return true
    return false
