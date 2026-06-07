//登录
import { http } from '@kit.NetworkKit'
import { HttpManager } from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'
import { baseUrl } from './BaseData'

export function login(username: string, password: string) {
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header:{
      'Content-Type': 'application/json'
    },
    extraData: {
      username,
      password
    }
  }
  return HttpManager.getInstance().request(`${baseUrl}/user/login`, options)
}

//根据凭证获取用户信息
export function getInfo() {
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      // Authorization:globalThis.token
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(`${baseUrl}/user/loginSelectByUsername`, options)
}

//注册
export function register(nickName: string, password: string, userName: string) {
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header:{
      'Content-Type': 'application/json'
    },
    extraData: {
      avatar: "rongxiaotong.gif",
      nickName,
      password,
      userName
    }
  }
  return HttpManager.getInstance().request(`${baseUrl}/user/add`, options)
}