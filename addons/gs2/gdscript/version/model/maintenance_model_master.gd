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
class_name Gs2VersionMaintenanceModelMaster
extends RefCounted


var maintenance_model_id = null
var name = null
var description = null
var metadata = null
var schedule_event_id = null
var deny_security_policy_id = null
var allow_user_ids = null
var created_at = null
var updated_at = null
var revision = null


func with_maintenance_model_id(v) -> Gs2VersionMaintenanceModelMaster:
    maintenance_model_id = v
    return self


func with_name(v) -> Gs2VersionMaintenanceModelMaster:
    name = v
    return self


func with_description(v) -> Gs2VersionMaintenanceModelMaster:
    description = v
    return self


func with_metadata(v) -> Gs2VersionMaintenanceModelMaster:
    metadata = v
    return self


func with_schedule_event_id(v) -> Gs2VersionMaintenanceModelMaster:
    schedule_event_id = v
    return self


func with_deny_security_policy_id(v) -> Gs2VersionMaintenanceModelMaster:
    deny_security_policy_id = v
    return self


func with_allow_user_ids(v) -> Gs2VersionMaintenanceModelMaster:
    allow_user_ids = v
    return self


func with_created_at(v) -> Gs2VersionMaintenanceModelMaster:
    created_at = v
    return self


func with_updated_at(v) -> Gs2VersionMaintenanceModelMaster:
    updated_at = v
    return self


func with_revision(v) -> Gs2VersionMaintenanceModelMaster:
    revision = v
    return self


static func get_region_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):version:(?<namespaceName>.+):model:maintenance:(?<maintenanceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("region")


static func get_owner_id_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):version:(?<namespaceName>.+):model:maintenance:(?<maintenanceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("ownerId")


static func get_namespace_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):version:(?<namespaceName>.+):model:maintenance:(?<maintenanceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("namespaceName")


static func get_maintenance_name_from_grn(grn):
    if grn == null:
        return null
    var regex = RegEx.new()
    regex.compile("grn:gs2:(?<region>.+):(?<ownerId>.+):version:(?<namespaceName>.+):model:maintenance:(?<maintenanceName>.+)")
    var matched = regex.search(grn)
    if matched == null:
        return null
    return matched.get_string("maintenanceName")


static func from_dict(data) -> Gs2VersionMaintenanceModelMaster:
    if data == null:
        return null
    var ret = Gs2VersionMaintenanceModelMaster.new()
    ret.maintenance_model_id = null if data.get("maintenanceModelId") == null else str(data.get("maintenanceModelId"))
    ret.name = null if data.get("name") == null else str(data.get("name"))
    ret.description = null if data.get("description") == null else str(data.get("description"))
    ret.metadata = null if data.get("metadata") == null else str(data.get("metadata"))
    ret.schedule_event_id = null if data.get("scheduleEventId") == null else str(data.get("scheduleEventId"))
    ret.deny_security_policy_id = null if data.get("denySecurityPolicyId") == null else str(data.get("denySecurityPolicyId"))
    ret.allow_user_ids = null if data.get("allowUserIds") == null else data.get("allowUserIds").map(func(v): return str(v))
    ret.created_at = null if data.get("createdAt") == null else int(data.get("createdAt"))
    ret.updated_at = null if data.get("updatedAt") == null else int(data.get("updatedAt"))
    ret.revision = null if data.get("revision") == null else int(data.get("revision"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["maintenanceModelId"] = maintenance_model_id
    ret["name"] = name
    ret["description"] = description
    ret["metadata"] = metadata
    ret["scheduleEventId"] = schedule_event_id
    ret["denySecurityPolicyId"] = deny_security_policy_id
    ret["allowUserIds"] = allow_user_ids
    ret["createdAt"] = created_at
    ret["updatedAt"] = updated_at
    ret["revision"] = revision
    return ret