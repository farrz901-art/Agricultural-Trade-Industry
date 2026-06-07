import router from '@ohos.router'
import { baseUrl } from '../api/BaseData';
import { getKnowledge } from '../api/KnowledgeApi';
import { Datas } from '../viewmodel/Datas';
import { Item } from '../viewmodel/Item';
import { Knowledges } from '../viewmodel/Knowledges';
import { BusinessError } from '@ohos.base';

@Entry
@Component
struct KnowledgePage {
  private controller: VideoController = new VideoController();
  @State knowledgeDatas: Knowledges[] = [];
  @State pageNum: number = 1;
  private scroller: Scroller = new Scroller();

  // 正文内容过长转省略号
  showMst(str: string) {
    let msg = '';
    let num = str.length;
    if (num > 40) {
      msg = str.substring(0, 40) + "..."
    } else {
      msg = str;
    }
    return msg;
  }

  // 标题内容过长转省略号
  showTitle(str: string) {
    let msg = '';
    let num = str.length;
    if (num > 10) {
      msg = str.substring(0, 10) + "..."
    } else {
      msg = str;
    }
    return msg;
  }

  // 加载农业知识数据
  loadKnowledge() {
    getKnowledge(this.pageNum).then((res) => {
      let items = JSON.parse(res.result.toString()) as Datas<Item<Knowledges>>
      let datas = items.data
      let list = datas!.list

      list.forEach((value) => {
        this.knowledgeDatas.push(value)
      })
    }).catch((err: BusinessError) => {
      console.log(err.message)
    })

  }

  aboutToAppear() {
    this.loadKnowledge()
  }

  build() {
    Flex({ direction: FlexDirection.Column }) {
      Stack({ alignContent: Alignment.Start }) {
        Text('农业知识')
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

      Scroll(this.scroller) {
        Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceBetween }) {
          ForEach(this.knowledgeDatas, (item: Knowledges, i) => {
            Row() {
              // 判断是否为视频，动态加载图片或者视频
              if (item.picPath.lastIndexOf('.mp4') == -1) {
                Image(`${baseUrl}/file/${item.picPath}`)
                  .width(100).height(100).borderRadius(5)
              }
              if (item.picPath.lastIndexOf('.mp4') >= 0) {
                Video({
                  src: `${baseUrl}/file/${item.picPath}`,
                  previewUri: $r('app.media.prevideo'),
                  controller: this.controller
                }).controls(false)
                  .width(100)
                  .height(100)
                  .borderRadius(5)
              }
              Column({ space: 3 }) {
                Flex({ direction: FlexDirection.Column }) {
                  Text(`${this.showTitle(item.title)}`).fontSize(15).fontWeight(FontWeight.Bold)
                  Text(`${this.showMst(item.content)}`)
                    .maxLines(3)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                    .flexGrow(1)
                    .fontSize(13)
                    .fontColor(Color.Gray)
                    .width('70%')
                  Text(`作者:${item.ownName}`).width('70%')
                    .textAlign(TextAlign.Start).fontColor(Color.Gray).fontSize(14)
                }
                .padding(5)
                .flexGrow(1)
                .margin({ left: 10 })
              }

            }
            .height(120)
            .width('95%')
            .borderRadius(10)
            .backgroundColor('#ffffff')
            .padding(10)
            .shadow(ShadowStyle.OUTER_DEFAULT_XS) //设置阴影
            .margin(5)
            .onClick(() => {
              router.pushUrl({
                url: 'pages/KnowledgeInfoPage',
                params: item
              })
            })
          })
        }.width('100%')
      }.scrollable(ScrollDirection.Vertical)
      .height('100%')
      .onScrollEdge(() => {
        this.pageNum++;
        this.loadKnowledge()
      })
    }
    .width('100%')
    .height('100%')
    .padding({ left: 10, right: 10 })
  }
}