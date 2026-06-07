import http from '@ohos.net.http'
import { HttpManager } from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'
import { Address } from '../viewmodel/Address'
import { baseUrl } from './BaseData'

//获取收货地址信息
export function getAddressList() {
  let url = `${baseUrl}/address/selectByOwnName`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//删除收货地址信息
export function deleteAddress(id: string) {
  let url = `${baseUrl}/address/delete/${id}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.DELETE,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//修改收货地址信息
export function editAddress(item: Address) {
  let url = `${baseUrl}/address/defaultAddressInfoUpdate`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      addressDetail: item.addressDetail,
      consignee: item.consignee,
      isDefault: item.isDefault,
      phone: item.phone,
      id: item.id
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//新建收货地址信息
export function addAddress(item: Address) {
  let url = `${baseUrl}/address/add`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      addressDetail: item.addressDetail,
      consignee: item.consignee,
      isDefault: item.isDefault,
      phone: item.phone
    }
  }
  return HttpManager.getInstance().request(url, options)
}