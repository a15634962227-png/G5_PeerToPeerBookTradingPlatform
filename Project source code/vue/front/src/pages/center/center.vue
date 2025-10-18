<template>
<div class="center-preview" :style='{"width":"1200px","margin":"0px auto","position":"relative","background":"none"}'>
	<div class="title" :style='{"margin":"20px auto 20px","borderColor":"#ffa100 #ffde00 #ffde00 #ffde00","color":"#ffa100","borderRadius":"8px","textAlign":"center","background":"url(http://codegen.caihongy.cn/20221116/6a7b01e5d2e9408f8502853588a2fb65.png) no-repeat center top","borderWidth":"4px","width":"100%","fontSize":"30px","lineHeight":"100px","borderStyle":"solid dashed solid double","fontWeight":"600"}'>{{ title }}</div>

    <el-tabs tab-position="left" :style='{"border":"1px solid #ddd","width":"100%","padding":"30px 20px","margin":"20px auto 0 auto","borderRadius":"16px","background":"#fff"}' @tab-click="handleClick">
      <el-tab-pane label="Personal Center">
        <el-form class="center-preview-pv" ref="sessionForm" :model="sessionForm" :rules="rules" label-width="80px">
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='user'" label="User account" prop="userAccount">
            <el-input v-model="sessionForm.userAccount" placeholder="User account" readonly></el-input>
          </el-form-item>
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='user'" label="User Name" prop="userName">
            <el-input v-model="sessionForm.userName" placeholder="User Name" ></el-input>
          </el-form-item>
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='user'" label="Password" prop="password">
            <el-input type="password" v-model="sessionForm.password" placeholder="Password"></el-input>
          </el-form-item>
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='user'" label="gender">
            <el-select v-model="sessionForm.gender" placeholder="Please select gender" >
              <el-option v-for="(item, index) in dynamicProp.gender" :key="index" :label="item" :value="item"></el-option>
            </el-select>
          </el-form-item>
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='user'" label="avatar">
            <el-upload
              class="avatar-uploader"
              :action="uploadUrl"
              :headers="headers"
              :show-file-list="false"
              :on-success="userAvatarHandleAvatarSuccess">
              <img :style='{"border":"1px dashed #999","cursor":"pointer","color":"#999","borderRadius":"6px","textAlign":"center","background":"#f9f9f9","width":"200px","fontSize":"32px","lineHeight":"100px","height":"auto"}' v-if="sessionForm.avatar" :src="baseUrl + sessionForm.avatar" class="avatar">
              <i v-else class="el-icon-plus avatar-uploader-icon"></i>
            </el-upload>
          </el-form-item>
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='user'" label="Phone number" prop="phoneNumber">
            <el-input v-model="sessionForm.phoneNumber" placeholder="Phone number" ></el-input>
          </el-form-item>
          <el-form-item class="balance" :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='user'" label="Balance">
            <div :style='{"flexWrap":"wrap","display":"flex"}'>
				<el-input v-model="sessionForm.money" placeholder="余额" readonly></el-input>
				<div @click="dialogFormVisibleMoney = true" :style='{"border":"0","cursor":"pointer","padding":"0 15px","margin":"0 20px 0 0","color":"#666","display":"inline-block","outline":"none","borderRadius":"4px","background":"radial-gradient(circle, rgba(255,236,157,1) 0%, rgba(255,200,0,1) 100%)","width":"auto","lineHeight":"40px","fontSize":"14px","height":"40px"}'>Click on me to add value</div>
			</div>
		  </el-form-item>
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='merchant'" label="Merchant Name" prop="merchantName">
            <el-input v-model="sessionForm.merchantName" placeholder="Merchant Name" ></el-input>
          </el-form-item>
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='merchant'" label="Merchant account" prop="merchantAccount">
            <el-input v-model="sessionForm.merchantAccount" placeholder="Merchant account" readonly></el-input>
          </el-form-item>
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='merchant'" label="Password" prop="password">
            <el-input type="password" v-model="sessionForm.password" placeholder="Password"></el-input>
          </el-form-item>
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='merchant'" label="gender">
            <el-select v-model="sessionForm.gender" placeholder="Please select gender" >
              <el-option v-for="(item, index) in dynamicProp.gender" :key="index" :label="item" :value="item"></el-option>
            </el-select>
          </el-form-item>
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='merchant'" label="avatar">
            <el-upload
              class="avatar-uploader"
              :action="uploadUrl"
              :headers="headers"
              :show-file-list="false"
              :on-success="merchantAvatarHandleAvatarSuccess">
              <img :style='{"border":"1px dashed #999","cursor":"pointer","color":"#999","borderRadius":"6px","textAlign":"center","background":"#f9f9f9","width":"200px","fontSize":"32px","lineHeight":"100px","height":"auto"}' v-if="sessionForm.avatar" :src="baseUrl + sessionForm.avatar" class="avatar">
              <i v-else class="el-icon-plus avatar-uploader-icon"></i>
            </el-upload>
          </el-form-item>
          <el-form-item :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='merchant'" label="Phone number" prop="phoneNumber">
            <el-input v-model="sessionForm.phoneNumber" placeholder="Phone number" ></el-input>
          </el-form-item>
          <el-form-item class="balance" :style='{"border":"1px solid #dfdfdf","padding":"10px","boxShadow":"1px 2px 3px #eee","margin":"0 0 10px","borderRadius":"8px","background":"linear-gradient(180deg, rgba(254,244,218,1) 0%, rgba(254,244,218,1) 51%, rgba(255,234,178,1) 51%, rgba(255,234,178,1) 100%)"}' v-if="userTableName=='merchant'" label="余额">
            <div :style='{"flexWrap":"wrap","display":"flex"}'>
				<el-input v-model="sessionForm.money" placeholder="余额" readonly></el-input>
				<div @click="dialogFormVisibleMoney = true" :style='{"border":"0","cursor":"pointer","padding":"0 15px","margin":"0 20px 0 0","color":"#666","display":"inline-block","outline":"none","borderRadius":"4px","background":"radial-gradient(circle, rgba(255,236,157,1) 0%, rgba(255,200,0,1) 100%)","width":"auto","lineHeight":"40px","fontSize":"14px","height":"40px"}'>Click on me to add value</div>
			</div>
		  </el-form-item>
          <el-form-item :style='{"padding":"0","margin":"20px 0 20px 0"}'>
            <el-button :style='{"border":"0","cursor":"pointer","padding":"0","boxShadow":"1px 2px 3px #aaa","margin":"0 20px 0 0","color":"#666","outline":"none","borderRadius":"20px","background":"radial-gradient(circle, rgba(255,236,157,1) 0%, rgba(255,200,0,1) 100%)","width":"128px","lineHeight":"40px","fontSize":"14px","height":"40px"}' type="primary" @click="onSubmit('sessionForm')">Update information</el-button>
            <el-button :style='{"border":"1px solid #bbb","cursor":"pointer","padding":"0","boxShadow":"1px 2px 3px #ccc","margin":"0","color":"#999","outline":"none","borderRadius":"20px","background":"#fff","width":"128px","lineHeight":"40px","fontSize":"14px","height":"40px"}' type="danger" @click="logout">Log out</el-button>
          </el-form-item>
        </el-form>
		
        <el-dialog title="User charging value" :visible.sync="dialogFormVisibleMoney" width="726px" center>
          <el-form :model="chongzhiForm">
            <el-form-item label="Recharge value amount" label-width="120px">
              <el-input type="number" v-model="chongzhiForm.money" autocomplete="off" placeholder="Recharge value amount"></el-input>
            </el-form-item>
            <el-form-item label-width="120px">
              <el-radio-group v-model="chongzhiForm.radio">
                <el-radio style="margin-bottom: 30px" label="WeChat Pay">
                  <el-image
                    style="width: 60px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/weixin.png')"
                    fit="fill"></el-image>
                    <span style="display: inline-block;margin-left: 10px">WeChat Pay</span>
                </el-radio>
                <el-radio label="Alipay payment">
                  <el-image
                    style="width: 60px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/zhifubao.png')"
                    fit="fill"></el-image>
                    <span style="display: inline-block;margin-left: 10px">Alipay payment</span>
                </el-radio>
                <el-radio label="中国建设银行payment">
                  <el-image
                    style="width: 120px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/jianshe.png')"
                    fit="fill"></el-image>
                </el-radio>
                <el-radio label="the Agricultural Bank of Chinapayment">
                  <el-image
                    style="width: 126px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/nongye.png')"
                    fit="fill"></el-image>
                </el-radio>
                <el-radio label="中国银行payment">
                  <el-image
                    style="width: 140px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/zhongguo.png')"
                    fit="fill"></el-image>
                </el-radio>
                <el-radio label="交通银行payment">
                  <el-image
                    style="width: 120px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/jiaotong.png')"
                    fit="fill"></el-image>
                </el-radio>
              </el-radio-group>
            </el-form-item>
          </el-form>
          <div slot="footer" class="dialog-footer">
            <el-button @click="dialogFormVisibleMoney = false">Cancel</el-button>
            <el-button type="primary" @click="chongzhi">Confirm charging value</el-button>
          </div>
        </el-dialog>
        <el-dialog title="会员购买" :visible.sync="dialogFormVisibleVip" width="726px" center>
          <el-form :model="chongzhiForm">
            <el-form-item label="会员卡" label-width="120px">
              <el-input readonly autocomplete="off" value="￥199/年"></el-input>
            </el-form-item>
            <el-form-item label-width="120px">
              <el-radio-group v-model="chongzhiForm.radio">
                <el-radio style="margin-bottom: 30px" label="WeChat Pay">
                  <el-image
                    style="width: 60px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/weixin.png')"
                    fit="fill"></el-image>
                    <span style="display: inline-block;margin-left: 10px">WeChat Pay</span>
                </el-radio>
                <el-radio label="Alipay payment">
                  <el-image
                    style="width: 60px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/zhifubao.png')"
                    fit="fill"></el-image>
                    <span style="display: inline-block;margin-left: 10px">Alipay payment</span>
                </el-radio>
                <el-radio label="中国建设银行payment">
                  <el-image
                    style="width: 120px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/jianshe.png')"
                    fit="fill"></el-image>
                </el-radio>
                <el-radio label="the Agricultural Bank of Chinapayment">
                  <el-image
                    style="width: 126px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/nongye.png')"
                    fit="fill"></el-image>
                </el-radio>
                <el-radio label="中国银行payment">
                  <el-image
                    style="width: 140px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/zhongguo.png')"
                    fit="fill"></el-image>
                </el-radio>
                <el-radio label="交通银行payment">
                  <el-image
                    style="width: 120px; height: 60px;vertical-align: middle;"
                    :src="require('@/assets/jiaotong.png')"
                    fit="fill"></el-image>
                </el-radio>
              </el-radio-group>
            </el-form-item>
          </el-form>
          <div slot="footer" class="dialog-footer">
            <el-button @click="dialogFormVisibleVip = false">Cancel</el-button>
            <el-button type="primary" @click="chongzhivip">确认payment</el-button>
          </div>
        </el-dialog>
      </el-tab-pane>
      <el-tab-pane label="My Order"></el-tab-pane>
      <el-tab-pane label="My address" name="MyAddress">
        <router-view></router-view>
      </el-tab-pane>
      <el-tab-pane label="My Collection"></el-tab-pane>
    </el-tabs>
</div>
</template>

<script>
  import config from '@/config/config'
  import Vue from 'vue'
  export default {
    //数据集合
    data() {
      return {
        title: 'Personal Center',
        baseUrl: config.baseUrl,
        sessionForm: {},
        rules: {},
        chongzhiForm: {
          money: '',
          radio: ''
        },
        disabled: false,
        dialogFormVisibleMoney: false,
        dialogFormVisibleVip: false,
        uploadUrl: config.baseUrl + 'file/upload',
        imageUrl: '',
        headers: {Token: localStorage.getItem('Token')},
        userTableName: localStorage.getItem('UserTableName'),
        dynamicProp: {}
      }
    },
    created() {
      if ('user' == this.userTableName) {
        this.$set(this.sessionForm, 'userAccount', null);
      }
      if ('user' == this.userTableName) {
        this.$set(this.sessionForm, 'userName', null);
      }
      if ('user' == this.userTableName) {
        this.$set(this.sessionForm, 'password', null);
      }
      if ('user' == this.userTableName) {
        this.$set(this.sessionForm, 'gender', null);
      }
      if ('user' == this.userTableName) {
        this.$set(this.sessionForm, 'avatar', null);
      }
      if ('user' == this.userTableName) {
        this.$set(this.sessionForm, 'phoneNumber', null);
      }
      if ('user' == this.userTableName) {
        this.$set(this.sessionForm, 'money', null);
      }
      if ('merchant' == this.userTableName) {
        this.$set(this.sessionForm, 'merchantName', null);
      }
      if ('merchant' == this.userTableName) {
        this.$set(this.sessionForm, 'merchantAccount', null);
      }
      if ('merchant' == this.userTableName) {
        this.$set(this.sessionForm, 'password', null);
      }
      if ('merchant' == this.userTableName) {
        this.$set(this.sessionForm, 'gender', null);
      }
      if ('merchant' == this.userTableName) {
        this.$set(this.sessionForm, 'avatar', null);
      }
      if ('merchant' == this.userTableName) {
        this.$set(this.sessionForm, 'phoneNumber', null);
      }
      if ('merchant' == this.userTableName) {
        this.$set(this.sessionForm, 'money', null);
      }

      if ('user' == this.userTableName) {
        this.$set(this.rules, 'userAccount', [{ required: true, message: 'Please enterUser account', trigger: 'blur' }]);
      }
      if ('user' == this.userTableName) {
        this.$set(this.rules, 'userName', [{ required: true, message: 'Please enterUser Name', trigger: 'blur' }]);
      }
      if ('user' == this.userTableName) {
        this.$set(this.rules, 'password', [{ required: true, message: 'Please enter your password', trigger: 'blur' }]);
      }
			if ('user' == this.userTableName) {
        this.$set(this.rules, 'phoneNumber', [{ required: false, validator: this.$validate.isMobile, trigger: 'blur' }]);
      }
			if ('user' == this.userTableName) {
        this.$set(this.rules, 'money', [{ required: false, validator: this.$validate.isNumber, trigger: 'blur' }]);
      }
      if ('merchant' == this.userTableName) {
        this.$set(this.rules, 'merchantName', [{ required: true, message: 'Please enterMerchant Name', trigger: 'blur' }]);
      }
      if ('merchant' == this.userTableName) {
        this.$set(this.rules, 'merchantAccount', [{ required: true, message: 'Please enterMerchant account', trigger: 'blur' }]);
      }
      if ('merchant' == this.userTableName) {
        this.$set(this.rules, 'password', [{ required: true, message: 'Please enter your password', trigger: 'blur' }]);
      }
			if ('merchant' == this.userTableName) {
        this.$set(this.rules, 'phoneNumber', [{ required: false, validator: this.$validate.isMobile, trigger: 'blur' }]);
      }
			if ('merchant' == this.userTableName) {
        this.$set(this.rules, 'money', [{ required: false, validator: this.$validate.isNumber, trigger: 'blur' }]);
      }

      this.init();
      this.getSession();
    },
    //方法集合
    methods: {
      init() {
        if ('user' == this.userTableName) {
          this.dynamicProp.gender = 'male,female'.split(',');
        }
        if ('merchant' == this.userTableName) {
          this.dynamicProp.gender = 'male,female'.split(',');
        }
      },
      getSession() {
        // 将tableName映射到正确的后端路径
        let apiPath = this.userTableName;
        if (this.userTableName === 'yonghu') {
          apiPath = 'user';
        }
        this.$http.get(apiPath + '/session', {emulateJSON: true}).then(res => {
          if (res.data.code == 0) {
            this.sessionForm = res.data.data;
            localStorage.setItem('userid', res.data.data.id);
            if(res.data.data.vip) {
                localStorage.setItem('vip', res.data.data.vip);
            }
            if(res.data.data.avatar) {
                localStorage.setItem('headportrait', res.data.data.avatar);
            } else if(res.data.data.headportrait) {
                localStorage.setItem('headportrait', res.data.data.headportrait);
            }
          }
        });
      },
      onSubmit(formName) {
        this.$refs[formName].validate((valid) => {
          if (valid) {
            // 将tableName映射到正确的后端路径
            let apiPath = this.userTableName;
            if (this.userTableName === 'yonghu') {
              apiPath = 'user';
            }
            this.$http.post(apiPath + '/update', this.sessionForm).then(res => {
              if (res.data.code == 0) {
                this.$message({
                  message: '更新成功',
                  type: 'success',
                  duration: 1500
                });
              }
            });
          } else {
            return false;
          }
        });
      },
      userAvatarHandleAvatarSuccess(res, file) {
        if (res.code == 0) {
          if ('user' == this.userTableName) {
            this.sessionForm.avatar = 'upload/' + res.file;
          }
        }
      },
      merchantAvatarHandleAvatarSuccess(res, file) {
        if (res.code == 0) {
          if ('merchant' == this.userTableName) {
            this.sessionForm.avatar = 'upload/' + res.file;
          }
        }
      },
      chongzhi() {
        if (this.chongzhiForm.money == '') {
          this.$message({
            message: 'Please enterRecharge value amount',
            type: 'error',
            duration: 1500
          });
          return;
        }
        if (this.chongzhiForm.money <= 0) {
          this.$message({
            message: 'Please enter正确的Recharge value amount',
            type: 'error',
            duration: 1500
          });
          return;
        }
        if (this.chongzhiForm.radio == '') {
          this.$message({
            message: '请select充value方式',
            type: 'error',
            duration: 1500
          });
          return;
        }
        this.sessionForm.money = parseInt(this.sessionForm.money) + parseInt(this.chongzhiForm.money);
        // 将tableName映射到正确的后端路径
        let apiPath = this.userTableName;
        if (this.userTableName === 'yonghu') {
          apiPath = 'user';
        }
        this.$http.post(apiPath + '/update', this.sessionForm).then(res => {
          if (res.data.code == 0) {
            this.$message({
              message: 'Value charging successful',
              type: 'success',
              duration: 1500,
              onClose: () => {
                this.dialogFormVisibleMoney = false;
              }
            });
          }
        });
      },
      chongzhivip() {
        this.chongzhiForm.money == 199;
        if (this.chongzhiForm.radio == '') {
          this.$message({
            message: 'Please choose a payment method',
            type: 'error',
            duration: 1500
          });
          return;
        }
        if(this.sessionForm.vip == '是') {
          this.$message({
            message: '您已是我们的尊贵会员。',
            type: 'success',
            duration: 1500
          });
          return;
        }
        
        this.sessionForm.vip = "是"
        // 将tableName映射到正确的后端路径
        let apiPath = this.userTableName;
        if (this.userTableName === 'yonghu') {
          apiPath = 'user';
        }
        this.$http.post(apiPath + '/update', this.sessionForm).then(res => {
          if (res.data.code == 0) {
            this.$message({
              message: '会员Purchase successful',
              type: 'success',
              duration: 1500,
              onClose: () => {
                localStorage.setItem('vip', this.sessionForm.vip);
                this.dialogFormVisibleVip = false;
              }
            });
          }
        });
      },
      handleClick(tab, event) {
        switch(event.target.outerText) {
          case 'Personal Center':
            tab.$router.push('/index/center');
            break;
          case 'My Order':
            tab.$router.push('/index/shop-order/order');
            break;
          case 'My address':
            tab.$router.push('/index/shop-address/list');
            break;
          case 'My Collection':
            localStorage.setItem('storeupType', 1);
            tab.$router.push('/index/storeup');
            break;
        }

        this.title = event.target.outerText;
      },
      logout() {
        localStorage.clear();
        Vue.http.headers.common['Token'] = "";
        this.$router.push('/index/home');
        this.activeIndex = '0'
        localStorage.setItem('keyPath', this.activeIndex)
        this.$forceUpdate()
        this.$message({
            message: 'Logout successful',
            type: 'success',
            duration: 1500,
        });
      }
    }
  }
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
  .center-preview {
  
    .el-tabs {
      & ::v-deep .el-tabs__header {
        .el-tabs__nav-wrap {
          margin: 0;
  
          &::after {
            content: none;
          }
        }
  
        .el-tabs__active-bar {
          display: none !important;
        }
      }
  
      .center-preview-pv {
        .el-date-editor.el-input {
          width: auto;
        }
  
        .balance {
          .el-input {
            width: auto;
          }
        }
      }
    }
  }
  
  .center-preview .el-tabs ::v-deep .el-tabs__header {
	border-radius: 0 12px 0 0;
	padding: 16px 0 0;
	box-shadow: 0px 0px 0px #bbb;
	margin: 0 10px 0 0;
	background: #fff;
	width: 226px;
	border-color: #ffc800;
	border-width: 4px 4px 0 0;
	position: relative;
	float: right;
	border-style: solid dashed;
  }
  
  .center-preview .el-tabs ::v-deep .el-tabs__header .el-tabs__item {
  	padding: 0 10px;
  	margin: 0 12px 8px 12px;
  	color: #333;
  	white-space: nowrap;
  	font-weight: 500;
  	font-size: 14px;
  	line-height: 40px;
  	text-overflow: ellipsis;
  	border-radius: 30px;
  	box-shadow: 1px 2px 1px #bbb;
  	overflow: hidden;
  	background: linear-gradient(180deg, rgba(254,232,139,1) 0%, rgba(255,244,196,1) 51%, rgba(252,226,69,1) 51%, rgba(252,226,69,1) 100%);
  	position: relative;
  	text-align: center;
  	height: 40px;
  }
  
  .center-preview .el-tabs ::v-deep .el-tabs__header .el-tabs__item:hover {
  	border-radius: 10px;
  	padding: 0 10px;
  	box-shadow: 1px 2px 1px #bbb;
  	margin: 0 12px 8px 12px;
  	color: #333;
  	background: linear-gradient(180deg, rgba(254,218,139,1) 0%, rgba(255,239,196,1) 51%, rgba(252,202,69,1) 51%, rgba(252,202,69,1) 100%);
  	font-weight: 500;
  	font-size: 14px;
  	line-height: 40px;
  	position: relative;
  	text-align: center;
  	height: 40px;
  }
  
  .center-preview .el-tabs ::v-deep .el-tabs__header .el-tabs__item.is-active {
  	border-radius: 10px;
  	padding: 0 10px;
  	box-shadow: 1px 2px 1px #bbb;
  	margin: 0 12px 8px 12px;
  	color: #333;
  	background: linear-gradient(180deg, rgba(254,218,139,1) 0%, rgba(255,239,196,1) 51%, rgba(252,202,69,1) 51%, rgba(252,202,69,1) 100%);
  	font-weight: 500;
  	font-size: 14px;
  	line-height: 40px;
  	position: relative;
  	text-align: center;
  	height: 40px;
  }
  
  .center-preview .el-tabs ::v-deep .el-tabs__content .el-tab-pane {
  	padding: 0 0 0 10px;
  	background: none;
  	width: 860px;
  	float: left;
  }
  
  .center-preview-pv .el-form-item ::v-deep .el-form-item__label {
  	padding: 0 10px 0 0;
  	color: #666;
  	font-weight: 500;
  	width: 80px;
  	font-size: 14px;
  	line-height: 40px;
  	text-align: right;
  }
  
  .center-preview-pv .el-form-item .el-form-item__content {
    margin-left: 80px;
  }
  
  .center-preview-pv .el-input ::v-deep .el-input__inner {
  	border: 1px solid #ccc;
  	border-radius: 4px;
  	padding: 0 12px;
  	outline: none;
  	color: #999;
  	background: #f9f9f9;
  	width: 400px;
  	font-size: 14px;
  	height: 40px;
  }
  
  .center-preview-pv .el-select ::v-deep .el-input__inner {
  	border: 1px solid #ccc;
  	border-radius: 4px;
  	padding: 0 12px;
  	outline: none;
  	color: #999;
  	background: #f9f9f9;
  	width: 400px;
  	font-size: 14px;
  	height: 40px;
  }
  
  .center-preview-pv .el-date-editor ::v-deep .el-input__inner {
  	border: 1px solid #ccc;
  	border-radius: 4px;
  	padding: 0 10px 0 30px;
  	outline: none;
  	color: #999;
  	background: #f9f9f9;
  	width: 200px;
  	font-size: 14px;
  	height: 40px;
  }
  
  .center-preview-pv ::v-deep .avatar-uploader-icon {
  	border: 1px dashed #999;
  	cursor: pointer;
  	border-radius: 6px;
  	color: #999;
  	background: #f9f9f9;
  	width: 200px;
  	font-size: 32px;
  	line-height: 100px;
  	text-align: center;
  	height: auto;
  }
  
  .center-preview-pv .el-form-item.balance ::v-deep .el-input__inner {
  	border: 1px solid #ccc;
  	border-radius: 4px;
  	padding: 0 12px;
  	outline: none;
  	margin: 0 8px 0 0;
  	color: #999;
  	background: #f9f9f9;
  	display: inline-block;
  	width: 200px;
  	font-size: 14px;
  	height: 40px;
  }
</style>
