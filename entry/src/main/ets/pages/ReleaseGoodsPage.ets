import router from '@ohos.router'
import promptAction from '@ohos.promptAction';
import picker from '@ohos.file.picker';
import request from '@ohos.request';
import fs from '@ohos.file.fs'
import common from '@ohos.app.ability.common';
import { baseUrl } from '../api/BaseData';
import { addNeeds, editNeeds } from '../api/GoodsApi';
import { BusinessError } from '@ohos.base';
import { Goods } from '../viewmodel/Goods';
import { Needs } from '../viewmodel/Needs';
import { Datas } from '../viewmodel/Datas';
import { GoodItem } from '../viewmodel/GoodItem';
import { TypeItem } from '../viewmodel/TypeItem';
import { UploadBody } from '../viewmodel/UploadBody';
//获取应用文件路径
let context = getContext(this) as common.UIAbilityContext;

@Entry
@Component
struct ReleaseGoodsPage {
  @State headTitle: string = ''
  @State orderId: string = ''
  @State type: string = ''
  @State content: string = ''
  @State picture: string = ''
  @State title: string = ''
  @State price: string = ''
  @State isShow: boolean = false
  @State resultMsg: string = ''
  @State info: Goods = new Goods()
  //
  @State imgDatas: string[] = [];
  @StorageProp('token') token: string = ''

  // 获取照片url集
  getAllImg() {
    try {
      // 1. 创建图片选择配置项
      let PhotoSelectOptions = new picker.PhotoSelectOptions();
      PhotoSelectOptions.MIMEType = picker.PhotoViewMIMETypes.IMAGE_TYPE;
      PhotoSelectOptions.maxSelectNumber = 1;
      //2.创建图片选择器实例
      let photoPicker = new picker.PhotoViewPicker();
      // 3. 调用选择器，获取用户选择的图片结果
      photoPicker.select(PhotoSelectOptions).then((PhotoSelectResult) => {
        // 4. 保存图片URI到页面变量，触发后续写入操作
        this.imgDatas = PhotoSelectResult.photoUris;
        this.writeImage()// 调用“写入文件”函数，进入下一个流程
      }).catch((err: BusinessError) => {

      });
    } catch (err) {
    }
  }

  //写文件
  writeImage() {
    // 1. 获取选中图片的第一个URI（因maxSelectNumber=1，数组仅1个元素）
    let URI = this.imgDatas[0]
    // 2. 获取应用的私有缓存目录路径（鸿蒙中通过getContext获取）
    let cacheDir = getContext(this).cacheDir
    // 3. 打开源文件（系统相册中的图片）：只读模式
    let srcFile = fs.openSync(URI, fs.OpenMode.READ_ONLY);
    // 4. 打开目标文件（应用缓存目录的file.png）：读写+创建模式（文件不存在则创建）
    let destFile = fs.openSync(cacheDir + "/file.png", fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);
    // 读取源文件内容并写入至目的文件
    // 5. 分块读取源文件内容，写入目标文件（避免大文件占用过多内存）
    let bufSize = 4096;
    let readSize = 0;
    // 缓冲区（存储每次读取的字节数据）
    let buf = new ArrayBuffer(bufSize);
    // 第一次读取源文件：从readSize（初始0）位置开始读
    let readLen = fs.readSync(srcFile.fd, buf, { offset: readSize });
    while (readLen > 0) {
      readSize += readLen;// 更新已读取总字节数
      fs.writeSync(destFile.fd, buf);// 将缓冲区数据写入目标文件
      // 继续读取下一块数据
      readLen = fs.readSync(srcFile.fd, buf, { offset: readSize });
    }
    // 关闭文件（必须执行，避免资源泄漏）
    fs.closeSync(srcFile);
    fs.closeSync(destFile);
    this.uploadFile();
  }

  //上传文件
  uploadFile() {
    // 1. 后端上传接口地址（拼接基础URL）
    let url = baseUrl + '/file/upload/order';
    //上传任务配置项


    // 2. 配置上传参数：定义请求方法、头信息、文件信息
    let uploadConfig: request.UploadConfig = {
      url: url,// 上传接口地址
      header: { Authorization: this.token },// 请求头：携带Token（用户身份认证）
      method: 'POST',
      files: [// 要上传的文件列表（数组，支持多文件上传）
        { filename: '', name: 'file', uri: "internal://cache/file.png", type: 'image/png' }
      ],
      data: []// 额外的表单数据（如商品ID、用户ID，此处无额外数据，留空）
    }
    //将本地应用文件上传至网络服务器
    try {
      // 3. 执行上传：调用request.uploadFile发起异步上传
      request.uploadFile(context, uploadConfig)
        .then((data) => {
          console.info("=============uploadFile1=======================")
          // 4. 监听“响应头接收”事件：获取后端返回的文件信息
          data.on("headerReceive", (header) => {
            // header是后端返回的响应头+响应体，需转换为自定义类型（UploadBody）
            let rst = header as UploadBody
            // 解析响应体：后端通常返回JSON格式，包含上传后的文件标识（如文件名、URL）
            let body:Datas<string> = JSON.parse(rst.body)
            // 从响应体中提取上传后的文件名（如“20250918123456.png”）​
            let fileName = body.data as string
            // 5. 保存上传结果：更新页面变量，用于后续展示或提交商品信息
            this.resultMsg = fileName
            this.picture = fileName;
          })

        })
        .catch((err: BusinessError) => {
          console.info("===============", `xxInvokeuploadFilefailed,codeis${err.code},messageis${err.message}`);
        })
    } catch (err) {
      console.info("===============", `xxInvokeuploadFilefailed,codeis${err.code},messageis${err.message}`);
    }
  }

  //获取商品类型
  aboutToAppear() {
    //获取MyGoodsPage传过来的两个参数
    // 1. 接收上一个页面（MyGoodsPage）传递的参数：TypeItem<Goods> 类型
    let typeItem = (router.getParams() as TypeItem<Goods>)
    this.type = typeItem.type
    // if (this.type == 'addNeeds') {
    if (this.type == 'addNeeds' || this.type == 'addGoods') {
      this.headTitle = '添加商品信息'
    }
    // else if (this.type == 'editNeeds') {
    else {
      this.headTitle = '修改商品信息'
      //获取MyGoodsPage传过来的第二个参数
      // 3. 编辑场景：获取上一个页面传递的“商品详情”（typeItem.item 是 Goods 类型）
      this.info = typeItem.item
      if (this.info !== null) {
        this.orderId = this.info?.orderId.toString()
        this.title = this.info?.title
        this.price = this.info?.price.toString()
        this.content = this.info?.content
        this.imgDatas = [`${baseUrl}/file/${this.info?.picture}`]
        this.picture = this.info?.picture
      }
    }
  }

  build() {
    Stack() {
      Column() {
        Stack({ alignContent: Alignment.Start }) {
          Text(this.headTitle)
            .width('100%')
            .height(60)
            .fontSize(20)
            .width('100%')
            .textAlign(TextAlign.Center)
            .fontColor(Color.Grey)

          Row() {
            Text('取消').onClick(() => {
              this.title = ''
              this.content = ''
              this.picture = ''
              this.price = ''
              this.isShow = false;
              this.imgDatas = []
            }).margin({ right: 10 })
          }.justifyContent(FlexAlign.End).width('100%')

          Image($r('app.media.iv_back_selected')).width(40).height(40)
            .onClick(() => {
              router.back();
            }).margin({ left: 10 })
        }.height(60).width('100%').margin({ top: 10 })

        Row() {
          Text("设置商品照片").fontSize(14).fontColor(Color.Gray)
        }.height(40).justifyContent(FlexAlign.Start).width('100%').padding({ left: 20, right: 20 })

        Column() {
          //基本信息
          List() {
            ListItem() {
              Row() {
                Text('照片:').width(40)
                if (this.imgDatas.length > 0) {
                  Image(this.imgDatas[0])
                    .width(150)
                    .height(150)
                    .borderRadius(10).margin({ left: 10 })
                }
                Column() {
                  Image($r('app.media.camera')).width(40).height(40)
                  Text('添加照片').fontSize(16)
                }
                .onClick(() => {
                  this.isShow = true;
                })
                .alignItems(HorizontalAlign.Center)
                .justifyContent(FlexAlign.Center)
                .width(150)
                .height(150)
                .borderRadius(10)
                .backgroundColor('#F1F3F5')
                .margin({ left: 10 })

              }
            }.padding({ left: 20, right: 20 }).height(180)
          }.divider({ strokeWidth: 1, color: '#f1f1f1', startMargin: 20, endMargin: 20 }) // 每行之间的分界线
          .borderRadius(10)
          .margin(5)
          .backgroundColor('#ffffff')


          Row() {
            Text("添加商品基本信息").fontSize(14).fontColor(Color.Gray)
          }.height(40).width('100%').justifyContent(FlexAlign.Start).padding({ left: 20, right: 20 })

          //基本信息
          List() {
            ListItem() {
              Row() {
                Text('标题:').width(40)
                TextInput({ placeholder: '添加商品标题', text: this.title }).onChange((val) => {
                  this.title = val
                }).borderWidth(0).backgroundColor(Color.Transparent)
              }
            }.padding({ left: 20, right: 20 }).height(60)

            ListItem() {
              Row() {
                Text('内容:').width(40)
                TextArea({ placeholder: '添加商品内容', text: this.content }).onChange((val) => {
                  this.content = val
                }).borderWidth(0).backgroundColor(Color.Transparent)
                  .height(100)
              }
            }.padding({ left: 20, right: 20 }).height(120)

            ListItem() {
              Row() {
                Text('定价:').width(40)
                TextInput({ placeholder: '商品价格', text: this.price }).onChange((val) => {
                  this.price = val
                }).borderWidth(0).backgroundColor(Color.Transparent)
              }
            }.padding({ left: 20, right: 20 }).height(60)
          }.divider({ strokeWidth: 1, color: '#f1f1f1', startMargin: 20, endMargin: 20 }) // 每行之间的分界线
          .borderRadius(10)
          .margin(5)
          .backgroundColor('#ffffff')

        }.layoutWeight(1)

        if (!this.isShow) {
          Row() {
            Button("保存")
              .fontColor(Color.White)
              .backgroundColor(Color.Red)
              .type(ButtonType.Normal)
              .width('100%')
              .borderRadius(20)
              .onClick(() => {
                // if (this.type == 'addNeeds') {
                if (this.type == 'addNeeds' || this.type == 'addGoods') {
                  let need = new Needs()
                  need.picture = this.picture
                  need.title = this.title
                  need.content = this.content
                  need.price = this.price
                  need.type = this.type=='addNeeds'?"needs":"goods"
                  addNeeds(need).then((res) => {
                    let rst = JSON.parse(res.result.toString()) as Datas<GoodItem>
                    if (rst.code == 20000) {
                      promptAction.showToast({
                        message: '添加成功!',
                        duration: 1000,
                      });
                      setTimeout(() => {
                        // router.replaceUrl({ url: "pages/MyGoodsPage", params: { type: this.type } });
                        router.replaceUrl({
                          url: "pages/MyGoodsPage",
                          params: { type: this.type == 'addNeeds' ? 'needs' : 'goods' }
                        });
                      }, 1000)
                    } else {
                      promptAction.showToast({
                        message: '添加失败!' + rst.data,
                        duration: 2000,
                      });
                    }
                  })
                }
                // else if (this.type == 'editNeeds') {
                else if (this.type == 'editNeeds' || this.type == 'editGoods') {
                  let need = new Needs()
                  need.orderId = parseInt(this.orderId)
                  need.picture = this.picture
                  need.title = this.title
                  need.content = this.content
                  need.price = this.price
                  need.type = this.type=='editNeeds'?"needs":"goods"
                  editNeeds(need).then((res) => {
                    let rst = JSON.parse(res.result.toString()) as Datas<GoodItem>
                    if (rst.code == 20000) {
                      promptAction.showToast({
                        message: '修改成功!',
                        duration: 1000,
                      });
                      setTimeout(() => {
                        // router.replaceUrl({ url: "pages/MyGoodsPage", params: { type: this.type } });
                        router.replaceUrl({
                          url: "pages/MyGoodsPage",
                          params: { type: this.type == 'editNeeds' ? 'needs' : 'goods' }
                        });
                      }, 1000)
                    } else {
                      promptAction.showToast({
                        message: '修改失败!' + rst.data,
                        duration: 2000,
                      });
                    }
                  })
                }
              })
          }.alignItems(VerticalAlign.Bottom).padding(10).backgroundColor('#ffffff')
          .width('100%')
        }
      }
      .width('100%')

      Panel(this.isShow) {
        Column() {
          List() {
            ListItem() {
              Row() {
                Text("从手机相册选择")
              }.height(60).width('100%').justifyContent(FlexAlign.Center)
              .onClick(() => {
                this.getAllImg()
                this.isShow = false
              })
            }

            ListItem() {
              Row() {
                Text("取消")
              }.height(60).width('100%').justifyContent(FlexAlign.Center)
              .onClick(() => {
                this.isShow = false
              })
            }
          }
          .width('100%')
          .height('100%')
          .backgroundColor('#ffffff')
          .divider({ strokeWidth: 1, color: "#f1f1f1" }) // 每行之间的分界线
          .borderRadius(20)
        }
      }
      .type(PanelType.Foldable)
      .mode(PanelMode.Half)
      .fullHeight(120)
      .dragBar(false) // 默认开启
      .halfHeight(120) //
      .onChange((width: number, height: number, mode: PanelMode) => {
        console.info(`width:${width},height:${height},mode:${mode}`)
      })
    }
    .height('100%')
    .height('100%')
  }
}