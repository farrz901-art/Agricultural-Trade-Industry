import { HttpManager } from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'
import { baseUrl } from './BaseData'
import http from '@ohos.net.http'
import { Reserves } from '../viewmodel/Reserves'
import { Expert } from '../viewmodel/Expert'
import { Question } from '../viewmodel/Question'

//获取问答信息
export function getQuestionList(pn: number) {
  let url = `${baseUrl}/question/findAllQues/${pn}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//获取专家信息列表
export function getExpertList(pn: number) {
  let url = `${baseUrl}/question/findExpert/${pn}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//创建线下预约
export function addReserve(info: Reserves) {
  let url = `${baseUrl}/reserve/add`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      address: info.address,
      area: info.area,
      expertName: info.expertName,
      phone: info.phone,
      plantCondition: info.plantCondition,
      plantDetail: info.plantDetail,
      plantName: info.plantName,
      soilCondition: info.soilCondition,
      status: 0
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//创建问题
export function addQuestion(info: Question) {
  let url = `${baseUrl}/question/add`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      expertName: info.expertName,
      phone: info.phone,
      plantName: info.plantName,
      question: info.question,
      status: 0,
      title: info.title
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//获取我的预约信息
export function getMyReserve() {
  let url = `${baseUrl}/reserve/selectByKind/questioner`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//获取专家预约信息
export function findExpertReserveAll() {
  let url = `${baseUrl}/reserve/selectByKind/expert`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//删除预约信息
export function deleteExpertReserve(id: string) {
  let url = `${baseUrl}/reserve/delete/${id}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.DELETE,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//更新预约信息
export function updateReserve(item: Reserves) {
  let url = `${baseUrl}/reserve/update`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.PUT,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      id: item.id,
      expertName: item.expertName,
      questioner: item.questioner,
      area: item.area,
      address: item.address,
      plantName: item.plantName,
      soilCondition: item.soilCondition,
      plantCondition: item.plantCondition,
      plantDetail: item.plantDetail,
      phone: item.phone,
      message: item.message,
      answer: item.answer,
      status: item.status
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//获取专家信息
export function searchExpert() {
  let url = `${baseUrl}/user/searchexpert`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//更新专家信息
export function updateExpert(expert: Expert) {
  let url = `${baseUrl}/user/addUpdexpert`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      belong: expert.belong,
      phone: expert.phone,
      position: expert.position,
      profession: expert.profession,
      realName: expert.realName,
      userName: expert.userName
    }
  }
  return HttpManager.getInstance().request(url, options)
}