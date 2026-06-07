import router from '@ohos.router';
import { baseUrl } from '../../api/BaseData';
import { getGoods, getGoodsByParam } from '../../api/GoodsApi';
import { Goods } from '../../viewmodel/Goods';
import { Datas } from '../../viewmodel/Datas';
import { GoodItem } from '../../viewmodel/GoodItem';

@Preview
@Component
export struct SearchView {
  private scroller: Scroller = new Scroller();
  @State pageNum: number = 1;
  @State goodsSrc: Goods[] = [];
  @State word: string = '';

  getTime(str: string) {
    let date = new Date(str);
    let y = date.getFullYear();
    let m = date.getMonth() + 1;
    let d = date.getDate();
    let h = date.getHours();
    let mi = date.getMinutes();
    let msg = `${y}-${m < 10 ? '0' + m : m}-${d < 10 ? '0' + d : d} ${h}:${mi}`;
    return msg;

  }

  //获取信息
  getGoodsByParam() {
    getGoodsByParam(this.word, this.pageNum).then((data) => {
      let dataItems = JSON.parse(data.result.toString()) as Datas<GoodItem>
      let goodDatas = dataItems.data
      //注意：此处用到!.符号
      let list = goodDatas!.list
      for (let item of list) {
        this.goodsSrc.push(item)
      }
    })
  }

  getAllGoods() {
    getGoods('All', this.pageNum).then((data) => {
      let dataItems = JSON.parse(data.result.toString()) as Datas<GoodItem>
      let goodDatas = dataItems.data
      //注意：此处用到!.符号
      let list = goodDatas!.list
      for (let item of list) {
        this.goodsSrc.push(item)
      }
    })
  }

  build() {
    Column() {

      // 添加顶部图片
      Image($r('app.media.ssbjt'))
        .width('100%')
        .height(120)
        .objectFit(ImageFit.Cover)
        .margin({ bottom: 10 })

      Row() {
        Image($r('app.media.Search_1')).width(20).height(20).margin({ left: 10 })
        TextInput({ placeholder: '搜索' })
          .onChange((val: string) => {
            this.word = val;
          })
          .fontColor(Color.Black)
          .layoutWeight(1)
          .borderWidth(0)
          .borderRadius(1)
          .height(50)
          .placeholderColor(Color.Gray)
        Text('确定').margin({ right: 20 })
          .fontColor(Color.Black)
          .onClick(() => {
            this.pageNum = 1
            this.goodsSrc = []
            if (this.word == '') {
              this.getAllGoods();
            } else {
              this.getGoodsByParam();
            }
          })
      }.width('95%')
      .margin(10).borderRadius(5)


      /*供需信息*/
      Scroll(this.scroller) {
        Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceBetween }) {
          ForEach(this.goodsSrc, (item: Goods, i) => {
            Row() {
              Image(`${baseUrl}/file/${item.picture}`)
                .width(100).height(100).borderRadius(10).margin({ right: 5 })
              Flex({ direction: FlexDirection.Column }) {
                Row() {
                  Text(`[${item.type == 'goods' ? '供' : '需'}]${item.content}`)
                    .width(270).fontSize(15)
                }.alignItems(VerticalAlign.Top)

                Text('￥' + item.price).fontColor(Color.Red).height(20).lineHeight(20).flexGrow(1)
                Row() {
                  Text(item.ownName).margin({ right: 5 }).fontSize(15)
                  Text('|').fontSize(15).margin({ left: 5, right: 5 })
                  Text(this.getTime(item.createTime)).fontSize(15)
                }
              }
              .flexGrow(1)
              .height(100)
              .padding(5)
            }
            .width('100%')
            .height(120)
            .margin(3)
            .padding(8)
            .borderRadius(10)
            .onClick(() => {
              router.pushUrl({
                url: 'pages/GoodsInfoPage',
                params:item
              })
            })
            .shadow({ radius: 5, color: '#f2f2f2', offsetX: 5, offsetY: 5 })
            .backgroundColor('#ffffff')
          })
        }.width('100%').margin({ bottom: 80 })
      }.scrollable(ScrollDirection.Vertical)
      .onAppear(() => {
        this.getAllGoods();
      })
      .onScrollEdge(() => {
        this.pageNum++;
        if (this.word == '') {
          this.getAllGoods()
        } else {
          this.getGoodsByParam()
        }
      })
    }
    .width('100%')
    .height('100%')
    .backgroundImageSize(ImageSize.Cover)
  }
}