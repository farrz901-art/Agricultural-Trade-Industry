import router from '@ohos.router'
import { deleteSite, getSite } from '../../api/SiteApi'
import { Site, SiteList } from '../../viewmodel/Site'

@Preview
@Component
export struct SitePage{
  @Link @Watch('onPageVisibilityChange') pageVisible: boolean;
  @State siteList:SiteList=[]
  @State loginStatus:boolean=false

  onPageVisibilityChange() {
    if(this.pageVisible==true){
      let token = AppStorage.get("token") as string
      if(token){
        this.getListData()
        this.loginStatus=true
      }
    }
  }


  // 获取列表数据
  aboutToAppear(){
    let token = AppStorage.get("token") as string
    if(token){
      this.getListData()
      this.loginStatus=true
    }

  }
  getListData(){
    getSite().then(res=>{
      this.siteList =JSON.parse(res.result.toString())
    })
  }
  build(){
    Column(){
      if(!this.loginStatus){
        Column() {
          Text("未登录")
            .fontSize(24)
            .fontColor('#0F172A')
            .height(50)
            .lineHeight(50)
            .fontWeight(400)
          Text('请先登录！').fontSize(16).fontColor('#64748B').height(30).lineHeight(30)
          Text('去登录')
            .fontSize(16)
            .fontColor('#FFFFFF')
            .backgroundColor('#059669')
            .height(60)
            .width(260)
            .borderRadius(12)
            .margin({ top: 30 })
            .textAlign(TextAlign.Center)
            .fontWeight(400)
            .onClick(() => {
              router.pushUrl({
                url: 'pages/LoginPage'
              })
            })
        }.justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
        .width('100%').height('100%')
      }
      else{
        Stack(){
          Column(){
            Text("种植场地管理")
              .fontSize(25)
              .padding(10)
              .width("100%")
              .height("7%")
              .textAlign(TextAlign.Center)
              .fontColor(Color.White)
              .backgroundColor("#2ecc71")
            if(this.siteList.length==0){
              Text("没有种植场地信息.")
                .margin({top:10})
                .fontColor("#bdc3c7")
              Text("您可点击下方按钮添加种植场地信息.")
                .fontColor("#bdc3c7")
              Button("添加场地信息")
                .margin({top:10})
                .backgroundColor("#2ecc71")
                .fontColor(Color.White)
                .onClick(e=>{
                  router.pushUrl({url:"pages/site/SiteAddPage",params:{type:"add"}})
                })
            }
            List(){
              ForEach(this.siteList,(item:Site,index)=>{
                ListItem(){
                  Column(){
                    Column(){
                      Text(item.siteName)
                        .fontColor(Color.White)
                        .fontSize(24)
                        .margin({left:10,top:10})
                        .onClick(e=>{
                          if(item.iotDeviceId!=null&&item.iotDeviceId!=""){
                            router.pushUrl({
                              url:"pages/site/SiteDetail",
                              params:item})
                          }else{
                            AlertDialog.show({
                              title: '提示',
                              message: "未绑定检测设备，无法进入监测页面",
                              primaryButton: {
                                value: '确定',
                                action: () => {
                                }
                              }
                            })
                          }
                        })
                      Row(){
                        Text("编辑")
                          .fontColor(Color.White)
                          .fontSize(18)
                          .onClick(e=>{
                            router.pushUrl({
                              url:"pages/site/SiteAddPage",params:{type:"edit",item:item}})
                          })
                        Text("|")
                          .fontColor(Color.White)
                          .fontSize(24)
                          .margin({left:10,right:10})
                        Text("删除")
                          .fontColor("#e84118")
                          .fontSize(18)
                          .margin({right:10})
                          .onClick(e=>{
                            AlertDialog.show({
                              title: '提示',
                              message: '是否删除此种植场地',
                              primaryButton: {
                                value: '确定',
                                action: () => {
                                  deleteSite(item.id).then(res=>{
                                    this.getListData()
                                  })
                                }
                              },
                              secondaryButton:{
                                value:'取消',
                                action:()=>{

                                }
                              }
                            })
                          })
                      }
                      .justifyContent(FlexAlign.End)
                      .width("100%")
                      .margin({top:20})
                    }
                    .width("100%")
                    .height("60%")
                    .alignItems(HorizontalAlign.Start)
                    .borderRadius({ topLeft:10,topRight:10 })
                    .backgroundImage(item.type=="大棚种植"?$r("app.media.ic_background_site_01"):$r("app.media.ic_background_site_02"))
                    Column(){
                      Text(item.iotDeviceId==null||item.iotDeviceId==""?"未绑定监测设备":"已绑定监测设备")
                        .fontColor(item.iotDeviceId==null||item.iotDeviceId==""?Color.Red:Color.Green)
                        .fontSize(16)
                        .margin({left:10,top:5})
                      Text(item.address)
                        .fontSize(18)
                        .margin({left:10,top:5})
                    }
                    .backgroundColor("#FFFFFF")
                    .width("100%")
                    .height("40%")
                    .alignItems(HorizontalAlign.Start)
                    .borderRadius({ bottomLeft:10,bottomRight:10 })
                  }
                  .width("100%")
                  .height("100%")
                }
                .height("20%")
                .width("90%")
                .margin({left:"5%",right:"5%",top:10})
              })
            }

          }
          .backgroundColor("#ecf0f1")
          .width("100%")
          .height("100%")
          Image($r('app.media.ic_public_list_add'))
            .width(48)
            .height(48)
            .position({ x: '95%', y: '95%' })
            .markAnchor({ x: '100%', y: '100%'})
            .margin(10)
            .onClick(e=>{
              router.pushUrl({url:"pages/site/SiteAddPage",params:{type:"add"}})
            })
        }
        .width("100%")
        .height("100%")
      }
    }
    .width("100%")
    .height("100%")

  }
}