@Observed
export class Site{
  public id?:number;
  public siteName?:string;
  public type?:string;
  public iotDeviceId?:string;
  public address?:string;
  public crops?:string;

}
@Observed
export class SiteList extends Array<Site>{

}