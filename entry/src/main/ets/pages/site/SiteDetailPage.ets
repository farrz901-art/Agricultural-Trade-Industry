import { McLineChart, Options } from '@mcui/mccharts'
import router from '@ohos.router'
import { getIOTMessage, getIotToken, getList, getOne, sendControl } from '../../api/IOTDeviceApi'
import { Equipment } from '../../viewmodel/Equipment'
import { IOTMessage } from '../../viewmodel/IOTMessage'
import { Site } from '../../viewmodel/Site'
import { BusinessError } from '@ohos.base'


@Entry
@Component
struct SiteDetailPage{
  // 场地ID和IOT设备信息
  siteId:number=0
  iotMessage:IOTMessage|null=null
  // 选中的图表数据 1温度2、湿度3、光照强度4、二氧化碳浓度5、土壤温度6、土壤湿度
  showSelect:number=1
  // 温度、湿度、光照强度、、二氧化碳浓度、土壤温度、土壤湿度
  @State tempList:Array<number>=[]
  @State humiList:Array<number>=[]
  @State illumList:Array<number>=[]
  @State co2List:Array<number>=[]
  @State soilTempList:Array<number>=[]
  @State soilWaterList:Array<number>=[]

  // 种植场地基本信息
  @State siteName:string="鸿蒙智慧农业场景检测"
  @State type:string="大棚种植"
  @State address:string="山东省青岛市城阳区城阳种植基地"
  @State crops:string="水稻"
  // 当前种植地点各种状态 温度、湿度、光照强度、、二氧化碳浓度、土壤温度、土壤湿度
  @State tempAir:number=0
  @State humiAir:number=0
  @State illum:number=0
  @State co2:number=0
  @State soilTemp:number=0
  @State soilWater:number=0
  // 灯光、风扇、水泵的状态，0为关闭，1为开启
  @State light:number=0
  @State fan:number=0
  @State water:number=0
  @State chartTitle:string="当前温度"
  // 折线图展示参数
  @State seriesOption: Options = new Options({
    xAxis:{
      data:['20秒前','15秒前','10秒前','5秒前','当前']
    ,axisLabel: {  // x轴文本标签样式
        color: '#999999',
        fontWeight: '600',
        fontFamily: 'sans-serif',
        fontSize: 36,
      },
    },
    yAxis:{
      name:'温度',
      nameTextStyle: { // 名称样式
        color: '#999999',
        fontWeight: 'normal',
        fontFamily: 'sans-serif',
        fontSize: 40,
      },
      axisLabel: {  // x轴文本标签样式
        color: '#17E198',
        fontWeight: '600',
        fontFamily: 'sans-serif',
        fontSize: 20,
      },

    },
    legend: {
      show: true,
      left: '50%', // 距离左侧位置
      top: '5%', // 距离顶部的位置
      itemGap: 10, // 图例每项之间的间隔。横向布局时为水平间隔，纵向布局时为纵向间隔。
      itemTextGap: 10, // 图例图例之间的间隔。
      itemWidth: 8, // 图例标记的图形宽度。
      itemHeight: 8, // 图例标记的图形高度。
      textStyle: {
        color: '#999999',
        fontWeight: 'normal',
        fontFamily: 'sans-serif',
        fontSize: 50
      }
    },
    series:[
      {
        name:'当前温度',
        data:this.tempList,
        color: '#17E198', // 自定义颜色
        lineStyle: { // 折线样式配置
          color: '#17E198',
          width: 2,
          type: 'solid'
        },
        label: { // 文本标签样式
          show: true,
          color: '#999999',
          fontWeight: '600',
          fontFamily: 'sans-serif',
          position: '',
          fontSize: 40,
          // formatter: (params) => {
          //   return params.name
          // },
          distanceToLabelLine: 10
        },
      }
    ]
  })
  async aboutToAppear(){
    // 获取router传来的数据并进行界面UI初始化
    let item:Site = router.getParams() as Site
    this.siteName=item.siteName as string
    this.type=item.type as string
    this.crops=item.crops as string
    this.address=item.address as string
    this.siteId=item.id as number

    // 获取IOT平台配置信息
    let IOTRes = await getIOTMessage(item.iotDeviceId as string)
    this.iotMessage=JSON.parse(IOTRes.result.toString())
    let tokenResult = await getIotToken(item.iotDeviceId  as string)
    this.iotMessage!.token = tokenResult.result as string
    // 获取
    let IotList = await getList(this.iotMessage as IOTMessage,5)
    // 获取最后五个参数
    let list=JSON.parse(IotList.result.toString()) as Equipment[]
    let size = list.length
    // 设置列表数据
    for (let index = 0; index < size; index++) {
      let item:Equipment = list[index]
      this.tempList.push(item.tempAir as number)
      this.humiList.push(item.humiAir as number)
      this.illumList.push(item.illum as number)
      this.co2List.push(item.co2 as number)
      this.soilTempList.push(item.soilTemp as number)
      this.soilWaterList.push(item.soilWater as number)
    }
    this.seriesOption.setVal({
      series:[
        {
          name:'当前温度',
          data:this.tempList,
          color: '#17E198', // 自定义颜色
          lineStyle: { // 折线样式配置
            color: '#17E198',
            width: 2,
            type: 'solid'
          },
        }
      ]
    })
    // 设置初始展示数据
    let params:Equipment = list[size-1]
    this.tempAir=params.tempAir as number
    this.humiAir=params.humiAir  as number
    this.illum=params.illum as number
    this.co2=params.co2 as number
    this.soilTemp=params.soilTemp as number
    this.soilWater=params.soilWater as number
    // this.fan=params.fan as number
    // this.light=params.light as number
    // this.water=params.water as number
    // 设置定时任务，每隔5秒中获取一次数据
    setInterval(()=>{
      this.getOneParam()
    },5000)
  }
  // 获取一条最后上报的数据，并更新至界面中
  getOneParam(){
    // 发送请求，并在响应中更新界面
    getOne(this.iotMessage as IOTMessage).then(res=>{
      let result:Equipment =JSON.parse(res.result.toString())
      this.tempAir=result.tempAir as number
      this.humiAir=result.humiAir as number
      this.illum=result.illum as number
      this.co2=result.co2 as number
      this.soilWater=result.soilWater as number
      // 如果队列长度大于等于5，则退掉第一个元素
      if(this.tempList.length>=5){
        this.tempList.shift()
        this.humiList.shift()
        this.illumList.shift()
        this.co2List.shift()
        this.soilTempList.shift()
        this.soilWaterList.shift()

      }
      // 这里不更新风扇和灯光是因为设备控制延迟比较高，状态容易混乱，只在初始化中设置设备控制状态
      this.tempList.push(result.tempAir  as number)
      this.humiList.push(result.humiAir  as number)
      this.illumList.push(result.illum  as number)
      this.co2List.push(result.co2  as number)
      this.soilTempList.push(result.soilTemp  as number)
      this.soilWaterList.push(result.soilWater  as number)

      // 更新图表显示
      this.updateChart()
    })
  }
  // 更新图表数据
  updateChart(){
    // 获取展示图表类型
    let type = this.showSelect
    // 构造更新数据
    let chartName=""
    let chartYName=""
    let chartData:Array<number>=[]
    // 选中的图表数据 1温度 2湿度 3光照4土壤湿度5二氧化碳
    switch (type){
      case 1:
        chartName="当前温度"
        chartYName="温度"
        this.chartTitle="当前温度"
        chartData=this.tempList
        break
      case 2:
        chartName="当前湿度"
        chartYName="湿度"
        this.chartTitle="当前湿度"
        chartData=this.humiList
        break
      case 3:
        chartName="当前光照强度"
        chartYName="光照强度"
        this.chartTitle="当前光照强度"
        chartData=this.illumList
        break
      case 4:
        chartName="当前二氧化碳浓度"
        chartYName="二氧化碳浓度"
        this.chartTitle="当前二氧化碳浓度"
        chartData=this.co2List
        break
      case 5:
        chartName="当前土壤温度"
        chartYName="土壤温度"
        this.chartTitle="当前土壤温度"
        chartData=this.soilTempList
        break
      case 6:
        chartName="当前土壤湿度"
        chartYName="土壤湿度"
        this.chartTitle="当前土壤湿度"
        chartData=this.soilWaterList
        break


    }
    this.seriesOption.setVal({
      yAxis:{
        name:chartYName,
        nameTextStyle: { // 名称样式
          color: '#ff000000',
          fontWeight: 'normal',
          fontFamily: 'sans-serif',
          fontSize: 40,
        },
      },
      series:[
        {
          name:chartName,
          data:chartData,
          color: '#17E198', // 自定义颜色
          lineStyle: { // 折线样式配置
            color: '#17E198',
            width: 2,
            type: 'solid'
          },
        }
      ]
    })
  }
  // 风扇和灯光控制
  deviceControl(type:string,value:number){
    let paras:Record<string,number>= {  }
    // 构建控制参数
    if(type=="light"){
      paras={
        "light" : value
      }
    }else if(type=="fan"){
      paras={
        "fan" : value
      }
    }else{
      paras={
        "water":value
      }
    }
    // 发送控制请求
    sendControl(this.iotMessage as IOTMessage,paras)
      .then(res=>{
        console.log(res.result.toString())
      }).catch((err:BusinessError)=>{
      AlertDialog.show({
        title: '提示',
        message: '指令下达失败',
        primaryButton: {
          value: '确定',
          action: () => {
          }
        }
      })

    })
  }
  build(){
    Stack(){
      Column(){
        Image($r("app.media.ic_detail_background"))
          .width("100%")
      }
      .width("100%")
      .height("100%")
      .backgroundColor("#FDFDFD")

      Column(){
        Row(){
          Text("面向数字经济的农产品融销App开发")
            .fontSize(20)
            .fontColor(Color.White)
            .width("100%")
            .textAlign(TextAlign.Center)
            .fontWeight(FontWeight.Bolder)
        }
        .margin({top:15})
        .width("100%")
        .height("5%")
        Column(){
          Text(this.siteName)
            .width("100%")
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
          Text(this.type)
            .width("100%")
            .fontSize(15)
            .fontColor(Color.White)
            .backgroundColor("#17E198")
            .textAlign(TextAlign.Center)
            .borderRadius({topRight:5,bottomLeft:5})
            .width("25%")
            .padding({top:1,bottom:1})
            .margin({top:8})
          Row(){
            Text("作物：")
              .fontSize(14)
              .fontColor("#666666")
            Text(this.crops)
              .fontSize(14)
              .fontColor("#999999")
          }
          .width("100%")
          .margin({top:10})
          Row(){
            Text("地址：")
              .fontSize(14)
              .fontColor("#666666")
            Text(this.address)
              .fontSize(14)
              .fontColor("#999999")
          }
          .width("100%")
          .margin({top:10})

        }
        .width("85%")
        .height("17%")
        .padding({left:15,top:10})
        .margin({top:10,bottom:10})
        .shadow({radius:3.,color:Color.Grey})
        .alignItems(HorizontalAlign.Start)
        .backgroundColor(Color.White)
        .borderRadius(20)
        Text("设备控制")
          .width("100%")
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({left:50})
        Row(){
          Column(){
            Image($r("app.media.ic_detail_light"))
              .width("40vp")
              .height("40vp")
              .objectFit(ImageFit.Contain)
              .margin({top:10})
            Text(`灯光：${this.light==1?'开':'关'}`)
              .margin({top:15})
            Toggle({ type: ToggleType.Switch, isOn: this.light==1 })
              .selectedColor('#17E198')
              .switchPointColor('#DFDEDE')
              .onClick(() => {
                this.light=this.light==1?0:1
                this.deviceControl("light",this.light)
              })
          }
          .backgroundImage($r("app.media.ic_detail_card"))
          .backgroundImageSize(ImageSize.Cover)
          .borderRadius(20)
          .shadow({radius:3.,color:Color.Grey})
          .height("140vp")
          .width("30%")
          Column(){
            Image($r("app.media.ic_detail_fan"))
              .width("40vp")
              .height("40vp")
              .objectFit(ImageFit.Contain)
              .margin({top:10})
            Text(`风扇：${this.fan==1?'开':'关'}`)
              .margin({top:15})
            Toggle({ type: ToggleType.Switch, isOn: this.fan==1 })
              .selectedColor('#17E198')
              .switchPointColor('#DFDEDE')
              .onClick(() => {
                this.fan=this.fan==1?0:1
                this.deviceControl("fan",this.fan)
              })
          }
          .backgroundImage($r("app.media.ic_detail_card"))
          .backgroundImageSize(ImageSize.Cover)
          .borderRadius(20)
          .shadow({radius:3.,color:Color.Grey})
          .height("140vp")
          .width("30%")
          Column(){
            Image($r("app.media.ic_detail_water"))
              .width("40vp")
              .height("40vp")
              .objectFit(ImageFit.Contain)
              .margin({top:10})
            Text(`水泵：${this.water==1?'开':'关'}`)
              .margin({top:15})
            Toggle({ type: ToggleType.Switch, isOn: this.water==1 })
              .selectedColor('#17E198')
              .switchPointColor('#DFDEDE')
              .onClick(() => {
                this.water=this.water==1?0:1
                this.deviceControl("water",this.water)
              })
          }
          .backgroundImage($r("app.media.ic_detail_card"))
          .backgroundImageSize(ImageSize.Cover)
          .borderRadius(20)
          .shadow({radius:3.,color:Color.Grey})
          .height("140vp")
          .width("30%")
        }
        .justifyContent(FlexAlign.SpaceBetween)
        .width("85%")
        .height("20%")
        Text("数据统计")
          .width("100%")
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({left:50})
        Row(){
          Column(){
            Text(`● 温度 ${this.tempAir}℃`)
              .fontColor(Color.White)
              .onClick(e=>{
                this.showSelect=1
                this.updateChart()
              })
            Text(`● 湿度 ${this.humiAir}RX`)
              .margin({top:15})
              .fontColor(Color.White)
              .onClick(e=>{
                this.showSelect=2
                this.updateChart()
              })
            Text(`● 光照 ${this.illum}LUX`)
              .margin({top:15})
              .fontColor(Color.White)
              .onClick(e=>{
                this.showSelect=3
                this.updateChart()
              })
          }
          .height("100%")
          .width("45%")
          .alignItems(HorizontalAlign.Start)
          .margin({left:10,top:15})
          Column(){
            Text(){
              Span("● ")
                .fontColor("#17E198")
              Span("土壤温度  ")
                .fontColor("#999999")
              Span(`${this.soilTemp}℃`)
            }
            .width("100%")
            .onClick(e=>{
              this.showSelect=5
              this.updateChart()
            })
            Text(){
              Span("● ")
                .fontColor("#17E198")
              Span("土壤湿度  ")
                .fontColor("#999999")
              Span(`${this.soilWater}RX`)
            }
            .width("100%")
            .margin({top:15})
            .onClick(e=>{
              this.showSelect=6
              this.updateChart()
            })
            Text(){
              Span("● ")
                .fontColor("#17E198")
              Span("二氧化碳  ")
                .fontColor("#999999")
              Span(`${this.co2}PPM`)
            }
            .width("100%")
            .margin({top:15})
            .onClick(e=>{
              this.showSelect=4
              this.updateChart()
            })

          }
          .height("90%")
          .width("50%")
        }
        .width("85%")
        .height("13%")
        .borderRadius(10)
        .margin({top:10})
        .padding({top:3})
        .shadow({radius:4,color:Color.Grey})
        .backgroundImage($r("app.media.ic_detail_databg"))
        .backgroundImageSize(ImageSize.Cover)
        Text(this.chartTitle)
          .width("100%")
          .margin({left:30,top:10})
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({left:50,top:10})
        Column(){
          McLineChart({
            options: this.seriesOption
          })
        }
        .width("90%")
        .height("28%")
        .margin({top:10})
        .padding({top:15})
        .backgroundColor(Color.White)
        .borderRadius(20)

      }
      .width("100%")
      .height("100%")
      .alignItems(HorizontalAlign.Center)
    }
    .width("100%")
    .height("100%")

  }
}