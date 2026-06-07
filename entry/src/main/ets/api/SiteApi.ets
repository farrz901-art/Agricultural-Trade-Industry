
import {HttpManager} from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'
import { baseUrl } from './BaseData'
import http from '@ohos.net.http'
import { Site } from '../viewmodel/Site'

//获取场地列表信息
export function getSite(){
  let token =AppStorage.get("token") as string
  let options: http.HttpRequestOptions = {
    method:RequestMethod.GET,
    header: {
      'Authorization': token
    }
  }
  let url = `${baseUrl}/site/list`
  return HttpManager.getInstance().request(url, options)
}

//添加场地列表信息
export function insertSite(site:Site){
  let token =AppStorage.get("token") as string
  let options: http.HttpRequestOptions = {
    method:RequestMethod.POST,
    extraData:site,
    header: {
      'Authorization': token,
      'Content-Type': 'application/json'
    }
  }
  let url = `${baseUrl}/site/insert`
  return HttpManager.getInstance().request(url, options)
}

//更新场地列表信息
export function updateSite(site:Site){
  let token =AppStorage.get("token") as string
  let options: http.HttpRequestOptions = {
    method:RequestMethod.PUT,
    extraData:site,
    header: {
      'Authorization': token,
      'Content-Type': 'application/json'
    }
  }
  let url = `${baseUrl}/site/update`
  return HttpManager.getInstance().request(url, options)
}
//删除场地列表信息
export function deleteSite(id:number){
  let token =AppStorage.get("token") as string
  let options: http.HttpRequestOptions = {
    method:RequestMethod.DELETE,
    header: {
      Authorization: token
    }
  }
  let url = `${baseUrl}/site/delete/`+id
  return HttpManager.getInstance().request(url, options)
}