@Observed
export class  Equipment{
  // 温度、湿度、光照强度、大气压、二氧化碳浓度、土壤温度、土壤湿度
  tempAir?:number
  humiAir?:number
  illum?:number
  co2?:number
  soilTemp?:number
  soilWater?:number
  // 灯光、风扇和水泵的状态，0为关闭，1为开启
  light?:number
  fan?:number
  water?:number
}