// 添加商品到购物车
import { baseUrl } from './BaseData'
import { http } from '@kit.NetworkKit'
import { RequestMethod } from '../util/RequestOption'
import { HttpManager } from '../util/HttpManager'
import { Cars } from '../viewmodel/Cars'

export function addToCar(goodId: string) {
  let url = `${baseUrl}/cart/add/${goodId}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {}
  }
  return HttpManager.getInstance().request(url, options)
}
export function updateCarGoodsInfo(shoppingId: number, count: number) {
  let url = `${baseUrl}/cart/update/${shoppingId}/${count}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.PUT,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {}
  }
  return HttpManager.getInstance().request(url, options)
}

// 删除购物车商品
export function deleteCarGoods(shoppingId: number) {
  let url = `${baseUrl}/cart/delete/${shoppingId}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.DELETE,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {}
  }
  return HttpManager.getInstance().request(url, options)
}
//获取所有收货地址
export function getAllAddress() {
  let url = `${baseUrl}/address/selectByOwnName`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//获取默认收货地址
export function getDefaultAddress() {
  let url = `${baseUrl}/address/selectDefaultByOwnName`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//购买商品
export function buyGoods(userId: number, total: number, items: Cars[]) {
  let url = `${baseUrl}/cart/commitOrder/${userId}/${total}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: items
  }
  return HttpManager.getInstance().request(url, options)
}

//获取用户购物车信息
export function getCarInfoList() {
  let url = `${baseUrl}/cart/show`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      'Content-Type': 'application/json',
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}
//购买商品
export function getMyBuys() {
  let url = `${baseUrl}/order/selectBuys`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}
//卖出商品
export function getMySells() {
  let url = `${baseUrl}/order/selectSells`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}