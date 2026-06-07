import http from '@ohos.net.http'
import { HttpManager } from '../util/HttpManager'
import { RequestMethod } from '../util/RequestOption'
import { Finances } from '../viewmodel/Finances'
import { Loans } from '../viewmodel/Loans'
import { baseUrl } from './BaseData'

//获取融资意向
export function getIntentions() {
  let url = `${baseUrl}/finance/selectIntentionByName`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//获取推荐融资人
export function getAllRecommendUsers() {
  let url = `${baseUrl}/finance/selectRecommendByName`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//添加融资信息
export function addIntention(intention: Finances) {
  let url = `${baseUrl}/finance/insertIntentionByName`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      address: intention.address,
      amount: intention.amount,
      application: intention.application,
      area: intention.area,
      item: intention.item,
      phone: intention.phone,
      realName: intention.realName,
      repaymentPeriod: intention.repaymentPeriod
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//修改融资信息
export function updateIntention(intention: Finances) {
  let url = `${baseUrl}/finance/updateIntentionByName`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.PUT,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      address: intention.address,
      amount: intention.amount,
      application: intention.application,
      area: intention.area,
      item: intention.item,
      phone: intention.phone,
      realName: intention.realName,
      repaymentPeriod: intention.repaymentPeriod
    }
  }
  return HttpManager.getInstance().request(url, options)
}

//删除融资信息
export function deleteIntention() {
  let url = `${baseUrl}/finance/deleteIntentionByName`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.DELETE,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}
// 获取银行信息
export function getShowBank() {
  let url = `${baseUrl}/finance/selectbank`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

// 添加贷款信息
export function financeAdd(item: Loans) {
  let url = `${baseUrl}/finance/add`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      bankId: item.bankId,
      fileInfo: item.fileInfo,
      idNum: item.idNum,
      money: item.money,
      phone: item.phone,
      rate: item.rate,
      realName: item.realName,
      repayment: item.repayment
    }
  }
  return HttpManager.getInstance().request(url, options)
}

// 添加组合贷款信息
export function addFinanceMulti(info: Loans) {
  let url = `${baseUrl}/finance/addFinanceMulti`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.POST,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      bankId: info.bankId,
      combinationIdnum1: info.combinationIdnum1,
      combinationIdnum2: info.combinationIdnum2,
      combinationName1: info.combinationName1,
      combinationName2: info.combinationName2,
      combinationPhone1: info.combinationPhone1,
      combinationPhone2: info.combinationPhone2,
      fileInfo: info.fileInfo,
      idNum: info.idNum,
      money: info.money,
      phone: info.phone,
      rate: info.rate,
      realName: info.realName,
      repayment: info.repayment
    }
  }
  return HttpManager.getInstance().request(url, options)
}
// 获取个人融资贷款信息
export function getMyFinance() {
  let url = `${baseUrl}/finance/selectByName/`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.GET,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}

// 修改个人融资贷款信息
export function updateFinanceInfo(item: Loans) {
  let url = `${baseUrl}/finance/update/`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.PUT,
    header: {
      Authorization: AppStorage.get<string>('token')
    },
    extraData: {
      combinationIdnum1: item.combinationIdnum1,
      combinationIdnum2: item.combinationIdnum2,
      combinationName1: item.combinationName1,
      combinationName2: item.combinationName2,
      combinationPhone1: item.combinationPhone1,
      combinationPhone2: item.combinationPhone2,
      financeId: item.financeId,
      idNum: item.idNum,
      money: item.money,
      phone: item.phone,
      rate: item.rate,
      realName: item.realName,
      repayment: item.repayment
    }
  }
  return HttpManager.getInstance().request(url, options)
}

// 删除个人融资贷款信息
export function deleteMyFinance(financeId: string) {
  let url = `${baseUrl}/finance/delete/${financeId}`
  let options: http.HttpRequestOptions = {
    method: RequestMethod.DELETE,
    header: {
      Authorization: AppStorage.get<string>('token')
    }
  }
  return HttpManager.getInstance().request(url, options)
}
