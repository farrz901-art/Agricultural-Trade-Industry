import {HttpManager} from '../util/HttpManager'
import { http } from '@kit.NetworkKit';
import { RequestMethod } from '../util/RequestOption';

export function getMyIP() {
  return HttpManager.getInstance()
    .request('http://checkip.amazonaws.com/')
}

// 在AGC中注册项目，找到并填写自己的Apk Key
const apiKey = 'DAEDAJecEgsxQ4inkgbgiaKP99hS+ACjU7yO6gmyihsCMXSNjgu3JZzPgdEA+RTe0Rd1St+Hq2P15W3Qprw007PqIn3qPP7e5u5+ow=='


// 获取经纬度信息和城市信息
export function getLocation(ip: string) {
  // 每一个httpRequest对应一个HTTP请求任务，不可复用
  let httpRequest = http.createHttp();

  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      'Authorization': `Bearer ${apiKey}`,
      'Content-Type': 'application/json',
      'x-forwarded-for': `${ip}`
    },
    extraData: {
      ip: ip
    }
  }
  return httpRequest.request('https://openlocation-drcn.platform.dbankcloud.com/networklocation/v1/ipLocation', options)
}