import { HttpManager } from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'
import { baseUrl } from './BaseData'
import http from '@ohos.net.http'
import { Knowledges } from '../viewmodel/Knowledges'

//分页获取知识列表信息
export function getKnowledge(pn: number) {
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET
  }
  let url = `${baseUrl}/knowledge/${pn}`
  return HttpManager.getInstance().request(url, options)
}

//专家获取知识列表信息
export function selectExpertKnowledge() {
  let url = `${baseUrl}/knowledge/selectByUsername/`
  let options: http.HttpRequestOptions = {
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    method: RequestMethod.GET
  }
  return HttpManager.getInstance().request(url, options)
}

//删除知识
export function deleteKnowledge(id: string) {
  let url = `${baseUrl}/knowledge/${id}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.DELETE,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      knowledgeId: id
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//修改知识
export function updateKnowledge(info: Knowledges) {
  let url = `${baseUrl}/knowledge/${info.knowledgeId}`
  let optinos: http.HttpRequestOptions = {
    method: RequestMethod.PUT,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      content: info.content,
      knowledgeId: info.knowledgeId,
      title: info.title,
      picPath: info.picPath
    }
  }
  return HttpManager.getInstance().request(url, optinos)
}
//新增知识
export function insertKnowledge(info: Knowledges) {
  let url = `${baseUrl}/knowledge`
  let optinos: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      content: info.content,
      knowledgeId: info.knowledgeId,
      title: info.title,
      picPath: info.picPath
    }
  }
  return HttpManager.getInstance().request(url, optinos)
}