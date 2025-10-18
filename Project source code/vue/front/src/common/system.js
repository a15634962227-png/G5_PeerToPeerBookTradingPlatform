export function isAuth(tableName, key) {
  let role = localStorage.getItem("UserTableName");
  let menus = [{"backMenu":[{"child":[{"appFrontIcon":"cuIcon-attentionfavor","buttons":["add","查看","modify","Delete"],"menu":"user","menuJump":"列表","tableName":"yonghu"}],"menu":"User Management"},{"child":[{"appFrontIcon":"cuIcon-full","buttons":["add","查看","modify","Delete"],"menu":"Merchant","menuJump":"列表","tableName":"shangjia"}],"menu":"Merchant Management"},{"child":[{"appFrontIcon":"cuIcon-goods","buttons":["add","查看","modify","Delete"],"menu":"Book Classification","menuJump":"列表","tableName":"shujifenlei"}],"menu":"Second Management"},{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["查看","modify","Delete"],"menu":"Secondbooks","menuJump":"列表","tableName":"ershoushuji"}],"menu":"books Management"},{"child":[{"appFrontIcon":"cuIcon-camera","buttons":["查看","modify"],"menu":"About Us","tableName":"aboutus"},{"appFrontIcon":"cuIcon-goodsnew","buttons":["查看","modify"],"menu":"System Introduction","tableName":"systemintro"},{"appFrontIcon":"cuIcon-phone","buttons":["查看","modify","Delete"],"menu":"Carousel management","tableName":"config"},{"appFrontIcon":"cuIcon-news","buttons":["add","查看","modify","Delete"],"menu":"Announcement","tableName":"news"}],"menu":"System Administration"},{"child":[{"appFrontIcon":"cuIcon-send","buttons":["查看","modify","Delete"],"menu":"Completed order","tableName":"orders/Completed"},{"appFrontIcon":"cuIcon-camera","buttons":["查看","modify","Delete"],"menu":"Cancelled order","tableName":"orders/Cancelled"},{"appFrontIcon":"cuIcon-phone","buttons":["查看","modify","Delete"],"menu":"Refund order","tableName":"orders/Refunded"},{"appFrontIcon":"cuIcon-copy","buttons":["查看","modify","Delete"],"menu":"Unpaid Orders","tableName":"orders/Unpaid"},{"appFrontIcon":"cuIcon-rank","buttons":["查看","modify","Delete"],"menu":"Shipped orders","tableName":"orders/Shipped"},{"appFrontIcon":"cuIcon-vipcard","buttons":["查看","modify","Delete"],"menu":"Paid order","tableName":"orders/Paid"}],"menu":"Order Management"}],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["查看"],"menu":"Secondbooks列表","menuJump":"列表","tableName":"ershoushuji"}],"menu":"Secondbooks模块"}],"hasBackLogin":"是","hasBackRegister":"否","hasFrontLogin":"否","hasFrontRegister":"否","roleName":"administrator","tableName":"users"},{"backMenu":[],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["查看"],"menu":"Secondbooks列表","menuJump":"列表","tableName":"ershoushuji"}],"menu":"Secondbooks模块"}],"hasBackLogin":"是","hasBackRegister":"否","hasFrontLogin":"是","hasFrontRegister":"是","roleName":"user","tableName":"yonghu"},{"backMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["add","查看","modify","Delete","View comments"],"menu":"Secondbooks","menuJump":"列表","tableName":"ershoushuji"}],"menu":"books Management"},{"child":[{"appFrontIcon":"cuIcon-send","buttons":["查看","modify","Delete"],"menu":"Completed order","tableName":"orders/Completed"},{"appFrontIcon":"cuIcon-camera","buttons":["查看","modify","Delete"],"menu":"Cancelled order","tableName":"orders/Cancelled"},{"appFrontIcon":"cuIcon-phone","buttons":["查看","modify","Delete"],"menu":"Refund order","tableName":"orders/Refunded"},{"appFrontIcon":"cuIcon-copy","buttons":["查看","modify","Delete"],"menu":"Unpaid Orders","tableName":"orders/Unpaid"},{"appFrontIcon":"cuIcon-rank","buttons":["查看","modify","Delete"],"menu":"Shipped orders","tableName":"orders/Shipped"},{"appFrontIcon":"cuIcon-vipcard","buttons":["查看","modify","Delete","发货"],"menu":"Paid order","tableName":"orders/Paid"}],"menu":"Order Management"}],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["查看"],"menu":"Secondbooks列表","menuJump":"列表","tableName":"ershoushuji"}],"menu":"Secondbooks模块"}],"hasBackLogin":"是","hasBackRegister":"是","hasFrontLogin":"否","hasFrontRegister":"否","roleName":"Merchant","tableName":"shangjia"}];
  for(let i=0;i<menus.length;i++){
    if(menus[i].tableName==role){
      for(let j=0;j<menus[i].frontMenu.length;j++){
          for(let k=0;k<menus[i].frontMenu[j].child.length;k++){
            if(tableName==menus[i].frontMenu[j].child[k].tableName){
              let buttons = menus[i].frontMenu[j].child[k].buttons.join(',');
              return buttons.indexOf(key) !== -1 || false
            }
          }
      }
    }
  }
  return false;
}

/**
 *  * 获取当前时间（yyyy-MM-dd hh:mm:ss）
 *   */
export function getCurDateTime() {
    let currentTime = new Date(),
    year = currentTime.getFullYear(),
    month = currentTime.getMonth() + 1 < 10 ? '0' + (currentTime.getMonth() + 1) : currentTime.getMonth() + 1,
    day = currentTime.getDate() < 10 ? '0' + currentTime.getDate() : currentTime.getDate(),
    hour = currentTime.getHours(),
    minute = currentTime.getMinutes(),
    second = currentTime.getSeconds();
    return year + "-" + month + "-" + day + " " +hour +":" +minute+":"+second;
}

/**
 *  * 获取当前日期（yyyy-MM-dd）
 *   */
export function getCurDate() {
    let currentTime = new Date(),
    year = currentTime.getFullYear(),
    month = currentTime.getMonth() + 1 < 10 ? '0' + (currentTime.getMonth() + 1) : currentTime.getMonth() + 1,
    day = currentTime.getDate() < 10 ? '0' + currentTime.getDate() : currentTime.getDate();
    return year + "-" + month + "-" + day;
}
