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
## すべての API でバージョンチェックを強制するプロジェクトで、クライアントのバージョンが古い（状態 426）。
## エラーの詳細の理由が required ならバージョンチェックのやり直し（期限切れなどで有効な証明が無い）、
## outdated ならアプリの更新が必要。再試行しても通らない。
class_name Gs2UpgradeRequiredException
extends Gs2Exception


func _init(source: Gs2Exception = null):
    if source != null:
        copy_from(source)
