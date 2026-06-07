import { baseUrl } from '../../api/BaseData';
import { Goods } from '../../viewmodel/Goods';
import { http } from '@kit.NetworkKit';
import { HttpManager } from '../../util/HttpManager';
import { Datas } from '../../viewmodel/Datas';
import { GoodItem } from '../../viewmodel/GoodItem';
import { RequestMethod } from '../../util/RequestOption';
import { BusinessError } from '@kit.BasicServicesKit';
import { getLocation, getMyIP } from '../../api/CityApi';
import { Results } from '../../viewmodel/Results';
import { CityInfo } from '../../viewmodel/CityInfo';
import { promptAction, router } from '@kit.ArkUI';

@Preview
@Component
export struct Home{
  @State cityName: string = ''
  @State word: string = '';
  @State goodsSrc: Goods[] = [];
  private imageSrc: Array<Resource> = []
  @State pageNum: number = 1;
  
  //获取所有商品的信息
  getAllGoods(pn: number) {
    this.pageNum = pn
    let options: http.HttpRequestOptions = {
      method: RequestMethod.GET
    }
    HttpManager.getInstance().request(baseUrl + "/order/All/" + this.pageNum, options)
      .then(data => {
        let dataItems = JSON.parse(data.result.toString()) as Datas<GoodItem>
        let goodDatas = dataItems.data
        //注意：此处用到!.符号
        let list = goodDatas!.list
        for (let item of list) {
          this.goodsSrc.push(item)
        }
        //使用APPStorage，AppStorage是应用全局的UI状态存储，是应用级的全局状态共享，还相当于整个应用的“中枢”。
        AppStorage.setOrCreate("goodsSrc", this.goodsSrc)
      })
      .catch((err: BusinessError) => {
        console.log(err.message);
      })
  }

  //查询所有商品模糊查询
  getGoodsByParam(pn: number) {
    this.pageNum = pn;
    let url = `${baseUrl}/order/searchAllByKeys/${this.word}/${this.pageNum}`;
    if (this.word.length == 0) {
      url = `${baseUrl}/order/All/${this.pageNum}`;
    }
    console.info("=================url" + encodeURI(url))
    let options: http.HttpRequestOptions = {
      method: RequestMethod.GET
    }
    HttpManager.getInstance().request(url, options)
      .then((data) => {
        let dataItems = JSON.parse(data.result.toString()) as Datas<GoodItem>
        let goodDatas = dataItems.data
        let list = goodDatas!.list
        for (let item of list) {
          this.goodsSrc.push(item)
        }
      }).catch((err: BusinessError) => {
      console.log(err.message)
    })
  }

  async aboutToAppear() {
    this.initializeImageData()
    this.getAllGoods(1)
    let resultIP = await getMyIP()
    //使用正则表达式对象
    let regex: RegExp = new RegExp('\n');
    // 返回值带换行 需要删除
    let ip = resultIP.result.toString().replace(regex, "");
    let resultLatLng = await getLocation(ip)
    let getResult = JSON.parse(resultLatLng.result.toString()) as Results<CityInfo>
    this.cityName = getResult.result!.cityName
  }
  private scroller: Scroller = new Scroller();

  showContent(content: string) {
    return content.length > 15 ? content.substring(0, 15) : content
  }

  showTitle(title: string) {
    return title.length > 15 ? title.substring(0, 15) : title
  }
  initializeImageData() {
    this.imageSrc = [
      $r('app.media.banner_00'),
      $r('app.media.banner_01'),
      $r('app.media.banner_02'),
      $r('app.media.banner_03'),
      $r('app.media.banner_04'),
      $r('app.media.banner_05')
    ]
  }
  
  build(){
    Column() {
      Column() {
        Text('农贸实业').fontColor(Color.White)
          .fontSize(19)
          .margin({ top: 15 })
        Row() {
          Row() {
            Text(this.cityName)
              .padding({ left: 5 })
            Text().height(35).border({ width: 1, color: '#C6C9CD' })
              .margin({ left: 5 })
            Image($r('app.media.Search_1')).width(20).height(20).margin({ left: 10 })
            TextInput({ placeholder: '搜索' })
              .onChange((val: string) => {
                this.word = val;
              })
              .layoutWeight(1)
              .borderWidth(0)
              .borderRadius(1)
              .backgroundColor(Color.White)
              .height(50)
              .placeholderColor(Color.Gray)
            Button('确定').margin({ right: 10 }).backgroundColor(Color.Transparent).onClick(() => {
              this.goodsSrc = []
              this.getGoodsByParam(1)
            }).fontColor(Color.Gray)
          }.backgroundColor(Color.White).width('95%')
          .margin(10).borderRadius(5)
        }
        /*图片轮播*/
        Flex({ direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center }) {
          Swiper() {
            ForEach(this.imageSrc, (item: Resource) => {
              Image(item).borderRadius(20)
            }, (item: Resource, index) => index.toString())
          }.autoPlay(true)
          .loop(true)
          .duration(1000)
        }.width('95%').height(150).margin({ right: 20, left: 20 })
      }
      .backgroundImage($r('app.media.topbg'))

      /*菜单*/
      Flex({ justifyContent: FlexAlign.SpaceAround }) {
        Column() {
          Image($r('app.media.image1')).width(70).aspectRatio(1).margin({ bottom: 10 })
            .fillColor(Color.White)
          Text('商品货源').fontSize(14)
        }.onClick(() => { //添加到GoodsPage的跳转
          router.pushUrl({
            url: 'pages/GoodsPage',
            params: {
              type: 'goods'
            }
          })
        })

        Column() {
          Image($r('app.media.icon2')).width(70).aspectRatio(1).margin({ bottom: 10 })
          Text('求购需求').fontSize(14)
        }.onClick(() => { //添加到GoodsPage的跳转
          router.pushUrl({
            url: 'pages/GoodsPage',
            params: {
              type: 'needs'
            }
          })
        })

        Column() {
          Image($r('app.media.icon3')).width(70).aspectRatio(1).margin({ bottom: 10 })
          Text('农业知识').fontSize(14)
        }.onClick(() => { //添加到KnowledgePage的跳转
          router.pushUrl({ url: "pages/KnowledgePage" })
        })

        Column() {
          Image($r('app.media.icon4')).width(70).aspectRatio(1).margin({ bottom: 10 })
          Text('专家指导').fontSize(14)
        }.onClick(() => { //添加到专家模块的跳转
          if (AppStorage.get<string>('token')) {
            router.pushUrl({ url: "pages/ExpertPage" })
          } else {
            promptAction.showToast({ message: "请先登录！", duration: 2000 })
          }
        })
      }.margin({ top: 20, bottom: 20 })

      /*供需信息*/
      if (this.goodsSrc.length > 0) {
        Scroll(this.scroller) {
          Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceBetween }) {
            ForEach(this.goodsSrc, (item: Goods, i) => {
              Column() {
                Image(`${baseUrl}/file/${item.picture}`)
                  .height(100).width('100%')
                Column() {
                  Row() {
                    Image(item.type == 'goods' ? $r('app.media.gong') : $r('app.media.xu')).width(30).height(30)
                    Text(this.showTitle(item.title))
                      .height(30)
                      .lineHeight(30)
                      .margin({ left: 10 })
                      .fontSize(18)
                      .fontWeight(FontWeight.Bolder)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                  }.margin({ top: 5 })

                  Row() {
                    Text(this.showContent(item.content)).textOverflow({ overflow: TextOverflow.Clip })
                      .maxLines(1).width('100%').height(30).lineHeight(30)
                  }

                  Row() {
                    Text('￥' + item.price).fontColor(Color.Red).fontSize(18)
                  }.height(20).justifyContent(FlexAlign.SpaceBetween).width('100%')
                }.layoutWeight(1).width('100%').alignItems(HorizontalAlign.Start)

              }
              .shadow(ShadowStyle.OUTER_DEFAULT_XS) //设置阴影
              .width('47%')
              .height(200)
              .borderRadius(5)
              .borderWidth(1)
              .borderColor('#ffffff')
              .margin(5)
              .padding(10)
              .onClick(() => { //添加到商品/需求详情的跳转
                router.pushUrl({
                 url: 'pages/GoodsInfoPage',
                 params: item
                })
              })
            })
          }.width('100%')
        }
        .scrollable(ScrollDirection.Vertical)
        .height(400)
        .margin({ top: 10, right: 10, left: 10 })
        .onScrollEdge(() => {
          if (this.word == '') {
            this.getAllGoods(this.pageNum + 1)
          } else {
            this.getGoodsByParam(this.pageNum + 1)
          }
        })
      } else {
        Text("没有符合条件的数据")
      }
    }
  }
}