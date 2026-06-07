# Agricultural-Trade-Industry

## 项目简介

Agricultural-Trade-Industry 是一个集 **用户管理、金融服务、电商交易、专家服务** 于一体的智慧农业综合服务平台。旨在帮助农业从业者便捷地获取金融贷款、发布农产品销售/求购信息、咨询农业专家，并完成线上交易与结算。

本项目包含：

-   后端：基于 Spring Boot + MyBatis 构建，数据库采用 MySQL，安全框架使用 Spring Security + JWT。

-   移动端：基于 HarmonyOS 的 ArkTS 框架开发，运行于鸿蒙设备上。

---

## 主要功能模块

### 1. 用户系统
- 用户注册、登录
- 角色管理（普通用户、专家、管理员）
- 个人信息管理（昵称、手机号、身份证、地址、头像）
- 积分与信誉等级体系

### 2. 金融服务（虚拟）
- 查看银行贷款产品（利率、额度、期限）
- 提交贷款申请（上传附件，担保人信息）
- 融资意向登记
- 申请状态跟踪（待审核、已联系等）

### 3. 电商交易（未接入真实支付api）
- 发布商品销售信息或求购需求
- 购物车管理（添加、修改数量、删除）
- 生成购买订单（结算主表 + 明细）
- 多卖家订单拆分（卖家视角交易记录）
- 订单状态管理（待合作、待发货、已完成等）

### 4. 专家服务
- 专家信息展示（职称、专业领域、经验）
- 向专家提问并获得回答
- 预约专家实地指导（填写作物、面积、地址、土壤条件等）

---

## 数据库设计

本项目共使用 **12 张核心表**，各模块对应表如下：

| 模块     | 表名                     | 说明                     |
| -------- | ------------------------ | ------------------------ |
| 用户系统 | `tb_user`                | 平台用户信息             |
|          | `tb_address`             | 用户收货地址             |
| 金融服务 | `tb_bank`                | 银行贷款产品             |
|          | `tb_bank_user`           | 银行后台操作员           |
|          | `tb_finance`             | 贷款申请记录             |
|          | `tb_financing_intention` | 融资意向申请             |
| 电商交易 | `tb_order`               | 商品/求购发布            |
|          | `tb_shoppingcart`        | 购物车                   |
|          | `tb_purchase`            | 购买订单主表（买家视角） |
|          | `tb_purchase_detail`     | 购买订单明细             |
|          | `tb_sell_purchase`       | 卖家交易记录             |
| 专家服务 | `tb_expert`              | 专家信息                 |
|          | `tb_question`            | 专家问答记录             |
|          | `tb_reserve`             | 专家预约咨询             |

### 核心表关联关系

- `tb_user.user_name` 作为用户业务主键，被 `tb_address`、`tb_finance`、`tb_financing_intention`、`tb_order`、`tb_shoppingcart`、`tb_question`、`tb_reserve` 等引用。
- `tb_order.order_id` 被 `tb_purchase_detail` 和 `tb_sell_purchase` 引用，实现订单与结算的关联。
- `tb_purchase.purchase_id` 作为买家订单主表，关联其明细表 `tb_purchase_detail` 以及卖家的 `tb_sell_purchase`。
- `tb_expert.expert_name` 被 `tb_question` 和 `tb_reserve` 引用。
- `tb_bank.bank_id` 被 `tb_finance` 引用。

---

## 技术栈

### 后端

- **后端框架**：Spring Boot
- **持久层**：MyBatis + MyBatis-Plus
- **数据库**：MySQL
- **安全认证**：Spring Security + JWT
- **API 文档**：Swagger-UI
- **其他**：Lombok、FastJSON、Commons FileUpload

### 移动端（鸿蒙）
开发框架：HarmonyOS ArkTS

语言：ArkTS

UI 构建：ArkUI（声明式开发）

网络请求：@ohos.net.http

数据存储：Preferences

---

## 快速开始

### 1. 环境要求
- JDK 1.8
- Maven 3.6+
- MySQL 5.7

### 2. 数据库初始化
执行项目 `src/main/resources` 下的 SQL 脚本（或使用表结构自动生成），创建以上 12 张表。

### 3. 修改配置
编辑 `application.yml`，配置数据库连接、JWT 密钥、文件上传路径等。

### 4. 运行后端
```bash
mvn spring-boot:run
```

默认服务端口：`8080`  
API 文档地址：`http://localhost:8080/swagger-ui.html`

### 5. 移动端开发（鸿蒙 ArkTS）
-   使用 DevEco Studio 打开移动端工程。

-   配置后端接口地址（修改网络请求基址）。

-   连接鸿蒙真机或模拟器进行调试运行。

---

## 注意事项

- 项目中已移除物联网监控（`amqp_message`、`iot_device_message`、`tb_site`）和内容与行情（`tb_knowledge`、`tb_discuss`、`tb_price`）相关功能，如有需要可自行恢复。
- 银行系统用户表 `tb_bank_user` 独立于平台用户，用于银行后台登录。

---

## 许可证

Apache-2.0 license

---

# Icon

![app_icon](E:\rongxiaotong\nmsy\AppScope\resources\base\media\app_icon.png)