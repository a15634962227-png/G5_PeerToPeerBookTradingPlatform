<template>
<div>
	<div class="container" :style='{"minHeight":"100vh","alignItems":"center","background":"url(http://codegen.caihongy.cn/20221117/4028956d321c4de892a3b7bc9df13600.jpg) no-repeat","display":"flex","width":"100%","backgroundSize":"cover","backgroundPosition":"center center","backgroundRepeat":"no-repeat","justifyContent":"center"}'>
		<el-form ref="loginForm" :model="loginForm" :style='{"padding":"40px 40px 60px 80px","boxShadow":"inset 0px 0px 90px 0px #f8ebd5,0 2px 6px #9c7c45","margin":"20px 0 0","borderColor":"#ffa100","borderRadius":"20% 40%","background":"url() no-repeat center bottom,#fff","borderWidth":"4px","width":"800px","borderStyle":"solid double solid double","height":"auto"}' :rules="rules">
			<div v-if="true" :style='{"width":"100%","margin":"0 0 10px 0","fontSize":"24px","color":"#ffa100","textAlign":"center","fontWeight":"bold"}'>User / Login</div>
			<div v-if="true" :style='{"width":"100%","margin":"0 0 30px 0","fontSize":"24px","color":"#ffa100","textAlign":"center","fontWeight":"bold"}'>P2P Book Trading Platform Login</div>
			<el-form-item v-if="loginType==1" class="list-item" :style='{"width":"80%","margin":"0 auto 24px"}' prop="username">
				<div v-if="false" :style='{"width":"64px","lineHeight":"40px","fontSize":"14px","color":"#ffa100"}'>Account：</div>
				<input :style='{"border":"1px solid #eacb96","padding":"0 10px","boxShadow":"0px 2px 0px #eacb96","color":"#999","borderRadius":"8px","background":"-webkit-linear-gradient(top,#fff,#f8ecd8)","width":"100%","fontSize":"14px","height":"44px"}' v-model="loginForm.username" placeholder="Please enter username">
			</el-form-item>
			<el-form-item v-if="loginType==1" class="list-item" :style='{"width":"80%","margin":"0 auto 24px"}' prop="password">
				<div v-if="false" :style='{"width":"64px","lineHeight":"40px","fontSize":"14px","color":"#ffa100"}'>Password：</div>
				<input :style='{"border":"1px solid #eacb96","padding":"0 10px","boxShadow":"0px 2px 0px #eacb96","color":"#999","borderRadius":"8px","background":"-webkit-linear-gradient(top,#fff,#f8ecd8)","width":"100%","fontSize":"14px","height":"44px"}' v-model="loginForm.password" placeholder="Please enter password" type="password">
			</el-form-item>
			<el-form-item v-if="roles.length>1" class="list-type" :style='{"width":"80%","margin":"20px auto"}' prop="role">
				<el-radio v-model="loginForm.tableName" :label="item.tableName" v-for="(item, index) in roles" :key="index" @change.native="getCurrentRow(item)">{{item.roleName}}</el-radio>
			</el-form-item>
			<el-form-item :style='{"width":"80%","margin":"20px auto"}'>
				<el-button v-if="loginType==1" :style='{"border":"0","cursor":"pointer","padding":"0px","boxShadow":"1px 2px 3px #aaa","margin":"0 5px","outline":"none","color":"#666","borderRadius":"20px","background":"radial-gradient(circle, rgba(255,236,157,1) 0%, rgba(255,200,0,1) 100%)","width":"128px","fontSize":"14px","height":"40px"}' @click="submitForm('loginForm')">Login</el-button>
				<el-button v-if="loginType==1" :style='{"border":"1px solid #bbb","cursor":"pointer","padding":"0px","boxShadow":"1px 2px 3px #ccc","margin":"0 5px","outline":"none","color":"#999","borderRadius":"20px","background":"#fff","width":"128px","fontSize":"14px","height":"40px"}' @click="resetForm('loginForm')">Reset</el-button>
                <el-upload v-if="loginType==2" :action="baseUrl + 'file/upload'" :show-file-list="false" :on-success="faceLogin">
                    <el-button :style='{"border":"0","cursor":"pointer","padding":"0px","boxShadow":"1px 2px 3px #aaa","margin":"0 5px","outline":"none","color":"#666","borderRadius":"20px","background":"radial-gradient(circle, rgba(255,236,157,1) 0%, rgba(255,200,0,1) 100%)","width":"128px","fontSize":"14px","height":"40px"}'>Face Recognition Login</el-button>
                </el-upload>
			</el-form-item>
			<div :style='{"width":"80%","margin":"20px auto"}'>
			<router-link :style='{"cursor":"pointer","margin":"0 5px","fontSize":"14px","textDecoration":"none","color":"#ffa100"}' :to="{path: '/register', query: {role: item.tableName,pageFlag:'register'}}" v-if="item.hasFrontRegister=='Yes'" v-for="(item, index) in roles" :key="index">Register {{item.roleName}}</router-link>
			</div>
		</el-form>
    </div>
</div>
</template>

<script>

export default {
	//数据集合
	data() {
		return {
            baseUrl: this.$config.baseUrl,
            loginType: 1,
			roleMenus: [{"backMenu":[{"child":[{"appFrontIcon":"cuIcon-attentionfavor","buttons":["Add","View","Edit","Delete"],"menu":"User","menuJump":"List","tableName":"user"}],"menu":"User Management"},{"child":[{"appFrontIcon":"cuIcon-full","buttons":["Add","View","Edit","Delete"],"menu":"Merchant","menuJump":"List","tableName":"merchant"}],"menu":"Merchant Management"},{"child":[{"appFrontIcon":"cuIcon-goods","buttons":["Add","View","Edit","Delete"],"menu":"Book Category","menuJump":"List","tableName":"bookcategory"}],"menu":"Category Management"},{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["View","Edit","Delete"],"menu":"Second-hand Books","menuJump":"List","tableName":"secondhandbook"}],"menu":"Book Management"},{"child":[{"appFrontIcon":"cuIcon-camera","buttons":["View","Edit"],"menu":"About Us","tableName":"aboutus"},{"appFrontIcon":"cuIcon-goodsnew","buttons":["View","Edit"],"menu":"System Introduction","tableName":"systemintro"},{"appFrontIcon":"cuIcon-phone","buttons":["View","Edit","Delete"],"menu":"Banner Management","tableName":"config"},{"appFrontIcon":"cuIcon-news","buttons":["Add","View","Edit","Delete"],"menu":"Announcements","tableName":"news"}],"menu":"System Management"},{"child":[{"appFrontIcon":"cuIcon-send","buttons":["View","Edit","Delete"],"menu":"Completed Orders","tableName":"orders/Completed"},{"appFrontIcon":"cuIcon-camera","buttons":["View","Edit","Delete"],"menu":"Cancelled Orders","tableName":"orders/Cancelled"},{"appFrontIcon":"cuIcon-phone","buttons":["View","Edit","Delete"],"menu":"Refunded Orders","tableName":"orders/Refunded"},{"appFrontIcon":"cuIcon-copy","buttons":["View","Edit","Delete"],"menu":"Unpaid Orders","tableName":"orders/Unpaid"},{"appFrontIcon":"cuIcon-rank","buttons":["View","Edit","Delete"],"menu":"Shipped Orders","tableName":"orders/Shipped"},{"appFrontIcon":"cuIcon-vipcard","buttons":["View","Edit","Delete"],"menu":"Paid Orders","tableName":"orders/Paid"}],"menu":"Order Management"}],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["View"],"menu":"Second-hand Book List","menuJump":"List","tableName":"secondhandbook"}],"menu":"Second-hand Book Module"}],"hasBackLogin":"Yes","hasBackRegister":"No","hasFrontLogin":"No","hasFrontRegister":"No","roleName":"Administrator","tableName":"users"},{"backMenu":[],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["View"],"menu":"Second-hand Book List","menuJump":"List","tableName":"secondhandbook"}],"menu":"Second-hand Book Module"}],"hasBackLogin":"Yes","hasBackRegister":"No","hasFrontLogin":"Yes","hasFrontRegister":"Yes","roleName":"User","tableName":"user"},{"backMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["Add","View","Edit","Delete","View Comments"],"menu":"Second-hand Books","menuJump":"List","tableName":"secondhandbook"}],"menu":"Book Management"},{"child":[{"appFrontIcon":"cuIcon-send","buttons":["View","Edit","Delete"],"menu":"Completed Orders","tableName":"orders/Completed"},{"appFrontIcon":"cuIcon-camera","buttons":["View","Edit","Delete"],"menu":"Cancelled Orders","tableName":"orders/Cancelled"},{"appFrontIcon":"cuIcon-phone","buttons":["View","Edit","Delete"],"menu":"Refunded Orders","tableName":"orders/Refunded"},{"appFrontIcon":"cuIcon-copy","buttons":["View","Edit","Delete"],"menu":"Unpaid Orders","tableName":"orders/Unpaid"},{"appFrontIcon":"cuIcon-rank","buttons":["View","Edit","Delete"],"menu":"Shipped Orders","tableName":"orders/Shipped"},{"appFrontIcon":"cuIcon-vipcard","buttons":["View","Edit","Delete","Ship"],"menu":"Paid Orders","tableName":"orders/Paid"}],"menu":"Order Management"}],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["View"],"menu":"Second-hand Book List","menuJump":"List","tableName":"secondhandbook"}],"menu":"Second-hand Book Module"}],"hasBackLogin":"Yes","hasBackRegister":"Yes","hasFrontLogin":"No","hasFrontRegister":"No","roleName":"Merchant","tableName":"merchant"}],
			loginForm: {
				username: '',
				password: '',
				tableName: '',
				code: '',
			},
			role: '',
            roles: [],
			rules: {
				username: [
					{ required: true, message: 'Please enter username', trigger: 'blur' }
				],
				password: [
					{ required: true, message: 'Please enter password', trigger: 'blur' }
				]
			},
			codes: [{
				num: 1,
				color: '#000',
				rotate: '10deg',
				size: '16px'
			}, {
				num: 2,
				color: '#000',
				rotate: '10deg',
				size: '16px'
			}, {
				num: 3,
				color: '#000',
				rotate: '10deg',
				size: '16px'
			}, {
				num: 4,
				color: '#000',
				rotate: '10deg',
				size: '16px'
			}]
		}
	},
	created() {
        for(let item in this.roleMenus) {
            if(this.roleMenus[item].hasFrontLogin=='Yes') {
                this.roles.push(this.roleMenus[item]);
            }
        }
	},
	mounted() {
	},
    //方法集合
    methods: {
		randomString() {
			var len = 4;
			var chars = [
			  'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k',
			  'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v',
			  'w', 'x', 'y', 'z', 'A', 'B', 'C', 'D', 'E', 'F', 'G',
			  'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R',
			  'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', '0', '1', '2',
			  '3', '4', '5', '6', '7', '8', '9'
			]
			var colors = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f']
			var sizes = ['14', '15', '16', '17', '18']
			
			var output = []
			for (var i = 0; i < len; i++) {
			  // 随机验证码
			  var key = Math.floor(Math.random() * chars.length)
			  this.codes[i].num = chars[key]
			  // 随机验证码颜色
			  var code = '#'
			  for (var j = 0; j < 6; j++) {
			    var key = Math.floor(Math.random() * colors.length)
			    code += colors[key]
			  }
			  this.codes[i].color = code
			  // 随机验证码方向
			  var rotate = Math.floor(Math.random() * 45)
			  var plus = Math.floor(Math.random() * 2)
			  if (plus == 1) rotate = '-' + rotate
			  this.codes[i].rotate = 'rotate(' + rotate + 'deg)'
			  // 随机验证码字体大小
			  var size = Math.floor(Math.random() * sizes.length)
			  this.codes[i].size = sizes[size] + 'px'
			}
		},
      getCurrentRow(row) {
        this.role = row.roleName;
      },
      submitForm(formName) {
        if (this.roles.length!=1) {
            if (!this.role) {
                this.$message.error("Please select the login user type");
                return false;
            }
        } else {
            this.role = this.roles[0].roleName;
            this.loginForm.tableName = this.roles[0].tableName;
        }
        this.$refs[formName].validate((valid) => {
          if (valid) {
            // 将tableName映射到正确的后端路径
            let apiPath = this.loginForm.tableName;
            if (this.loginForm.tableName === 'yonghu') {
              apiPath = 'user';
            }
            this.$http.get(`${apiPath}/login`, {params: this.loginForm}).then(res => {
              if (res.data.code === 0) {
                localStorage.setItem('Token', res.data.token);
                localStorage.setItem('UserTableName', this.loginForm.tableName);
                localStorage.setItem('username', this.loginForm.username);
                localStorage.setItem('adminName', this.loginForm.username);
                localStorage.setItem('sessionTable', this.loginForm.tableName);
                localStorage.setItem('role', this.role);
                localStorage.setItem('keyPath', this.$config.indexNav.length+2);
                this.$router.push('/index/center');
                this.$message({
                  message: 'Login successful',
                  type: 'success',
                  duration: 1500,
                });
              } else {
                this.$message.error(res.data.msg);
              }
            });
          } else {
            return false;
          }
        });
      },
      resetForm(formName) {
        this.$refs[formName].resetFields();
      }
    }
  }
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.container {
		position: relative;
		background: url(http://codegen.caihongy.cn/20221117/4028956d321c4de892a3b7bc9df13600.jpg) no-repeat;
		
		.el-form-item {
		  & ::v-deep .el-form-item__content {
		    width: 100%;
		  }
		}
		
		.list-item ::v-deep .el-input .el-input__inner {
			border: 1px solid #eacb96;
			border-radius: 8px;
			padding: 0 10px;
			box-shadow: 0px 2px 0px #eacb96;
			color: #999;
			background: -webkit-linear-gradient(top,#fff,#f8ecd8);
			width: 100%;
			font-size: 14px;
			height: 44px;
		}
		
		.list-code ::v-deep .el-input .el-input__inner {
			border: 1px solid #eacb96;
			border-radius: 8px;
			padding: 0 10px;
			box-shadow: 0px 2px 0px #eacb96;
			outline: none;
			color: #999;
			background: -webkit-linear-gradient(top,#fff,#f8ecd8);
			display: inline-block;
			vertical-align: middle;
			width: calc(100% - 160px);
			font-size: 14px;
			height: 44px;
		}
		
		.list-type ::v-deep .el-radio__input .el-radio__inner {
			background: rgba(53, 53, 53, 0);
			border-color: #666666;
		}
		.list-type ::v-deep .el-radio__input.is-checked .el-radio__inner {
			background: #ffa100;
			border-color: #fd8a25;
		}
		.list-type ::v-deep .el-radio__label {
			color: #666666;
			font-size: 14px;
		}
		.list-type ::v-deep .el-radio__input.is-checked+.el-radio__label {
			color: #ffa100;
			font-size: 14px;
		}
	}
</style>
