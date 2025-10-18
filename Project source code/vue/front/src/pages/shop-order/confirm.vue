<template>
  <div :style='{"border":"1px solid #ddd","padding":"20px","margin":"20px auto 0","borderRadius":"16px","background":"#fff","width":"1200px","position":"relative"}'>
    <div class="section-title" :style='{"margin":"20px auto 20px","borderColor":"#ffa100 #ffde00 #ffde00 #ffde00","color":"#ffa100","borderRadius":"8px","textAlign":"center","background":"url(http://codegen.caihongy.cn/20221116/6a7b01e5d2e9408f8502853588a2fb65.png) no-repeat center top","borderWidth":"4px","width":"100%","fontSize":"30px","lineHeight":"100px","borderStyle":"solid dashed solid double","fontWeight":"600"}'>Confirm Order</div>
    <el-descriptions v-if="seat!=1" title="Select shipping address"></el-descriptions>
    <el-table v-if="seat!=1"
      :data="addressList"
      style="width: 100%;padding: 0 10px;">
      <el-table-column
        label="select"
        width="55">
        <template slot-scope="scope">
          <el-radio
            v-model="radio"
            :label="scope.$index"
            @change.native="getCurrentRow(scope.$index)">
            &nbsp;</el-radio>
        </template>
      </el-table-column>
      <el-table-column
        label="Recipient"
        prop="name">
      </el-table-column>
      <el-table-column
        label="Contact Information"
        prop="phone">
      </el-table-column>
      <el-table-column
        label="address"
        prop="address">
      </el-table-column>
    </el-table>
    <el-descriptions title="Order Items"></el-descriptions>
    <el-table
      :data="tableData"
      style="width: 100%">
      <el-table-column
        label="Product Name">
        <template slot-scope="scope">
          <div class="shangpin">
            <el-image
              style="width: 100px; height: 100px"
              :src="baseUrl + scope.row.picture"
              fit="fill"></el-image>
            <span style="margin-left: 10px">{{ scope.row.goodname }}</span>
          </div>
        </template>
      </el-table-column>
      <el-table-column
        label="Price">
        <template slot-scope="scope">
          <span v-if="type == 2">{{ scope.row.price }} 积分</span>
          <span v-else><span :style='{"fontSize":"12px"}'>$</span>{{ scope.row.price }}</span>
        </template>
      </el-table-column>
      <el-table-column v-if="seat==1"
        label="Seat">
        <template slot-scope="scope">
          <span>{{ scope.row.activeSeat }}</span>
        </template>
      </el-table-column>
      <el-table-column v-if="seat!=1"
        label="quantity">
        <template slot-scope="scope">
          <span>{{ scope.row.buynumber }}</span>
        </template>
      </el-table-column>
      <el-table-column
        label="Total Price">
        <template slot-scope="scope">
          <span v-if="type == 2">{{ scope.row.price * scope.row.buynumber }} 积分</span>
          <span v-else-if="seat==1"><span :style='{"fontSize":"12px"}'>$</span>{{scope.row.total}}</span>
          <span v-else><span :style='{"fontSize":"12px"}'>$</span>{{ (scope.row.price * scope.row.buynumber).toFixed(2) }}</span>
        </template>
      </el-table-column>
    </el-table>
    <div style="width: 100%;padding: 12px;box-sizing: border-box;display: flex;align-items: center;">
        <span style="width: 80px; font-size: 14px;">Remarks：</span><el-input type="textarea" v-model="remark" placeholder="Remarks" style="width: calc(100% - 80px);"></el-input>
    </div>
    <div class="buy" v-if="seat!=1 && tableData.length > 0">
      <template v-if="type == 2">
        <span style="color: red;margin-right: 10px;font-weight: 700;">Total Price：{{totalPrice}} 积分</span>
        <el-button type="warning" @click="jfClick">Exchange</el-button>
      </template>
      <template v-else>
        <span style="color: red;margin-right: 10px;font-weight: 700;">Total Price：<span :style='{"fontSize":"12px"}'>$</span>{{totalPrice}}</span>
        <el-button type="success" @click="payClick">payment</el-button>
      </template>
    </div>
    <div class="buy" v-if="seat==1 && tableData.length > 0">
      <template>
        <span style="color: red;margin-right: 10px;font-weight: 700;">Total Price：<span :style='{"fontSize":"12px"}'>$</span>{{totalPrice}}</span>
        <el-button type="success" @click="xzPayClick">payment</el-button>
      </template>
    </div>
  </div>
</template>

<script>
  import config from '@/config/config'
  export default {
    data() {
      return {
        baseUrl: config.baseUrl,
        userTableName: localStorage.getItem('UserTableName'),
        addressList: [],
        tableData: [],
        currentRow: null,
        radio: -1,
        order: {
          address: "",
          buynumber: 0,
          consignee: '',
          discountprice: 0,
          discounttotal: 0,
          goodid: 0,
          goodname: "",
          orderid: "",
          picture: "",
          price: 0,
          status: "Unpaid",
          tablename: "",
          tel: "",
          total: 0,
          type: 1,
          userid: localStorage.getItem('userid')
        },
        user: {},
        type: 0,
        seat: 0,
        buynumber: 0,
        remark:''
      }
    },
    created() {
      if(this.$route.query.type != undefined) {
        this.type = this.$route.query.type;
      }
      if(this.$route.query.seat != undefined) {
        this.seat = this.$route.query.seat;
      }
      if(this.$route.query.tablename != undefined) {
        this.order.tablename = this.$route.query.tablename;
      }

      this.getSession();
      this.getAddrList();
      // 获取商品购买的清单列表
      var orderGoods = localStorage.getItem('orderGoods')
      // 转换成json类型，localstorage保存的是string数据
      this.tableData = JSON.parse(orderGoods);
      this.type = this.$route.query.type;
    },
    methods: {
      getSession() {
        // 将tableName映射到正确的后端路径
        let apiPath = this.userTableName;
        if (this.userTableName === 'yonghu') {
          apiPath = 'user';
        }
        this.$http.get(`${apiPath}/session`, {emulateJSON: true}).then(res => {
          if (res.data.code == 0) {
            this.user = res.data.data;
            console.log('获取用户会话成功:', this.user);
          } else {
            console.error('获取用户会话失败:', res.data);
          }
        }).catch(error => {
          console.error('获取用户会话请求失败:', error);
        });
      },
      getCurrentRow(index) {
        this.radio = index;　
      },
      getAddrList() {
        this.$http.get('address/list', {params: {userid: localStorage.getItem('userid')}}).then(res => {
          if (res.data.code == 0) {
            this.addressList = res.data.data.list;
            this.addressList.forEach((item, index) => {
              if (item.isdefault == '是') {
                this.radio = index;
              }
            });
          }
        });
      },
      getCartList() {
        this.$http.get('cart/list', {params: {page: 1, limit: 1000, userid: localStorage.getItem('userid')}}).then(res => {
          if (res.data.code == 0) {
            this.tableData = res.data.data.list;
            if (this.$route.query.id != undefined || this.$route.query.type != undefined) {
              this.tableData = [];
              this.buynumber = this.$route.query.buynumber;
              let detailObj = JSON.parse(this.$route.query.detailObj);
              this.order.tablename = this.$route.query.tablename;
              if (this.$route.query.type == 1) {
                this.tableData.push({
                  buynumber: this.buynumber,
                  goodid: detailObj.id,
                  picture: this.$route.query.picture,
                  goodname: this.$route.query.goodname,
                  tablename: this.$route.query.tablename,
                  userid: localStorage.getItem('userid'),
                  price: this.$route.query.price
                });
              }
              if (this.$route.query.type == 2) {
                this.tableData.push({
                  buynumber: this.buynumber,
                  goodid: detailObj.id,
                  picture: this.$route.query.picture,
                  goodname: this.$route.query.goodname,
                  tablename: this.$route.query.tablename,
                  userid: localStorage.getItem('userid'),
                  jf: detailObj.jf
                });
              }
            }
          }
        });
      },
      handleChange(value, index, goodid) {
        this.$http.get(`${this.order.tablename}/detail/${goodid}`).then(res => {
          if (res.data.code == 0 && value > res.data.data.onelimittimes) {
            this.tableData[index].buynumber = --value;
            this.$message.error(`Each person can only purchase ${res.data.data.onelimittimes} items at a time`);
          }
        });
      },
      // 正常下单，生成订单，减少余额，添加积分，减少库存，modifystatusPaid
      payClick() {
        if (this.radio == -1) {
          this.$message({
            message: 'Please select shipping address',
            type: 'error',
            duration: 1500
          });
          return;
        }

        // 首先检查余额是否充足
        console.log('用户余额:', this.user.money, '订单总价:', this.totalPrice);
        if (Number(this.user.money) < Number(this.totalPrice)) {
          this.$message({
            message: 'Insufficient balance, please add value first',
            type: 'error',
            duration: 1500
          });
          return;
        }
        
        console.log('余额充足，开始处理订单');

        // 生成订单
        this.tableData.forEach(item => {
          // 获取商品Details
          this.$http.get(`${item.tablename}/info/${item.goodid}`).then(res => {
            // Order Number
            var orderId = this.createOrder();
            let data = res.data.data;
            data.alllimittimes = data.alllimittimes - item.buynumber;
            // 更新库存信息
            this.$http.post(`${item.tablename}/update`, data).then(res => {
              // 添加订单信息
              let order = {
                orderid: orderId,
                tablename: item.tablename,
                userid: this.user.id,
                goodid: item.goodid,
                goodname: item.goodname,
                picture: item.picture,
                buynumber: item.buynumber,
                discountprice: item.price,
                price: item.price,
                total: item.price * item.buynumber,
                discounttotal: item.price * item.buynumber,
                type: this.type?this.type:1,
                //total: this.totalPrice,
                address: this.addressList[this.radio].address,
                tel: this.addressList[this.radio].phone,
                consignee: this.addressList[this.radio].name,
                remark: this.remark,
                status: 'Unpaid'
              }
              this.$http.post('orders/add', order).then(res => {
                // 只有第一个商品处理支付逻辑，避免重复扣费
                const isFirstItem = this.tableData.indexOf(item) === 0;
                if (isFirstItem) {
                  // 如果该商品存在积分
                  if (data.jf) {
                    this.user.jf = Number(this.user.jf) + Number(data.jf * item.buynumber);
                  }
                  
                  // 一次性扣除整个订单的总金额
                  this.user.money = Number(this.user.money) - Number(this.totalPrice);
                  
                  // 更新user余额
                  let apiPath = this.userTableName;
                  if (this.userTableName === 'yonghu') {
                    apiPath = 'user';
                  }
                  this.$http.post(`${apiPath}/update`, this.user).then(res => {
                    console.log('用户余额更新成功');
                  });
                }
                
                order.status = isFirstItem ? 'Paid' : 'Paid';
                var params = {
                  orderid: orderId,
                  page: 1,
                  limit: 1,
                }
                this.$http.get('orders/list', {params: params}).then(res => {
                  order.id = res.data.data.list[0].id;
                  this.$http.post(`orders/update`, order).then(res => {
                    // Delete shopping cart data (if ordered from cart)
                    if (item.id) {
                      this.$http.post('cart/delete', [item.id]).then(res => {});
                    }
                    
                    // Only show success message for the last item to avoid multiple notifications
                    const isLastItem = this.tableData.indexOf(item) === this.tableData.length - 1;
                    if (isLastItem) {
                      // Clear the order goods from localStorage
                      localStorage.removeItem('orderGoods');
                      
                      this.$message({
                        message: 'Purchase successful! Redirecting to orders page...',
                        type: 'success',
                        duration: 2000,
                        onClose: () => {
                          this.$router.push('/index/shop-order/order');
                        }
                      });
                    }
                  });
                });
              });
            });
          });
        });
        },

      // 积分兑换，生成订单，减少user积分，减少库存
      jfClick() {
        if (this.radio == -1) {
          this.$message({
            message: 'Please select shipping address',
            type: 'error',
            duration: 1500
          });
          return;
        }

        // 生成订单
        this.tableData.forEach(item => {
                // Order Number
                var orderId = this.createOrder();
                this.$http.get(`${item.tablename}/info/${item.goodid}`).then(res => {
                    let data = res.data.data;
                    // 减少库存
                    data.alllimittimes = data.alllimittimes - item.buynumber;
                    // 更新库存信息
                    this.$http.post(`${item.tablename}/update`, data).then(res => {
                        // 判断积分是否充足
                        if (this.user.jf < this.totalPrice) {
                            this.$message({
                                message: 'Insufficient points, exchange failed',
                                type: 'error',
                                duration: 1500
                            });
                            return
                        }
                        // 添加订单信息
                        let order = {
                            orderid: orderId,
                            tablename: item.tablename,
                            userid: this.user.id,
                            goodid: item.goodid,
                            goodname: item.goodname,
                            picture: item.picture,
                            buynumber: item.buynumber,
                            discountprice: item.price,
                            price: item.price,
                            total: item.price * item.buynumber,
                            discounttotal: item.price * item.buynumber,
                            type: 2,
                            total: this.totalPrice,
                            address: this.addressList[this.radio].address,
                            tel: this.addressList[this.radio].phone,
                            consignee: this.addressList[this.radio].name,
                            status: 'Paid'
                        }
                        this.$http.post('orders/add', order).then(res => {
                            this.user.jf = this.user.jf - item.price * item.buynumber;
                            // 更新user余额
                            // 将tableName映射到正确的后端路径
                            let apiPath = this.userTableName;
                            if (this.userTableName === 'yonghu') {
                              apiPath = 'user';
                            }
                            this.$http.post(`${apiPath}/update`, this.user).then(res => {
                                // Delete shopping cart data (if ordered from cart)
                                if (item.id) {
                                  this.$http.post('cart/delete', [item.id]).then(res => {});
                                }
                                
                                // Clear the order goods from localStorage
                                localStorage.removeItem('orderGoods');
                                
                                this.$message({
                                      message: 'Exchange successful! Redirecting to orders page...',
                                      type: 'success',
                                      duration: 2000,
                                      onClose: () => {
                                        this.$router.push('/index/shop-order/order');
                                      }
                                });
                            });
                        });
                    });
                });
            });
        },
        // 选座下单,生成订单，减少余额，添加积分，减少库存，modifystatus为Paid
        xzPayClick() {
            // 生成订单
            this.tableData.forEach(item => {
                // Order Number
                var orderId = this.createOrder();
                // 获取商品Details
                this.$http.get(`${item.tablename}/info/${item.goodid}`).then(res => {
                    let data = res.data.data;
                    // 减少库存
                    data.alllimittimes = data.alllimittimes - item.buynumber;
                    // 获取已经被预定的座位号
                    let selectArray = data.selected?data.selected.split(','):[];
                    // 获取user预定的座位号
                    let activeArray = item.address.split(',');
                    // 新的预定座位号
                    let newSelectArray = selectArray.concat(activeArray);
                    // 赋value给参数
                    data.selected = newSelectArray.join(',');
                    // 更新库存,座位信息
                    this.$http.post(`${item.tablename}/update`, data).then(res => {
                        // 添加订单信息
                        let order = {
                            orderid: orderId,
                            tablename: item.tablename,
                            userid: this.user.id,
                            goodid: item.goodid,
                            goodname: item.goodname,
                            picture: item.picture,
                            buynumber: item.buynumber,
                            discountprice: item.price,
                            price: item.price,
                            total: item.total,
                            discounttotal: item.total,
                            type: 1,
                            address: item.address,
                            status: 'Unpaid'
                        }
                        this.$http.post('orders/add', order).then(res => {
                            // 减少余额，更新订单status
                            // 判断余额是否充足
                            if (Number(this.user.money) < Number(item.price * item.buynumber)) {
                                this.$message({
                                    message: 'Insufficient balance, please add value first',
                                    type: 'error',
                                    duration: 1500
                                });
                                return
                            }
                            // 如果该商品存在积分
                            if (data.jf) {
                                this.user.jf = Number(this.user.jf) + Number(data.jf * item.buynumber);
                            }
                            this.user.money = this.user.money - item.price * item.buynumber;
                            // 更新user余额
                            // 将tableName映射到正确的后端路径
                            let apiPath = this.userTableName;
                            if (this.userTableName === 'yonghu') {
                              apiPath = 'user';
                            }
                            this.$http.post(`${apiPath}/update`, this.user).then(res => {
                                order.status = 'Paid'
                                var params = {
                                    orderid: orderId,
                                    page: 1,
                                    limit: 1,
                                }
                                this.$http.get('orders/list', {params: params}).then(res => {
                                    order.id = res.data.data.list[0].id;
                                    this.$http.post(`orders/update`, order).then(res => {
                                        this.$message({
                                              message: 'Purchase successful',
                                              type: 'success',
                                              duration: 1500,
                                              onClose: () => {
                                                this.$router.push('/index/shop-order/order');
                                              }
                                        });
                                    });
                                });
                            });
                        });
                    });
                });
            });
        },
      createOrder() {
        let order = '';
        let now = new Date();
        order += now.getFullYear();
        order += now.getMonth() + 1;
        order += now.getDate();
        order += now.getHours();
        order += now.getMinutes();
        order += now.getSeconds();
        order += now.getMilliseconds();

        return order;
      }
    },
    computed: {
      totalPrice() {
        let totalPrice = 0;
        this.tableData.forEach(item => {
            totalPrice += item.price * item.buynumber;
        });

        return totalPrice.toFixed(2);
      },
      totalJifen() {
        let totalJifen = 0;
        this.tableData.forEach(item => {
          totalJifen += item.jf * this.buynumber;
        });

        return totalJifen;
      }
    }
  }
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
  .section {
    width: 900px;
    margin: 0 auto;
  }

  .shangpin {
    display: flex;
  }
  .buy {
    text-align: right;
    padding-right: 82px;
  }
</style>
