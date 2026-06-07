//获取用户列表信息
import { HttpManager } from '../util/HttpManager'
import { baseUrl } from './BaseData'
import { http } from '@kit.NetworkKit'
import { RequestMethod } from '../util/RequestOption'
import { PersonInfo } from '../viewmodel/PersonInfo'

export function findAllUser() {
  let url = `${baseUrl}/user/search/1`
  let option: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance()
    .request(url, option)
}

//修改用户信息信息
export function updateUserInfo(user: PersonInfo) {
  let url = `${baseUrl}/user/${user.userName}`
  let option: http.HttpRequestOptions = {
    method: RequestMethod.PUT,
    header: {
      Authorization: AppStorage.get<string>('token'),
      'Content-Type': 'application/json'
    },
    extraData: {
      address: user.address,
      identityNum: user.identityNum,
      nickName: user.nickName,
      phone: user.phone,
      role: user.role,
      user_name: user.userName
    }
  }
  return HttpManager.getInstance()
    .request(url, option)
}

//删除用户信息
export function deleteUserInfo(userName: string) {
  let url = `${baseUrl}/user/${userName}`
  let option: http.HttpRequestOptions = {
    method: RequestMethod.DELETE,
    header: {
      Authorization: AppStorage.get<string>('token'),
    }
  }
  return HttpManager.getInstance()
    .request(url, option)
}
