<template>
	<div>

	<div class="container" :style='{"minHeight":"100vh","alignItems":"center","background":"url(http://codegen.caihongy.cn/20221117/4028956d321c4de892a3b7bc9df13600.jpg) no-repeat","display":"flex","width":"100%","backgroundSize":"cover","backgroundPosition":"center center","backgroundRepeat":"no-repeat","justifyContent":"center"}'>
		<el-form class='rgs-form' v-if="pageFlag=='register' || !pageFlag" :style='{"padding":"30px 100px 80px 80px","boxShadow":"inset 0px 0px 90px 0px #f8ebd5,0 2px 6px #9c7c45","margin":"0","borderColor":"#ffa100","borderRadius":"20% 40%","background":"url() no-repeat center bottom,#fff","borderWidth":"4px","width":"auto","minWidth":"800px","borderStyle":"solid double solid double","height":"auto"}' ref="registerForm" :model="registerForm" :rules="rules">
			<div v-if="true" :style='{"width":"100%","margin":"0 0 10px 0","fontSize":"20px","color":"#ffa100","textAlign":"center","fontWeight":"bold"}'>User / Register</div>
			<div v-if="true" :style='{"width":"100%","margin":"0 0 24px 0","fontSize":"20px","color":"#ffa100","textAlign":"center","fontWeight":"bold"}'>P2P Book Trading Platform Register</div>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='yonghu'" prop="yonghuzhanghao">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>用户账号：</div>
				<el-input v-model="registerForm.yonghuzhanghao"  placeholder="Please enter user account" />
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='yonghu'" prop="yonghuxingming">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>用户姓名：</div>
				<el-input v-model="registerForm.yonghuxingming"  placeholder="Please enter user name" />
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='yonghu'" prop="mima">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>密码：</div>
				<el-input v-model="registerForm.mima" type="password" placeholder="Please enter password" />
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='yonghu'" prop="mima">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>Confirm Password：</div>
				<el-input v-model="registerForm.mima2" type="password" placeholder="Please confirm password" />
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='yonghu'" prop="xingbie">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>gender：</div>
                <el-select v-model="registerForm.xingbie" placeholder="Please select gender" >
                  <el-option
                      v-for="(item,index) in yonghuxingbieOptions"
                      :key="index"
                      :label="item"
                      :value="item">
                  </el-option>
                </el-select>
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='yonghu'" prop="touxiang">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>avatar：</div>
                <file-upload
					tip="Click to upload avatar"
					action="file/upload"
					:limit="1"
					:multiple="true"
					:fileUrls="registerForm.touxiang?registerForm.touxiang:''"
					@change="yonghutouxiangUploadChange"
				></file-upload>
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='yonghu'" prop="dianhuahaoma">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>Phone number：</div>
				<el-input v-model="registerForm.dianhuahaoma"  placeholder="Please enter your phone number" />
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='shangjia'" prop="shangjiaxingming">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>Merchant Name：</div>
				<el-input v-model="registerForm.shangjiaxingming"  placeholder="Please enterMerchant Name" />
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='shangjia'" prop="shangjiazhanghao">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>Merchant account：</div>
				<el-input v-model="registerForm.shangjiazhanghao"  placeholder="Please enterMerchant account" />
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='shangjia'" prop="mima">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>密码：</div>
				<el-input v-model="registerForm.mima" type="password" placeholder="Please enter password" />
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='shangjia'" prop="mima">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>Confirm 密码：</div>
				<el-input v-model="registerForm.mima2" type="password" placeholder="Please confirm password" />
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='shangjia'" prop="xingbie">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>gender：</div>
                <el-select v-model="registerForm.xingbie" placeholder="Please select gender" >
                  <el-option
                      v-for="(item,index) in shangjiaxingbieOptions"
                      :key="index"
                      :label="item"
                      :value="item">
                  </el-option>
                </el-select>
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='shangjia'" prop="touxiang">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>avatar：</div>
                <file-upload
					tip="Click to upload avatar"
					action="file/upload"
					:limit="1"
					:multiple="true"
					:fileUrls="registerForm.touxiang?registerForm.touxiang:''"
					@change="shangjiatouxiangUploadChange"
				></file-upload>
			</el-form-item>
			<el-form-item :style='{"width":"80%","padding":"0","margin":"0px auto 24px","height":"auto"}' v-if="tableName=='shangjia'" prop="dianhuahaoma">
				<div v-if="false" :style='{"width":"64px","lineHeight":"44px","fontSize":"14px","color":"rgba(64, 158, 255, 1)"}'>Phone number：</div>
				<el-input v-model="registerForm.dianhuahaoma"  placeholder="Please enter your phone number" />
			</el-form-item>
			<el-button :style='{"border":"0","cursor":"pointer","padding":"0px","boxShadow":"1px 2px 3px #aaa","margin":"12px 16px 5px 236px","color":"#666","display":"inline-block","outline":"none","borderRadius":"20px","background":"radial-gradient(circle, rgba(255,236,157,1) 0%, rgba(255,200,0,1) 100%)","width":"128px","fontSize":"16px","height":"40px"}' type="primary" @click="submitForm('registerForm')">Register</el-button>
			<el-button :style='{"border":"1px solid #bbb","cursor":"pointer","padding":"0px","boxShadow":"1px 2px 3px #ccc","margin":"12px auto 5px","color":"#999","display":"inline-block","outline":"none","borderRadius":"20px","background":"#fff","width":"128px","fontSize":"16px","height":"40px"}' @click="resetForm('registerForm')">reset</el-button>
			<router-link :style='{"cursor":"pointer","padding":"0 10%","color":"#ffa100","display":"inline-block","width":"100%","lineHeight":"1","fontSize":"12px","textDecoration":"none"}' to="/login">Already have an account? Login here</router-link>
		</el-form>
    </div>
  </div>
</div>
</template>

<script>

export default {
    //数据集合
    data() {
		return {
            pageFlag : '',
			tableName: '',
			registerForm: {
                // 用户字段
                yonghuzhanghao: '',
                yonghuxingming: '',
                mima: '',
                mima2: '',
                xingbie: '',
                touxiang: '',
                dianhuahaoma: '',
                // 商家字段
                shangjiaxingming: '',
                shangjiazhanghao: '',
            },
			rules: {},
            yonghuxingbieOptions: [],
            shangjiaxingbieOptions: [],
		}
    },
	mounted() {
	},
    created() {
      this.pageFlag = this.$route.query.pageFlag || 'register';
      let role = this.$route.query.role || 'yonghu';
      // 映射role参数：user -> yonghu
      if (role === 'user') {
        this.tableName = 'yonghu';
      } else {
        this.tableName = role;
      }
      if ('yonghu' == this.tableName) {
        this.rules.yonghuzhanghao = [{ required: true, message: 'Please enter user account', trigger: 'blur' }];
      }
      if ('yonghu' == this.tableName) {
        this.rules.yonghuxingming = [{ required: true, message: 'Please enter user name', trigger: 'blur' }];
      }
      if ('yonghu' == this.tableName) {
        this.rules.mima = [{ required: true, message: 'Please enter password', trigger: 'blur' }];
      }
        this.yonghuxingbieOptions = "male,female".split(',');
      if ('yonghu' == this.tableName) {
        this.rules.dianhuahaoma = [{ required: true, validator: this.$validate.isMobile, trigger: 'blur' }];
      }
      if ('yonghu' == this.tableName) {
        this.rules.money = [{ required: true, validator: this.$validate.isNumber, trigger: 'blur' }];
      }
      if ('shangjia' == this.tableName) {
        this.rules.shangjiaxingming = [{ required: true, message: 'Please enterMerchant Name', trigger: 'blur' }];
      }
      if ('shangjia' == this.tableName) {
        this.rules.shangjiazhanghao = [{ required: true, message: 'Please enterMerchant account', trigger: 'blur' }];
      }
      if ('shangjia' == this.tableName) {
        this.rules.mima = [{ required: true, message: 'Please enter password', trigger: 'blur' }];
      }
        this.shangjiaxingbieOptions = "male,female".split(',');
      if ('shangjia' == this.tableName) {
        this.rules.dianhuahaoma = [{ required: true, validator: this.$validate.isMobile, trigger: 'blur' }];
      }
      if ('shangjia' == this.tableName) {
        this.rules.money = [{ required: true, validator: this.$validate.isNumber, trigger: 'blur' }];
      }
    },
    //方法集合
    methods: {
      // 获取uuid
      getUUID () {
        return new Date().getTime();
      },
        // 下二随
      yonghutouxiangUploadChange(fileUrls) {
          this.registerForm.touxiang = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
      },
      shangjiatouxiangUploadChange(fileUrls) {
          this.registerForm.touxiang = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
      },

        // 多级联动参数


      submitForm(formName) {
        this.$refs[formName].validate((valid) => {
          if (valid) {
            // 将tableName映射到正确的后端路径
            let apiPath = this.tableName;
            if (this.tableName === 'yonghu') {
              apiPath = 'user';
            }
            var url = apiPath + "/register";
               if(`yonghu` == this.tableName && this.registerForm.mima!=this.registerForm.mima2) {
                this.$message.error(`Password confirmation does not match`);
                return
               }
               if(`shangjia` == this.tableName && this.registerForm.mima!=this.registerForm.mima2) {
                this.$message.error(`Password confirmation does not match`);
                return
               }
            // 字段名映射：前端中文拼音 -> 后端英文
            let submitData = { ...this.registerForm };
            if (this.tableName === 'yonghu') {
              submitData = {
                userAccount: this.registerForm.yonghuzhanghao,
                userName: this.registerForm.yonghuxingming,
                password: this.registerForm.mima,
                gender: this.registerForm.xingbie,
                avatar: this.registerForm.touxiang,
                phoneNumber: this.registerForm.dianhuahaoma
              };
            }

            this.$http.post(url, submitData).then(res => {
              if (res.data.code === 0) {
                this.$message({
                  message: 'registered successfully',
                  type: 'success',
                  duration: 1500,
                  onClose: () => {
                    this.$router.push('/login');
                  }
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

		.el-date-editor.el-input {
			width: 100%;
		}
		
		.rgs-form .el-input ::v-deep .el-input__inner {
						border: 1px solid #eacb96;
						border-radius: 8px;
						padding: 0 10px;
						box-shadow: 0px 2px 0px #eacb96;
						outline: none;
						color: #999;
						background: -webkit-linear-gradient(top,#fff,#f8ecd8);
						width: 100%;
						font-size: 14px;
						height: 40px;
					}
		
		.rgs-form .el-select ::v-deep .el-input__inner {
						border: 1px solid #eacb96;
						border-radius: 8px;
						padding: 0 10px;
						box-shadow: 0px 2px 0px #eacb96;
						outline: none;
						color: #999;
						background: -webkit-linear-gradient(top,#fff,#f8ecd8);
						width: 288px;
						font-size: 14px;
						height: 40px;
					}
		
		.rgs-form .el-date-editor ::v-deep .el-input__inner {
						border: 1px solid #eacb96;
						border-radius: 8px;
						padding: 0 10px 0 30px;
						box-shadow: 0px 2px 0px #eacb96;
						outline: none;
						color: #999;
						background: -webkit-linear-gradient(top,#fff,#f8ecd8);
						width: 288px;
						font-size: 14px;
						height: 40px;
					}
		
		.rgs-form .el-date-editor ::v-deep .el-input__inner {
						border: 1px solid #eacb96;
						border-radius: 8px;
						padding: 0 10px 0 30px;
						box-shadow: 0px 2px 0px #eacb96;
						outline: none;
						color: #999;
						background: -webkit-linear-gradient(top,#fff,#f8ecd8);
						width: 288px;
						font-size: 14px;
						height: 40px;
					}
		
		.rgs-form ::v-deep .el-upload--picture-card {
			background: transparent;
			border: 0;
			border-radius: 0;
			width: auto;
			height: auto;
			line-height: initial;
			vertical-align: middle;
		}
		
		.rgs-form ::v-deep .upload .upload-img {
		  		  border: 1px dashed #edbe6d;
		  		  cursor: pointer;
		  		  border-radius: 8px;
		  		  color: #ffa100;
		  		  background: -webkit-linear-gradient(top,#fff,#f8ecd8);
		  		  width: 160px;
		  		  font-size: 32px;
		  		  line-height: 120px;
		  		  text-align: center;
		  		  height: 120px;
		  		}
		
		.rgs-form ::v-deep .el-upload-list .el-upload-list__item {
		  		  border: 1px dashed #edbe6d;
		  		  cursor: pointer;
		  		  border-radius: 8px;
		  		  color: #ffa100;
		  		  background: -webkit-linear-gradient(top,#fff,#f8ecd8);
		  		  width: 160px;
		  		  font-size: 32px;
		  		  line-height: 120px;
		  		  text-align: center;
		  		  height: 120px;
		  		}
		
		.rgs-form ::v-deep .el-upload .el-icon-plus {
		  		  border: 1px dashed #edbe6d;
		  		  cursor: pointer;
		  		  border-radius: 8px;
		  		  color: #ffa100;
		  		  background: -webkit-linear-gradient(top,#fff,#f8ecd8);
		  		  width: 160px;
		  		  font-size: 32px;
		  		  line-height: 120px;
		  		  text-align: center;
		  		  height: 120px;
		  		}
	}
</style>
