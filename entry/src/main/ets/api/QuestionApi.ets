import { HttpManager } from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'
import { baseUrl } from './BaseData'
import http from '@ohos.net.http'
import { Question } from '../viewmodel/Question'

//获取我的问答信息
export function getMyQuestion() {
  let url = `${baseUrl}/question/selectByKind/questioner`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//获取专家问答信息
export function getExpertQuestion() {
  let url = `${baseUrl}/question/selectByKind/expert`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//删除问答信息
export function deleteQuestion(id: string) {
  let url = `${baseUrl}/question/delete/${id}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.DELETE,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//更新问答信息
export function updateQuestion(item: Question) {
  let url = `${baseUrl}/question/update`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.PUT,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      answer: item.answer,
      expertName: item.expertName,
      phone: item.phone,
      plantName: item.plantName,
      id: item.id,
      question: item.question,
      questioner: item.questioner,
      status: 1,
      title: item.title
    }
  }
  return HttpManager.getInstance().request(url, options)
}