import http from '@ohos.net.http'
import { HttpManager } from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'
import { IOTMessage } from '../viewmodel/IOTMessage'
import { baseUrl, MonitoringInterfacePath } from './BaseData'
// 获取IOT配置信息
export function getIOTMessage(code:string){
  let token =AppStorage.get("token") as string
  let options: http.HttpRequestOptions = {
    method:RequestMethod.GET,
    header:{
      'Authorization': token,
      'Content-Type': 'application/json'
    }
  }
  let url = `${baseUrl}/iot/message/${code}`
  return HttpManager.getInstance().request(url,options);

}
// 获取IOT平台token认证信息
export function getIotToken(code:string){
  let token =AppStorage.get("token") as string
  let options: http.HttpRequestOptions = {
    method:RequestMethod.GET,
    header:{
      'Authorization': token,
      'Content-Type': 'application/json'
    }
  }
  let url = `${baseUrl}/iotMessage/getiottoken/${code}`
  return HttpManager.getInstance().request(url,options);
}
// 获取设备的最后指定条数条数据
export function getList(message:IOTMessage,size:number){
  let token =AppStorage.get("token") as string
  let options: http.HttpRequestOptions = {
    method:RequestMethod.GET
  }
  let url = `${MonitoringInterfacePath}/getList?productId=${message.productId}&deviceId=${message.deviceId}&limit=${size}`
  return HttpManager.getInstance().request(url,options);
}
// 获取设备的最后一条数据
export function getOne(message:IOTMessage){
  let url = `${MonitoringInterfacePath}/getOne?productId=${message.productId}&deviceId=${message.deviceId}`
  let options: http.HttpRequestOptions = {
    method:RequestMethod.GET
  }
  return HttpManager.getInstance().request(url,options);
}
// 发送指令
export function sendControl(message:IOTMessage,paras:object){
  let url = `https://${message.IOTDAEndpoint}/v5/iot/${message.productId}/devices/${message.deviceId}/commands`
  let options: http.HttpRequestOptions ={
    method:RequestMethod.POST,
    header:{
      "X-Auth-Token":message.token,
      "Content-Type":"application/json"
    },
    extraData:{
      "service_id" : "sencerdata",
      "command_name" : `${message.commandName}`,
      "paras" : paras
    }
  }
  return HttpManager.getInstance().request(url,options);
}