import router from '@ohos.router';
import { Loans } from '../../viewmodel/Loans';


@Preview
@Entry
@Component
struct BankInfoPage {
  @State bank: Loans = new Loans();
  @State bankIds: string[] = [];

  aboutToAppear() {
    this.bank = router.getParams() as Loans
  }

  build() {
    Row() {
      Column() {
        Stack({ alignContent: Alignment.Start }) {
          Text(this.bank.bankName)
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
          Text("     " + this.bank.introduce).fontSize(18).lineHeight(30)
        }.layoutWeight(1).width('100%').alignItems(VerticalAlign.Top)
        .padding(10)

        Column() {
          Text('请选择贷款方式').width('100%').textAlign(TextAlign.Start)
          Row() {
            if (this.bankIds.indexOf("[" + this.bank.bankId + "]") == -1) {
              Button('个人贷款').margin({ right: 10 }).onClick(() => {
                router.pushUrl({ url: 'pages/finance/PersonalLoansPage', params: this.bank })
              })
              Button('组合贷款').onClick(() => {
                router.pushUrl({ url: 'pages/finance/PortfolioLoansPage', params: this.bank })
              })
            } else {
              Text("已申贷款")
                .backgroundColor("#f3d19e")
                .fontColor("#ffffff")
                .width(96)
                .height(40)
                .borderRadius(10)
                .textAlign(TextAlign.Center)
            }
          }.width('100%').justifyContent(FlexAlign.Center)
          .height(60).alignItems(VerticalAlign.Center)
        }.padding(10)
      }
      .width('100%')
    }
    .height('100%')
  }
}