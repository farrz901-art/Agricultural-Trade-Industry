import promptAction from '@ohos.promptAction'
import router from '@ohos.router'
import { insertSite, updateSite } from '../../api/SiteApi'
import { Site } from '../../viewmodel/Site'
import http from '@ohos.net.http'
import { Datas } from '../../viewmodel/Datas'
import { TypeItem } from '../../viewmodel/TypeItem'

@Entry
@Component
struct SiteAddPage{
  siteId:number=0
  @State isAdd:boolean=true
  @State siteName:string=""
  @State type:string="露天种植"
  @State crops:string="小麦"
  @State address:string=""
  @State iotDeviceId:string=""


  aboutToAppear(){
    let param =router.getParams() as TypeItem<Site>
    let type = param!.type
    if(type=="edit"){
      let item:Site = param.item
      this.isAdd=false
      this.siteId=item.id as number
      this.siteName=item.siteName as string
      this.type=item.type as string
      this.crops=item.crops as string
      this.address=item.address as string
      this.iotDeviceId=item.iotDeviceId as string
    }
  }
  onSubmitSite(){
    if(this.siteName==""||this.address==""){
      AlertDialog.show({
        title: '提示',
        message: "请正确填写场地信息",
        primaryButton: {
          value: '确定',
          action: () => {
          }
        }
      })
    }else if(this.isAdd){
      // 添加场地信息
      let site:Site={
        siteName:this.siteName,
        type:this.type,
        crops:this.crops,
        address:this.address,
        iotDeviceId:this.iotDeviceId
      }
      insertSite(site).then((res:http.HttpResponse)=>{
        let result =JSON.parse(res.result.toString()) as Datas<string>
        if(result.code==20000){
          promptAction.showToast({
            message: "添加成功",
            duration: 3000,
          });
          setTimeout(()=>{
            router.back()
          },1000)
        }else{
          promptAction.showToast({
            message: result.message,
            duration: 3000,
          });
        }

      })
    }else{
      // 修改场地信息
      let site:Site={
        id:this.siteId,
        siteName:this.siteName,
        type:this.type,
        crops:this.crops,
        address:this.address,
        iotDeviceId:this.iotDeviceId
      }
      updateSite(site).then(res=>{
        let result =JSON.parse(res.result.toString()) as Datas<string>
        if(result.code==20000){
          promptAction.showToast({
            message: "修改成功",
            duration: 3000,
          });
          setTimeout(()=>{
            router.back()

          },1000)
        }else{
          promptAction.showToast({
            message: result.message,
            duration: 3000,
          });
        }

      })
    }
  }
  build(){
    Column() {
      Text(this.isAdd?"种植场地新增":"种植场地修改")
        .width("100%")
        .height("7%")
        .backgroundColor("#2DCC70")
        .fontSize(22)
        .fontColor("#FFFFFF")
        .textAlign(TextAlign.Center)
      Row(){
        Text("场地名:")
          .fontSize(20)
          .margin({left:10})
          .width("30%")
        TextInput({text:this.siteName,placeholder:"请输入种植场地名"})
          .width("60%")
          .onChange(value=>this.siteName=value)
      }
      .width("100%")
      .height("10%")
      Row(){
        Text("场地类型:")
          .fontSize(20)
          .margin({left:10})
          .width("30%")
        Select([
          { value: '露天种植' },
          { value: '大棚种植' }]
        )
          .selected(0)
          .value(this.type)
          .onSelect((index: number,value:string) => {
            this.type=value
          })
      }
      .width("100%")
      .height("10%")
      Row(){
        Text("种植作物:")
          .fontSize(20)
          .margin({left:10})
          .width("30%")
        Select([
          { value: '小麦' },
          { value: '水稻' },
          { value: '玉米' },
          { value: '大蒜' },
          { value: '苹果' },
          { value: '香蕉' },
          { value: '大葱' }]
        )
          .selected(0)
          .value(this.crops)
          .onSelect((index: number,value:string) => {
            this.crops=value
          })
      }
      .width("100%")
      .height("10%")
      Row(){
        Text("种植地点:")
          .fontSize(20)
          .margin({left:10})
          .width("30%")
        TextArea({text:this.address})
          .placeholderFont({ size: 16, weight: 400 })
          .width("60%")
          .height(80)
          .margin({top:40})
          .fontSize(16)
          .fontColor('#182431')
          .backgroundColor('#F4F6F5')
          .onChange(value=>this.address=value)
      }
      .width("100%")
      .height("20%")
      Row(){
        Text("设备ID：")
          .fontSize(20)
          .margin({left:10})
          .width("30%")
        TextInput({text:this.iotDeviceId,placeholder:"请输入八位的设备ID"})
          .width("60%")
          .onChange(value=>this.iotDeviceId=value)
      }
      .width("100%")
      .height("10%")

      Button(this.isAdd?"添加":"修改")
        .backgroundColor("#2DCC70")
        .width("120")
        .height("40")
        .margin({top:10})
        .fontSize(22)
        .onClick(e=>{
          this.onSubmitSite()
        })


    }
    .width("100%")
    .height("100%")
  }
}
