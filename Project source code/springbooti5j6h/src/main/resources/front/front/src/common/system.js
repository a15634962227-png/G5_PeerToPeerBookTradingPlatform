export function isAuth(tableName, key) {
  let role = localStorage.getItem("UserTableName");
  let menus = [{"backMenu":[{"child":[{"appFrontIcon":"cuIcon-attentionfavor","buttons":["Add","View","Edit","Delete"],"menu":"User","menuJump":"List","tableName":"yonghu"}],"menu":"User Management"},{"child":[{"appFrontIcon":"cuIcon-full","buttons":["Add","View","Edit","Delete"],"menu":"Merchant","menuJump":"List","tableName":"shangjia"}],"menu":"Merchant Management"},{"child":[{"appFrontIcon":"cuIcon-goods","buttons":["Add","View","Edit","Delete"],"menu":"Book Category","menuJump":"List","tableName":"shujifenlei"}],"menu":"Book Category Management"},{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["View","Edit","Delete"],"menu":"Second-hand Books","menuJump":"List","tableName":"ershoushuji"}],"menu":"Second-hand Books Management"},{"child":[{"appFrontIcon":"cuIcon-camera","buttons":["View","Edit"],"menu":"About Us","tableName":"aboutus"},{"appFrontIcon":"cuIcon-goodsnew","buttons":["View","Edit"],"menu":"System Introduction","tableName":"systemintro"},{"appFrontIcon":"cuIcon-phone","buttons":["View","Edit","Delete"],"menu":"Carousel Management","tableName":"config"},{"appFrontIcon":"cuIcon-news","buttons":["Add","View","Edit","Delete"],"menu":"Announcement Information","tableName":"news"}],"menu":"System Management"},{"child":[{"appFrontIcon":"cuIcon-send","buttons":["View","Edit","Delete"],"menu":"Completed Orders","tableName":"orders/Completed"},{"appFrontIcon":"cuIcon-camera","buttons":["View","Edit","Delete"],"menu":"Cancelled Orders","tableName":"orders/Cancelled"},{"appFrontIcon":"cuIcon-phone","buttons":["View","Edit","Delete"],"menu":"Refunded Orders","tableName":"orders/Refunded"},{"appFrontIcon":"cuIcon-copy","buttons":["View","Edit","Delete"],"menu":"Unpaid Orders","tableName":"orders/Unpaid"},{"appFrontIcon":"cuIcon-rank","buttons":["View","Edit","Delete"],"menu":"Shipped Orders","tableName":"orders/Shipped"},{"appFrontIcon":"cuIcon-vipcard","buttons":["View","Edit","Delete"],"menu":"Paid Orders","tableName":"orders/Paid"}],"menu":"Order Management"}],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["View"],"menu":"Second-hand Books List","menuJump":"List","tableName":"ershoushuji"}],"menu":"Second-hand Books Module"}],"hasBackLogin":"Yes","hasBackRegister":"No","hasFrontLogin":"No","hasFrontRegister":"No","roleName":"Administrator","tableName":"users"},{"backMenu":[],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["View"],"menu":"Second-hand Books List","menuJump":"List","tableName":"ershoushuji"}],"menu":"Second-hand Books Module"}],"hasBackLogin":"Yes","hasBackRegister":"No","hasFrontLogin":"Yes","hasFrontRegister":"Yes","roleName":"User","tableName":"yonghu"},{"backMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["Add","View","Edit","Delete","View Comments"],"menu":"Second-hand Books","menuJump":"List","tableName":"ershoushuji"}],"menu":"Second-hand Books Management"},{"child":[{"appFrontIcon":"cuIcon-send","buttons":["View","Edit","Delete"],"menu":"Completed Orders","tableName":"orders/Completed"},{"appFrontIcon":"cuIcon-camera","buttons":["View","Edit","Delete"],"menu":"Cancelled Orders","tableName":"orders/Cancelled"},{"appFrontIcon":"cuIcon-phone","buttons":["View","Edit","Delete"],"menu":"Refunded Orders","tableName":"orders/Refunded"},{"appFrontIcon":"cuIcon-copy","buttons":["View","Edit","Delete"],"menu":"Unpaid Orders","tableName":"orders/Unpaid"},{"appFrontIcon":"cuIcon-rank","buttons":["View","Edit","Delete"],"menu":"Shipped Orders","tableName":"orders/Shipped"},{"appFrontIcon":"cuIcon-vipcard","buttons":["View","Edit","Delete","Ship"],"menu":"Paid Orders","tableName":"orders/Paid"}],"menu":"Order Management"}],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["View"],"menu":"Second-hand Books List","menuJump":"List","tableName":"ershoushuji"}],"menu":"Second-hand Books Module"}],"hasBackLogin":"Yes","hasBackRegister":"Yes","hasFrontLogin":"No","hasFrontRegister":"No","roleName":"Merchant","tableName":"shangjia"}];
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
