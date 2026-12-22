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
class_name Gs2SeasonRatingCreateNamespaceRequest
extends Gs2Request


var name = null
var description = null
var transaction_setting = null
var transaction_setting_v2 = null
var change_rating_notification = null
var log_setting = null


func with_name(v) -> Gs2SeasonRatingCreateNamespaceRequest:
    name = v
    return self


func with_description(v) -> Gs2SeasonRatingCreateNamespaceRequest:
    description = v
    return self


func with_transaction_setting(v) -> Gs2SeasonRatingCreateNamespaceRequest:
    transaction_setting = v
    return self


func with_transaction_setting_v2(v) -> Gs2SeasonRatingCreateNamespaceRequest:
    transaction_setting_v2 = v
    return self


func with_change_rating_notification(v) -> Gs2SeasonRatingCreateNamespaceRequest:
    change_rating_notification = v
    return self


func with_log_setting(v) -> Gs2SeasonRatingCreateNamespaceRequest:
    log_setting = v
    return self


static func from_dict(data) -> Gs2SeasonRatingCreateNamespaceRequest:
    if data == null:
        return null
    var ret = Gs2SeasonRatingCreateNamespaceRequest.new()
    ret.name = null if data.get("name") == null else str(data.get("name"))
    ret.description = null if data.get("description") == null else str(data.get("description"))
    ret.transaction_setting = null if data.get("transactionSetting") == null else Gs2SeasonRatingTransactionSetting.from_dict(data.get("transactionSetting"))
    ret.transaction_setting_v2 = null if data.get("transactionSettingV2") == null else Gs2SeasonRatingTransactionSettingV2.from_dict(data.get("transactionSettingV2"))
    ret.change_rating_notification = null if data.get("changeRatingNotification") == null else Gs2SeasonRatingNotificationSetting.from_dict(data.get("changeRatingNotification"))
    ret.log_setting = null if data.get("logSetting") == null else Gs2SeasonRatingLogSetting.from_dict(data.get("logSetting"))
    return ret


func to_dict() -> Dictionary:
    var ret = {}
    ret["name"] = name
    ret["description"] = description
    ret["transactionSetting"] = null if transaction_setting == null else transaction_setting.to_dict()
    ret["transactionSettingV2"] = null if transaction_setting_v2 == null else transaction_setting_v2.to_dict()
    ret["changeRatingNotification"] = null if change_rating_notification == null else change_rating_notification.to_dict()
    ret["logSetting"] = null if log_setting == null else log_setting.to_dict()
    return ret