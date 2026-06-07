import { HttpManager } from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'
import { baseUrl } from './BaseData'
import http from '@ohos.net.http'
import { Needs } from '../viewmodel/Needs'

//获取商品货源/求购需求
export function getGoods(type: string, pn: number) {
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET
  }
  let url = `${baseUrl}/order/${type}/${pn}`
  return HttpManager.getInstance().request(url, options)
}

//通过关键字分页查询
export function getGoodsByParam(keyword: string, pn: number) {
  let url = `${baseUrl}/order/searchAllByKeys/${encodeURI(keyword)}/${pn}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET
  }
  return HttpManager.getInstance().request(url, options)
}

//查询我的求购/商品信息 type为needs则为求购信息，type为goods则为商品信息。
export function getMyGoods(type: string, pn: number) {
  let url = `${baseUrl}/order/search/${type}/${pn}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//发布求购需求
export function addNeeds(item: Needs) {
  let url = `${baseUrl}/order`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      content: item.content,
      picture: item.picture,
      price: item.price,
      title: item.title,
      type: item.type
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//修改求购需求
export function editNeeds(info: Needs) {
  let url = `${baseUrl}/order/${info.orderId}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.PUT,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      content: info.content,
      order_id: info.orderId,
      picture: info.picture,
      price: info.price,
      title: info.title
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//删除求购需求
export function deleteNeeds(orderId: number) {
  let url = `${baseUrl}/order/${orderId}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.DELETE,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}