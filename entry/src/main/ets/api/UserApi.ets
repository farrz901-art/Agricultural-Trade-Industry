import { HttpManager } from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'
import { PersonInfo } from '../viewmodel/PersonInfo'
import { baseUrl } from './BaseData'
import http from '@ohos.net.http'


//修改个人信息
export function editUserInfo(info: PersonInfo) {
  let url = `${baseUrl}/user/loginUpdateByUsername`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      address: info.address,
      avatar: info.avatar,
      identityNum: info.identityNum,
      nickName: info.nickName,
      phone: info.phone,
      realName: info.realName
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//修改密码
export function updatePassword(newPassword:string, oldPassword:string) {
  let url=`${baseUrl}/user/loginUpdatePassword`
  let options:http.HttpRequestOptions={
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      newPassword: newPassword,
      oldPassword: oldPassword
    }
  }
  return HttpManager.getInstance().request(url,options)
}