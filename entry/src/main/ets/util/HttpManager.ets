import http from '@ohos.net.http';

/**
 * 创建HTttpRequest
 */
export class HttpManager {
  static getInstance():http.HttpRequest {
    let httpRequest = http.createHttp()
    return httpRequest
  }
}