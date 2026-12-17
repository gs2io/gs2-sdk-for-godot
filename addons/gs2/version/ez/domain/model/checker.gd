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
class_name Gs2VersionEzCheckerDomain
extends RefCounted


var _domain: Gs2VersionCheckerDomain
var _connection: Gs2Connection
var project_token: Variant:
    get:
        return _domain.project_token
var warnings: Variant:
    get:
        return null if _domain.warnings == null else _domain.warnings.map(func(v): return Gs2VersionEzStatus.from_model(v))
var errors: Variant:
    get:
        return null if _domain.errors == null else _domain.errors.map(func(v): return Gs2VersionEzStatus.from_model(v))
var maintenances: Variant:
    get:
        return null if _domain.maintenances == null else _domain.maintenances.map(func(v): return Gs2VersionEzMaintenance.from_model(v))
var body: Variant:
    get:
        return _domain.body
var signature: Variant:
    get:
        return _domain.signature
var namespace_name: Variant:
    get:
        return null if _domain == null else _domain.namespace_name
var user_id: Variant:
    get:
        return null if _domain == null else _domain.user_id


func _init(
    domain: Gs2VersionCheckerDomain,
    connection: Gs2Connection
):
    _domain = domain
    _connection = connection