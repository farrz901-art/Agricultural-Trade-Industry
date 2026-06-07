import router from '@ohos.router'
import { baseUrl } from '../api/BaseData';
import { getGoods } from '../api/GoodsApi';
import { Datas } from '../viewmodel/Datas';
import { GoodItem } from '../viewmodel/GoodItem';
import { Goods } from '../viewmodel/Goods';
import { BusinessError } from '@ohos.base';
import { TypeItem } from '../viewmodel/TypeItem';

@Entry
@Component
struct GoodsPage {
  @State goodsSrc: Goods[] = [];
  @State pageNum: number = 1;
  private scroller: Scroller = new Scroller();
  @State type: string = '';

  aboutToAppear() {
    //获取router页面路由传参
    this.type = ((router.getParams()) as TypeItem<string>).type
    //查询所有的商品
    this.getGoodsPage()
  }

  getGoodsPage() {
    getGoods(this.type, this.pageNum).then((res) => {
      let dataItems = JSON.parse(res.result.toString()) as Datas<GoodItem>
      let goodDatas = dataItems.data
      let list = goodDatas!.list
      for (let item of list) {
        this.goodsSrc.push(item)
      }
    }).catch((err: BusinessError) => {
      console.log(err.message)
    })
  }

  build() {
    Flex({ direction: FlexDirection.Column }) {
      Stack({ alignContent: Alignment.Start }) {
        Text(this.type == 'goods' ? '商品货源' : '求购需求')
          .width('100%')
          .height(60)
          .fontSize(20)
          .width('100%')
          .textAlign(TextAlign.Center)

        Image($r('app.media.iv_back_selected')).width(40).height(40)
          .onClick(() => {
            router.back();
          }).margin({ left: 10 })
      }.height(60).width('100%').margin({ top: 10 })

      Row() {
        Scroll(this.scroller) {
          Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceBetween }) {
            ForEach(this.goodsSrc, (item: Goods, i) => {
              Column() {
                Image(`${baseUrl}/file/${item.picture}`)
                  .width('100%')
                  .height(160)
                  .borderRadius(10)
                Flex({ direction: FlexDirection.Column }) {
                  Text(`${item.content}`).height(30).lineHeight(30).fontSize(18)
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Clip })
                  Flex({ justifyContent: FlexAlign.SpaceBetween }) {
                    Text('￥' + item.price).fontColor(Color.Red).height(20).lineHeight(20)
                    Text(`[${item.ownName}]`).margin({ right: 5 })//通过textOverflow属性控制文本超长处理，textOverflow需配合maxLines一起使用
                      .maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
                  }
                }
                .padding(5)
              }
              .width('47%')
              .height(260)
              .borderRadius(10)
              .backgroundColor('#ffffff')
              .opacity(0.8)
              .shadow({ radius: 5, color: '#f2f2f2', offsetX: 5, offsetY: 5 })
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
        }.scrollable(ScrollDirection.Vertical)
        .onScrollEdge(() => {
          this.pageNum += 1;
          this.getGoodsPage();
        })
      }.width('100%')
      .layoutWeight(1)
      .alignItems(VerticalAlign.Top)
    }
    .width('100%')
    .height('100%')
    .padding({ left: 10, right: 10 })
    .backgroundImageSize(ImageSize.Cover)
  }
}