import router from '@ohos.router'
import { register } from '../api/LoginApi';
import { Datas } from '../viewmodel/Datas';
import { PersonInfo } from '../viewmodel/PersonInfo';
import promptAction from '@ohos.promptAction';

function checkUser(checkStr: string):boolean{

  const pattern: RegExp = new RegExp('^[a-zA-Z][A-Za-z0-9]{2,9}+$');
  const isMatch: boolean = pattern.test(checkStr);

  return isMatch;
}
function checkPwd(checkStr: string):boolean{

  const pattern: RegExp = new RegExp('^[a-zA-Z][a-zA-Z0-9_]{5,17}$');
  const isMatch: boolean = pattern.test(checkStr);

  return isMatch;
}
@Entry
@Component
struct RegPage {
  @State username: string = '';
  @State password: string = '';
  @State nickName: string = ''
  @State repassword: string = '';

  //用户注册
  doReg() {

    //获取后端url，执行注册功能
    register(this.nickName, this.password, this.username).then((res) => {
      let rst = JSON.parse(res.result.toString()) as Datas<PersonInfo>
      if (rst.code == 20000) {
        AlertDialog.show({
          title: '提示',
          message: rst.message,
          primaryButton: {
            value: '确定',
            action: () => {
              router.back();
            }
          }
        });
      } else {
        AlertDialog.show({
          title: '提示',
          message: JSON.stringify(rst.data!.userName),
          primaryButton: {
            value: '确定',
            action: () => {
            }
          }
        });
      }
    })
  }

  build() {
    Stack() {
      Row() {
      }
      .width('100%')
      .height('100%')

      .opacity(0.35)
      .backgroundImageSize(ImageSize.Contain)

      Row() {
        Column() {
          Stack({ alignContent: Alignment.Start }) {
            Text('用户注册')
              .width('100%')
              .height(60)
              .fontSize(20)
              .width('100%')
              .textAlign(TextAlign.Center)
              .fontColor(Color.Grey)
            Image($r('app.media.iv_back_selected')).width(40).height(40)
              .onClick(() => {
                router.back();
              }).margin({ left: 10 })
          }.height(60).width('100%').margin({ top: 10 })

          Row() {
            Text('账 号:').fontSize(14).margin({ left: 15 }).fontColor(Color.Grey)
            TextInput({ placeholder: '请输入账号' })
              .borderWidth(0)
              .backgroundColor(Color.Transparent)
              .flexGrow(1)
              .placeholderColor(Color.Grey)
              .fontSize(12)
              .onChange((val) => {
                this.username = val
              })
          }
          .width('90%')
          .height(50)
          .margin({ top: 40 })
          .backgroundColor('#ffffff')
          .borderRadius(10)

          Row() {
            Text('用户名:').fontSize(14).margin({ left: 15 }).fontColor(Color.Grey)
            TextInput({ placeholder: '请输入用户名称' })
              .borderWidth(0)
              .backgroundColor(Color.Transparent)
              .flexGrow(1)
              .placeholderColor(Color.Grey)
              .fontSize(12)
              .onChange((val) => {
                this.nickName = val;
              })
          }
          .width('90%')
          .height(50)
          .margin({ top: 40 })
          .backgroundColor('#ffffff')
          .borderRadius(10)

          Row() {
            Text('密 码:').fontSize(14).margin({ left: 15 }).fontColor(Color.Grey)
            TextInput({ placeholder: '请输入密码' })
              .borderWidth(0)
              .backgroundColor(Color.Transparent)
              .flexGrow(1)
              .placeholderColor(Color.Grey)
              .fontSize(12)
              .type(InputType.Password)
              .onChange((val) => {
                this.password = val
              })
          }
          .width('90%')
          .height(50)
          .margin({ top: 30 })
          .backgroundColor('#ffffff')
          .borderRadius(10)

          Row() {
            Text('确认密码:').fontSize(14).margin({ left: 15 }).fontColor(Color.Grey)
            TextInput({ placeholder: '请再次输入密码' })
              .borderWidth(0)
              .backgroundColor(Color.Transparent)
              .flexGrow(1)
              .placeholderColor(Color.Grey)
              .fontSize(12)
              .type(InputType.Password)
              .onChange((val) => {
                this.repassword = val
              })
          }
          .width('90%')
          .height(50)
          .margin({ top: 30 })
          .backgroundColor('#ffffff')
          .borderRadius(10)

          Row() {
            Button("注   册", { type: ButtonType.Normal })
              .width('100%')
              .height(50)
              .borderRadius(8)
              .backgroundColor('#ffffff')
              .fontColor(Color.Grey)
              .fontSize(16)
              .onClick(() => {
                if (this.repassword != this.password) {
                  promptAction.showToast({
                    message: '两次密码不一致',
                    duration: 2000,
                  });
                  return;
                }
                if (!checkPwd(this.username)) {
                  promptAction.showToast({
                    message: '账号必须以字母开头，长度在3-10之间，只能包含英文字符、数字',
                    duration: 2000,
                  });
                  return;
                }
                if (!checkPwd(this.password)) {
                  promptAction.showToast({
                    message: '密码必须以字母开头，长度在6-18之间，只能包含英文字符、数字和下划线',
                    duration: 2000,
                  });
                  return;
                }
                if (!this.nickName) {
                  promptAction.showToast({
                    message: '昵称不能为空',
                    duration: 2000,
                  });
                  return;
                }

                this.doReg();
              })
          }.width('90%').height(50).margin({ top: 30 })

          Row() {
            Text("已有账号").fontSize(14).margin({ right: 10 })
            Text("登录").fontSize(14).margin({ right: 10 })
              .onClick(() => {
                router.back();
              })
          }.width('90%').height(30).margin({ top: 30 }).justifyContent(FlexAlign.End)
        }
        .width('100%')
        .height('100%')
      }
      .height('100%')
      .backgroundColor('#e0ebf4')
      .opacity(0.9)

    }
  }
}