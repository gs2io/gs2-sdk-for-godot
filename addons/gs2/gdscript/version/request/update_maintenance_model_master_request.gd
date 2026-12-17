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
class_name Gs2VersionUpdateMaintenanceModelMasterRequest
extends Gs2Request


var namespace_name = null
var maintenance_name = null
var description = null
var metadata = null
var schedule_event_id = null
var deny_security_policy_id = null
var allow_user_ids = null


func with_namespace_name(v) -> Gs2VersionUpdateMaintenanceModelMasterRequest:
    namespace_name = v
    return self


func with_maintenance_name(v) -> Gs2VersionUpdateMaintenanceModelMasterRequest:
    maintenance_name = v
    return self


func with_description(v) -> Gs2VersionUpdateMaintenanceModelMasterRequest:
    description = v
    return self


func with_metadata(v) -> Gs2VersionUpdateMaintenanceModelMasterRequest:
    metadata = v
    return self


func with_schedule_event_id(v) -> Gs2VersionUpdateMaintenanceModelMasterRequest:
    schedule_event_id = v
    return self


func with_deny_security_policy_id(v) -> Gs2VersionUpdateMaintenanceModelMasterRequest:
    deny_security_policy_id = v
    return self


func with_allow_user_ids(v) -> Gs2VersionUpdateMaintenanceModelMasterRequest:
    allow_user_ids = v
    return self


static func from_dict(data) -> Gs2VersionUpdateMaintenanceModelMasterRequest:
    if data == null:
        return null
    var ret = Gs2VersionUpdateMaintenanceModelMasterRequest.new()
    ret.namespace_name = null if data.get("namespaceName") == null else str(data.get("namespaceName"))
    ret.maintenance_name = null if data.get("maintenanceName") == null else str(data.get("maintenanceName"))
    ret.description = null if data.get("description") == null else str(data.get("description"))
    ret.metadata = null if data.get("metadata") == null else str(data.get("metadata"))
    ret.schedule_event_id = null if data.get("scheduleEventId") == null else str(data.get("scheduleEventId"))
    ret.deny_security_policy_id = null if data.get("denySecurityPolicyId") == null else str(data.get("denySecurityPolicyId"))
    ret.allow_user_ids = null if data.get("allowUserIds") == null else data.get("allowUserIds").map(func(v): return str(v))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["namespaceName"] = namespace_name
    ret["maintenanceName"] = maintenance_name
    ret["description"] = description
    ret["metadata"] = metadata
    ret["scheduleEventId"] = schedule_event_id
    ret["denySecurityPolicyId"] = deny_security_policy_id
    ret["allowUserIds"] = allow_user_ids
    return ret