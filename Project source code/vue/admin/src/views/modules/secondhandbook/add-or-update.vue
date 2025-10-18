<template>
	<div class="addEdit-block" style="width: 100%;">
		<el-form
			:style='{"borderRadius":"6px","width":"93%","padding":"30px"}'
			class="add-update-preview"
			ref="ruleForm"
			:model="ruleForm"
			:rules="rules"
			label-width="140px"
		>
			<template >
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="input" v-if="type!='info'" label="Book Number" prop="bookNumber">
					<el-input v-model="ruleForm.bookNumber" placeholder="Book Number" readonly></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="input" v-else-if="ruleForm.bookNumber" label="Book Number" prop="bookNumber">
					<el-input v-model="ruleForm.bookNumber" placeholder="Book Number" readonly></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="input" v-if="type!='info'"  label="Book Name" prop="bookTitle">
					<el-input v-model="ruleForm.bookTitle" placeholder="Book Name" clearable  :readonly="ro.bookTitle"></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' v-else class="input" label="Book Name" prop="bookTitle">
					<el-input v-model="ruleForm.bookTitle" placeholder="Book Name" readonly></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="upload" v-if="type!='info' && !ro.bookCover" label="Book Cover" prop="bookCover">
					<file-upload
						tip="Click to upload book cover"
						action="file/upload"
						:limit="3"
						:multiple="true"
						:fileUrls="ruleForm.bookCover?ruleForm.bookCover:''"
						@change="bookCoverUploadChange"
					></file-upload>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="upload" v-else-if="ruleForm.bookCover" label="Book Cover" prop="bookCover">
					<img v-if="ruleForm.bookCover.substring(0,4)=='http'" class="upload-img" style="margin-right:20px;" v-bind:key="index" :src="ruleForm.bookCover.split(',')[0]" width="100" height="100">
					<img v-else class="upload-img" style="margin-right:20px;" v-bind:key="index" v-for="(item,index) in ruleForm.bookCover.split(',')" :src="$base.url+item" width="100" height="100">
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="input" v-if="type!='info'"  label="Book author" prop="bookAuthor">
					<el-input v-model="ruleForm.bookAuthor" placeholder="Book author" clearable  :readonly="ro.bookAuthor"></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' v-else class="input" label="Book author" prop="bookAuthor">
					<el-input v-model="ruleForm.bookAuthor" placeholder="Book author" readonly></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="select" v-if="type!='info'"  label="Book Classification" prop="bookCategory">
					<el-select :disabled="ro.bookCategory" v-model="ruleForm.bookCategory" placeholder="Please select the book category" >
						<el-option
							v-for="(item,index) in bookCategoryOptions"
							v-bind:key="index"
							:label="item"
							:value="item">
						</el-option>
					</el-select>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' v-else class="input" label="Book Classification" prop="bookCategory">
					<el-input v-model="ruleForm.bookCategory"
						placeholder="Book Classification" readonly></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="select" v-if="type!='info'"  label="degree of newness" prop="bookCondition">
					<el-select :disabled="ro.bookCondition" v-model="ruleForm.bookCondition" placeholder="Please selectdegree of newness" >
						<el-option
							v-for="(item,index) in bookConditionOptions"
							v-bind:key="index"
							:label="item"
							:value="item">
						</el-option>
					</el-select>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' v-else class="input" label="degree of newness" prop="bookCondition">
					<el-input v-model="ruleForm.bookCondition"
						placeholder="degree of newness" readonly></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="input" v-if="type!='info'"  label="publishing house" prop="publisher">
					<el-input v-model="ruleForm.publisher" placeholder="publishing house" clearable  :readonly="ro.publisher"></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' v-else class="input" label="publishing house" prop="publisher">
					<el-input v-model="ruleForm.publisher" placeholder="publishing house" readonly></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="date" v-if="type!='info'" label="Merchant account" prop="listingDate">
					<el-date-picker
						format="yyyy.MM.dd"
						value-format="yyyy-MM-dd"
						v-model="ruleForm.listingDate" 
						type="date"
						:readonly="ro.listingDate"
						placeholder="Merchant account"
					></el-date-picker> 
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="input" v-else-if="ruleForm.listingDate" label="Merchant account" prop="listingDate">
					<el-input v-model="ruleForm.listingDate" placeholder="Merchant account" readonly></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="input" v-if="type!='info'"  label="Merchant account" prop="merchantAccount">
					<el-input v-model="ruleForm.merchantAccount" placeholder="Merchant account" clearable  :readonly="ro.merchantAccount"></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' v-else class="input" label="Merchant account" prop="merchantAccount">
					<el-input v-model="ruleForm.merchantAccount" placeholder="Merchant account" readonly></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="input" v-if="type!='info'"  label="Merchant Name" prop="merchantName">
					<el-input v-model="ruleForm.merchantName" placeholder="Merchant Name" clearable  :readonly="ro.merchantName"></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' v-else class="input" label="Merchant Name" prop="merchantName">
					<el-input v-model="ruleForm.merchantName" placeholder="Merchant Name" readonly></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' class="input" v-if="type!='info'"  label="Price" prop="price">
					<el-input v-model="ruleForm.price" placeholder="Price" clearable  :readonly="ro.price"></el-input>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' v-else class="input" label="Price" prop="price">
					<el-input v-model="ruleForm.price" placeholder="Price" readonly></el-input>
				</el-form-item>
			</template>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' v-if="type!='info'"  label="Book Introduction" prop="bookIntroduction">
					<editor 
						style="min-width: 200px; max-width: 600px;"
						v-model="ruleForm.bookIntroduction" 
						class="editor" 
						action="file/upload">
					</editor>
				</el-form-item>
				<el-form-item :style='{"width":"100%","margin":"0 0 20px 0","display":"inline-block"}' v-else-if="ruleForm.bookIntroduction" label="Book Introduction" prop="bookIntroduction">
                    <span :style='{"fontSize":"14px","lineHeight":"40px","color":"#333","fontWeight":"500","display":"inline-block"}' v-html="ruleForm.bookIntroduction"></span>
                </el-form-item>
			<el-form-item :style='{"padding":"0","margin":"0"}' class="btn">
				<el-button :style='{"border":"0","cursor":"pointer","padding":"0","margin":"0 20px 0 0","outline":"none","color":"rgba(255, 255, 255, 1)","borderRadius":"40px","background":"rgba(27, 167, 166, 1)","width":"128px","lineHeight":"40px","fontSize":"14px","height":"40px"}'  v-if="type!='info'" type="primary" class="btn-success" @click="onSubmit">Submit</el-button>
				<el-button :style='{"border":"1px solid rgba(27, 167, 166, 1)","cursor":"pointer","padding":"0","margin":"0","outline":"none","color":"rgba(27, 167, 166, 1)","borderRadius":"40px","background":"rgba(255, 255, 255, 1)","width":"128px","lineHeight":"40px","fontSize":"14px","height":"40px"}' v-if="type!='info'" class="btn-close" @click="back()">Cancel</el-button>
				<el-button :style='{"border":"1px solid rgba(27, 167, 166, 1)","cursor":"pointer","padding":"0","margin":"0","outline":"none","color":"rgba(27, 167, 166, 1)","borderRadius":"40px","background":"rgba(255, 255, 255, 1)","width":"128px","lineHeight":"40px","fontSize":"14px","height":"40px"}' v-if="type=='info'" class="btn-close" @click="back()">return</el-button>
			</el-form-item>
		</el-form>
    

  </div>
</template>
<script>
// 数字，邮件，手机，url，身份证校验
import { isNumber,isIntNumer,isEmail,isPhone, isMobile,isURL,checkIdCard } from "@/utils/validate";
export default {
	data() {
		let self = this
		var validateIdCard = (rule, value, callback) => {
			if(!value){
				callback();
			} else if (!checkIdCard(value)) {
				callback(new Error("Please enter正确的身份证号码"));
			} else {
				callback();
			}
		};
		var validateUrl = (rule, value, callback) => {
			if(!value){
				callback();
			} else if (!isURL(value)) {
				callback(new Error("Please enter正确的URLaddress"));
			} else {
				callback();
			}
		};
		var validateMobile = (rule, value, callback) => {
			if(!value){
				callback();
			} else if (!isMobile(value)) {
				callback(new Error("Please enter正确的手机号码"));
			} else {
				callback();
			}
		};
		var validatePhone = (rule, value, callback) => {
			if(!value){
				callback();
			} else if (!isPhone(value)) {
				callback(new Error("Please enter the correct phone number"));
			} else {
				callback();
			}
		};
		var validateEmail = (rule, value, callback) => {
			if(!value){
				callback();
			} else if (!isEmail(value)) {
				callback(new Error("Please enter正确的邮箱address"));
			} else {
				callback();
			}
		};
		var validateNumber = (rule, value, callback) => {
			if(!value){
				callback();
			} else if (!isNumber(value)) {
				callback(new Error("Please enter数字"));
			} else {
				callback();
			}
		};
		var validateIntNumber = (rule, value, callback) => {
			if(!value){
				callback();
			} else if (!isIntNumer(value)) {
				callback(new Error("Please enter整数"));
			} else {
				callback();
			}
		};
		return {
			id: '',
			type: '',
			
			
			ro:{
				bookNumber : false,
				bookTitle : false,
				bookCover : false,
				bookAuthor : false,
				bookCategory : false,
				bookIntroduction : false,
				bookCondition : false,
				publisher : false,
				listingDate : false,
				merchantAccount : false,
				merchantName : false,
				price : false,
			},
			
			
			ruleForm: {
				bookNumber: this.getUUID(),
				bookTitle: '',
				bookCover: '',
				bookAuthor: '',
				bookCategory: '',
				bookIntroduction: '',
				bookCondition: '',
				publisher: '',
				listingDate: '',
				merchantAccount: '',
				merchantName: '',
				price: '',
			},
		
			bookCategoryOptions: [],
			bookConditionOptions: [],
			
			rules: {
				bookNumber: [
				],
				bookTitle: [
				],
				bookCover: [
				],
				bookAuthor: [
				],
				bookCategory: [
				],
				bookIntroduction: [
				],
				bookCondition: [
				],
				publisher: [
				],
				listingDate: [
				],
				merchantAccount: [
				],
				merchantName: [
				],
				price: [
					{ required: true, message: 'The price cannot be empty', trigger: 'blur' },
					{ validator: validateNumber, trigger: 'blur' },
				],
			}
		};
	},
	props: ["parent"],
	computed: {



	},
	created() {
		this.ruleForm.listingDate = this.getCurDate()
	},
	methods: {
		
		// 下载
		download(file){
			window.open(`${file}`)
		},
		// 初始化
		init(id,type) {
			if (id) {
				this.id = id;
				this.type = type;
			}
			if(this.type=='info'||this.type=='else'){
				this.info(id);
			}else if(this.type=='logistics'){
				this.logistics=false;
				this.info(id);
			}else if(this.type=='cross'){
				var obj = this.$storage.getObj('crossObj');
				for (var o in obj){
						if(o=='bookNumber'){
							this.ruleForm.bookNumber = obj[o];
							this.ro.bookNumber = true;
							continue;
						}
						if(o=='bookTitle'){
							this.ruleForm.bookTitle = obj[o];
							this.ro.bookTitle = true;
							continue;
						}
						if(o=='bookCover'){
							this.ruleForm.bookCover = obj[o];
							this.ro.bookCover = true;
							continue;
						}
						if(o=='bookAuthor'){
							this.ruleForm.bookAuthor = obj[o];
							this.ro.bookAuthor = true;
							continue;
						}
						if(o=='bookCategory'){
							this.ruleForm.bookCategory = obj[o];
							this.ro.bookCategory = true;
							continue;
						}
						if(o=='bookIntroduction'){
							this.ruleForm.bookIntroduction = obj[o];
							this.ro.bookIntroduction = true;
							continue;
						}
						if(o=='bookCondition'){
							this.ruleForm.bookCondition = obj[o];
							this.ro.bookCondition = true;
							continue;
						}
						if(o=='publisher'){
							this.ruleForm.publisher = obj[o];
							this.ro.publisher = true;
							continue;
						}
						if(o=='listingDate'){
							this.ruleForm.listingDate = obj[o];
							this.ro.listingDate = true;
							continue;
						}
						if(o=='merchantAccount'){
							this.ruleForm.merchantAccount = obj[o];
							this.ro.merchantAccount = true;
							continue;
						}
						if(o=='merchantName'){
							this.ruleForm.merchantName = obj[o];
							this.ro.merchantName = true;
							continue;
						}
						if(o=='price'){
							this.ruleForm.price = obj[o];
							this.ro.price = true;
							continue;
						}
				}
				












			}
			
			
			// 获取user信息
			this.$http({
				url: `${this.$storage.get('sessionTable')}/session`,
				method: "get"
			}).then(({ data }) => {
				if (data && data.code === 0) {
					
					var json = data.data;
					if(((json.merchantAccount!=''&&json.merchantAccount) || json.merchantAccount==0) && this.$storage.get("role")!="administrator"){
						this.ruleForm.merchantAccount = json.merchantAccount
						this.ro.merchantAccount = true;
					}
					if(((json.merchantName!=''&&json.merchantName) || json.merchantName==0) && this.$storage.get("role")!="administrator"){
						this.ruleForm.merchantName = json.merchantName
						this.ro.merchantName = true;
					}
				} else {
					this.$message.error(data.msg);
				}
			});
			
            this.$http({
				url: `option/book-category/category-name`,   
				method: "get"
            }).then(({ data }) => {
				if (data && data.code === 0) {
					this.bookCategoryOptions = data.data;
				} else {
					this.$message.error(data.msg);
				}
            });
            this.bookConditionOptions = "Brand new, 90% new, 70% new, others".split(',')
			
		},
    // 多级联动参数

    info(id) {
      this.$http({
        url: `second-hand-book/info/${id}`,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code === 0) {
        this.ruleForm = data.data;
        //解决前台上传image后台不显示的问题
        let reg=new RegExp('../../../upload','g')//g代表all
        this.ruleForm.bookIntroduction = this.ruleForm.bookIntroduction.replace(reg,'../../../springbooti5j6h/upload');
        } else {
          this.$message.error(data.msg);
        }
      });
    },


    // 提交
    onSubmit() {






	if(this.ruleForm.bookCover!=null) {
		this.ruleForm.bookCover = this.ruleForm.bookCover.replace(new RegExp(this.$base.url,"g"),"");
	}



















var objcross = this.$storage.getObj('crossObj');

      //更新跨表属性
       var crossuserid;
       var crossrefid;
       var crossoptnum;
       if(this.type=='cross'){
                var statusColumnName = this.$storage.get('statusColumnName');
                var statusColumnValue = this.$storage.get('statusColumnValue');
                if(statusColumnName!='') {
                        var obj = this.$storage.getObj('crossObj');
                       if(statusColumnName && !statusColumnName.startsWith("[")) {
                               for (var o in obj){
                                 if(o==statusColumnName){
                                   obj[o] = statusColumnValue;
                                 }
                               }
                               var table = this.$storage.get('crossTable');
                             this.$http({
                                 url: `${table}/update`,
                                 method: "post",
                                 data: obj
                               }).then(({ data }) => {});
                       } else {
                               crossuserid=this.$storage.get('userid');
                               crossrefid=obj['id'];
                               crossoptnum=this.$storage.get('statusColumnName');
                               crossoptnum=crossoptnum.replace(/\[/,"").replace(/\]/,"");
                        }
                }
        }
       this.$refs["ruleForm"].validate(valid => {
         if (valid) {
		 if(crossrefid && crossuserid) {
			 this.ruleForm.crossuserid = crossuserid;
			 this.ruleForm.crossrefid = crossrefid;
			let params = { 
				page: 1, 
				limit: 10, 
				crossuserid:this.ruleForm.crossuserid,
				crossrefid:this.ruleForm.crossrefid,
			} 
			this.$http({ 
				url: "second-hand-book/page", 
				method: "get", 
				params: params 
			}).then(({ 
				data 
			}) => { 
				if (data && data.code === 0) { 
				       if(data.data.total>=crossoptnum) {
					     this.$message.error(this.$storage.get('tips'));
					       return false;
				       } else {
					 this.$http({
					   url: `second-hand-book/${!this.ruleForm.id ? "save" : "update"}`,
					   method: "post",
					   data: this.ruleForm
					 }).then(({ data }) => {
					   if (data && data.code === 0) {
					     this.$message({
					       message: "Successful operation",
					       type: "success",
					       duration: 1500,
					       onClose: () => {
						 this.parent.showFlag = true;
						 this.parent.addOrUpdateFlag = false;
						 this.parent.secondHandBookCrossAddOrUpdateFlag = false;
						 this.parent.search();
						 this.parent.contentStyleChange();
					       }
					     });
					   } else {
					     this.$message.error(data.msg);
					   }
					 });

				       }
				} else { 
				} 
			});
		 } else {
			 this.$http({
			   url: `second-hand-book/${!this.ruleForm.id ? "save" : "update"}`,
			   method: "post",
			   data: this.ruleForm
			 }).then(({ data }) => {
			   if (data && data.code === 0) {
			     this.$message({
			       message: "Successful operation",
			       type: "success",
			       duration: 1500,
			       onClose: () => {
				 this.parent.showFlag = true;
				 this.parent.addOrUpdateFlag = false;
				 this.parent.secondHandBookCrossAddOrUpdateFlag = false;
				 this.parent.search();
				 this.parent.contentStyleChange();
			       }
			     });
			   } else {
			     this.$message.error(data.msg);
			   }
			 });
		 }
         }
       });
    },
    // 获取uuid
    getUUID () {
      return new Date().getTime();
    },
    // return
    back() {
      this.parent.showFlag = true;
      this.parent.addOrUpdateFlag = false;
      this.parent.secondHandBookCrossAddOrUpdateFlag = false;
      this.parent.contentStyleChange();
    },
    bookCoverUploadChange(fileUrls) {
	    this.ruleForm.bookCover = fileUrls;
    },
  }
};
</script>
<style lang="scss" scoped>
	.amap-wrapper {
		width: 100%;
		height: 500px;
	}
	
	.search-box {
		position: absolute;
	}
	
	.el-date-editor.el-input {
		width: auto;
	}
	
	.add-update-preview .el-form-item ::v-deep .el-form-item__label {
	  	  padding: 0 10px 0 0;
	  	  color: #333;
	  	  width: 140px;
	  	  font-size: 14px;
	  	  line-height: 40px;
	  	  text-align: right;
	  	}
	
	.add-update-preview .el-form-item ::v-deep .el-form-item__content {
	  margin-left: 140px;
	}
	
	.add-update-preview .el-input ::v-deep .el-input__inner {
	  	  border: 2px solid #797979;
	  	  border-radius: 4px;
	  	  padding: 0 12px;
	  	  outline: none;
	  	  color: #333;
	  	  width: 300px;
	  	  font-size: 14px;
	  	  height: 40px;
	  	}
	
	.add-update-preview .el-select ::v-deep .el-input__inner {
	  	  border: 2px solid #797979;
	  	  border-radius: 4px;
	  	  padding: 0 10px;
	  	  outline: none;
	  	  color: #333;
	  	  width: 200px;
	  	  font-size: 14px;
	  	  height: 40px;
	  	}
	
	.add-update-preview .el-date-editor ::v-deep .el-input__inner {
	  	  border: 2px solid #797979;
	  	  border-radius: 4px;
	  	  padding: 0 10px 0 30px;
	  	  outline: none;
	  	  color: #333;
	  	  width: 200px;
	  	  font-size: 14px;
	  	  height: 40px;
	  	}
	
	.add-update-preview ::v-deep .el-upload--picture-card {
		background: transparent;
		border: 0;
		border-radius: 0;
		width: auto;
		height: auto;
		line-height: initial;
		vertical-align: middle;
	}
	
	.add-update-preview ::v-deep .upload .upload-img {
	  	  border: 2px dashed #797979;
	  	  cursor: pointer;
	  	  border-radius: 6px;
	  	  color: #797979;
	  	  width: 150px;
	  	  font-size: 32px;
	  	  line-height: 150px;
	  	  text-align: center;
	  	  height: 150px;
	  	}
	
	.add-update-preview ::v-deep .el-upload-list .el-upload-list__item {
	  	  border: 2px dashed #797979;
	  	  cursor: pointer;
	  	  border-radius: 6px;
	  	  color: #797979;
	  	  width: 150px;
	  	  font-size: 32px;
	  	  line-height: 150px;
	  	  text-align: center;
	  	  height: 150px;
	  	}
	
	.add-update-preview ::v-deep .el-upload .el-icon-plus {
	  	  border: 2px dashed #797979;
	  	  cursor: pointer;
	  	  border-radius: 6px;
	  	  color: #797979;
	  	  width: 150px;
	  	  font-size: 32px;
	  	  line-height: 150px;
	  	  text-align: center;
	  	  height: 150px;
	  	}
	
	.add-update-preview .el-textarea ::v-deep .el-textarea__inner {
	  	  border: 2px solid #797979;
	  	  border-radius: 4px;
	  	  padding: 12px;
	  	  outline: none;
	  	  color: #333;
	  	  width: 400px;
	  	  font-size: 14px;
	  	  height: 120px;
	  	}
</style>
