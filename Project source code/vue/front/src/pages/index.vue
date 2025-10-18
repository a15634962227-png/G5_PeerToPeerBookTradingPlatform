<template>
	<div class="main-containers">
		<div class="top-container" :style='{"boxShadow":"0 0px 0px rgba(64, 158, 255, .3)","padding":"0px","margin":"0 auto","overflow":"hidden","alignItems":"center","background":"url(http://codegen.caihongy.cn/20221116/57fabbaf9e604523bf7a69d456b428d1.jpg) fixed no-repeat center top","display":"flex","width":"100%","position":"relative","justifyContent":"space-around","height":"75px","zIndex":"1002"}'>
			<img v-if='false' :style='{"width":"44px","objectFit":"cover","borderRadius":"100%","display":"block","height":"44px"}' src='http://codegen.caihongy.cn/20201114/7856ba26477849ea828f481fa2773a95.jpg'>
			<div v-if="true" :style='{"margin":"0 0 12px","color":"#FFA100","textAlign":"center","background":"none","display":"inline-block","fontSize":"24px","fontWeight":"bold"}'>P2P book trading platform</div>
			<div>
				<div v-if="true" :style='{"color":"#666","fontSize":"14px","display":"inline-block"}'></div>
				<div v-if="Token" :style='{"color":"#666","fontSize":"14px","display":"inline-block"}'>{{username}}</div>
				<el-button v-if="!Token" @click="toLogin()" :style='{"border":"1px solid #ffa100","padding":"0 30px","boxShadow":"1px 2px 4px #ccc","margin":"10px 10px 12px 0","color":"#fff","borderRadius":"2px","background":"radial-gradient(circle, rgba(255,203,115,1) 0%, rgba(255,161,0,1) 100%)","display":"inline-block","fontSize":"14px","lineHeight":"36px","height":"36px"}'>Login/Register</el-button>
				<el-button @click="toMerchantLogin()" :style='{"border":"1px solid #67c23a","padding":"0 30px","boxShadow":"1px 2px 4px #ccc","margin":"10px 0 12px","color":"#fff","borderRadius":"2px","background":"radial-gradient(circle, rgba(133,213,102,1) 0%, rgba(103,194,58,1) 100%)","display":"inline-block","fontSize":"14px","lineHeight":"36px","height":"36px"}'>Merchant Login</el-button>
                <el-button v-if="Token" @click="logout" :style='{"border":"1px solid #ffa100","padding":"0 30px","boxShadow":"1px 2px 4px #bbb","margin":"10px 0 0 10px","color":"#ffa100","borderRadius":"2px","background":"#fff","display":"inline-block","fontSize":"14px","lineHeight":"36px","height":"36px"}'>exit</el-button>
			</div>
		</div>


		<div class="body-containers" :style='"horizontal" == "vertical" ? {"minHeight":"100vh","padding":"64px 0 0","margin":"0 0 0 210px","position":"relative","background":"rgba(64, 158, 255, .3)","display":"block"} : {"minHeight":"100vh","padding":"0","margin":"0","position":"relative","background":"#fff"}'>
			<div class="menu-preview" :style='{"padding":"0 20px","borderColor":"#efefef","background":"url(http://codegen.caihongy.cn/20221116/57fabbaf9e604523bf7a69d456b428d1.jpg) fixed no-repeat center top","borderWidth":"0 0 0px 0","width":"100%","borderStyle":"solid","height":"auto"}'>
				<el-menu class="el-menu-horizontal-demo" :style='{"border":0,"padding":"10px 0","margin":"0 auto","borderColor":"#ffa100","textAlign":"center","display":"flex","justifyContent":"center","listStyle":"none","flexWrap":"wrap","background":"none","borderWidth":"0px","width":"100%","position":"relative","borderStyle":"solid"}' :default-active="activeIndex" :unique-opened="true" mode="horizontal" :router="true" @select="handleSelect">
					<el-image v-if="false" :style='{"width":"44px","margin":"8px 10px 8px 0","objectFit":"cover","borderRadius":"100%","float":"left","height":"44px"}' src="http://codegen.caihongy.cn/20201114/7856ba26477849ea828f481fa2773a95.jpg" fit="cover"></el-image>
					<el-menu-item v-for="(menu, index) in menuList" :index="index + ''" :key="index" :route="menu.url">
						<i v-if="false" :style='{"padding":"0 10px","margin":"0","color":"inherit","width":"14px","lineHeight":"40px","fontSize":"14px","height":"40px"}' :class="iconArr[index]"></i>
						<span :style='{"padding":"0 10px","lineHeight":"40px","fontSize":"14px","color":"inherit","height":"40px"}'>{{menu.name}}</span>
					</el-menu-item>
<!--					<el-menu-item @click="goBackend">-->
<!--						<i v-if="false" :style='{"padding":"0 10px","margin":"0","color":"inherit","width":"14px","lineHeight":"40px","fontSize":"14px","height":"40px"}' class="el-icon-box"></i>-->
<!--						<span :style='{"padding":"0 10px","lineHeight":"40px","fontSize":"14px","color":"inherit","height":"40px"}'>后台管理</span>-->
<!--					</el-menu-item>-->
					<el-menu-item :index="menuList.length + 1 + ''" @click="goMenu('/index/cart')">
						<i v-if="false" :style='{"padding":"0 10px","margin":"0","color":"inherit","width":"14px","lineHeight":"40px","fontSize":"14px","height":"40px"}' class="el-icon-shopping-cart-2"></i>
						<span :style='{"padding":"0 10px","lineHeight":"40px","fontSize":"14px","color":"inherit","height":"40px"}'>shopping</span>
					</el-menu-item>
				</el-menu>
			</div>

			<div class="banner-preview" :style='{"width":"100%","margin":"0","height":"auto"}'>
				<el-carousel :style='{"width":"100%","margin":"0 auto"}' trigger="click" indicator-position="inside" arrow="always" type="default" direction="horizontal" height="500px" :autoplay="true" :interval="3000" :loop="true">
					<el-carousel-item :style='{"borderRadius":"0","width":"100%","height":"100%"}' v-for="item in carouselList" :key="item.id">
						<el-image :style='{"objectFit":"cover","width":"100%","height":"100%"}' :src="baseUrl + item.value" fit="cover"></el-image>
					</el-carousel-item>
				</el-carousel>
			</div>

			<router-view></router-view>

			<!-- AI Customer Service -->
			<ai-customer-service></ai-customer-service>

			<div class="bottom-preview" :style='{"minHeight":"150px","padding":"20px 0","margin":"20px 0 0","alignItems":"center","color":"#fff","background":"#333","flexDirection":"column","display":"flex","width":"100%","justifyContent":"center"}'>
			    <img :style='{"width":"44px","objectFit":"cover","borderRadius":"100%","display":"none","height":"44px"}' src="http://codegen.caihongy.cn/20201114/7856ba26477849ea828f481fa2773a95.jpg" >
			    <div :style='{"margin":"0","fontSize":"14px","lineHeight":"28px","color":"#fff"}'></div>
			    <div :style='{"margin":"10px 0 0","fontSize":"14px","lineHeight":"28px","color":"#fff"}'></div>
			    <div :style='{"margin":"10px 0 0","fontSize":"14px","lineHeight":"28px","color":"#fff"}'></div>
			</div>
		</div>

	</div>
</template>

<script>
import Vue from 'vue'
import AiCustomerService from '@/components/AiCustomerService.vue'

export default {
    components: {
        AiCustomerService
    },
    data() {
		return {
            activeIndex: '0',
			roleMenus: [{"backMenu":[{"child":[{"appFrontIcon":"cuIcon-attentionfavor","buttons":["add","查看","modify","Delete"],"menu":"user","menuJump":"列表","tableName":"user"}],"menu":"User Management"},{"child":[{"appFrontIcon":"cuIcon-full","buttons":["add","查看","modify","Delete"],"menu":"Merchant","menuJump":"列表","tableName":"merchant"}],"menu":"Merchant Management"},{"child":[{"appFrontIcon":"cuIcon-goods","buttons":["add","查看","modify","Delete"],"menu":"Book Classification","menuJump":"列表","tableName":"book-category"}],"menu":"Second Management"},{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["查看","modify","Delete"],"menu":"Secondbooks","menuJump":"列表","tableName":"second-hand-book"}],"menu":"books Management"},{"child":[{"appFrontIcon":"cuIcon-camera","buttons":["查看","modify"],"menu":"About Us","tableName":"aboutus"},{"appFrontIcon":"cuIcon-goodsnew","buttons":["查看","modify"],"menu":"System Introduction","tableName":"systemintro"},{"appFrontIcon":"cuIcon-phone","buttons":["查看","modify","Delete"],"menu":"Carousel management","tableName":"config"},{"appFrontIcon":"cuIcon-news","buttons":["add","查看","modify","Delete"],"menu":"Announcement","tableName":"news"}],"menu":"System Administration"},{"child":[{"appFrontIcon":"cuIcon-send","buttons":["查看","modify","Delete"],"menu":"Completed order","tableName":"orders/Completed"},{"appFrontIcon":"cuIcon-camera","buttons":["查看","modify","Delete"],"menu":"Cancelled order","tableName":"orders/Cancelled"},{"appFrontIcon":"cuIcon-phone","buttons":["查看","modify","Delete"],"menu":"Refund order","tableName":"orders/Refunded"},{"appFrontIcon":"cuIcon-copy","buttons":["查看","modify","Delete"],"menu":"Unpaid Orders","tableName":"orders/Unpaid"},{"appFrontIcon":"cuIcon-rank","buttons":["查看","modify","Delete"],"menu":"Shipped orders","tableName":"orders/Shipped"},{"appFrontIcon":"cuIcon-vipcard","buttons":["查看","modify","Delete"],"menu":"Paid order","tableName":"orders/Paid"}],"menu":"Order Management"}],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["查看"],"menu":"Secondbooks列表","menuJump":"列表","tableName":"second-hand-book"}],"menu":"Secondbooks模块"}],"hasBackLogin":"是","hasBackRegister":"否","hasFrontLogin":"否","hasFrontRegister":"否","roleName":"administrator","tableName":"users"},{"backMenu":[],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["查看"],"menu":"Secondbooks列表","menuJump":"列表","tableName":"second-hand-book"}],"menu":"Secondbooks模块"}],"hasBackLogin":"是","hasBackRegister":"否","hasFrontLogin":"是","hasFrontRegister":"是","roleName":"user","tableName":"user"},{"backMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["add","查看","modify","Delete","View comments"],"menu":"Secondbooks","menuJump":"列表","tableName":"second-hand-book"}],"menu":"books Management"},{"child":[{"appFrontIcon":"cuIcon-send","buttons":["查看","modify","Delete"],"menu":"Completed order","tableName":"orders/Completed"},{"appFrontIcon":"cuIcon-camera","buttons":["查看","modify","Delete"],"menu":"Cancelled order","tableName":"orders/Cancelled"},{"appFrontIcon":"cuIcon-phone","buttons":["查看","modify","Delete"],"menu":"Refund order","tableName":"orders/Refunded"},{"appFrontIcon":"cuIcon-copy","buttons":["查看","modify","Delete"],"menu":"Unpaid Orders","tableName":"orders/Unpaid"},{"appFrontIcon":"cuIcon-rank","buttons":["查看","modify","Delete"],"menu":"Shipped orders","tableName":"orders/Shipped"},{"appFrontIcon":"cuIcon-vipcard","buttons":["查看","modify","Delete","发货"],"menu":"Paid order","tableName":"orders/Paid"}],"menu":"Order Management"}],"frontMenu":[{"child":[{"appFrontIcon":"cuIcon-pic","buttons":["查看"],"menu":"Secondbooks列表","menuJump":"列表","tableName":"second-hand-book"}],"menu":"Secondbooks模块"}],"hasBackLogin":"是","hasBackRegister":"是","hasFrontLogin":"否","hasFrontRegister":"否","roleName":"Merchant","tableName":"merchant"}],
			baseUrl: '',
			carouselList: [],
			menuList: [],
			form: {
				ask: '',
				userid: localStorage.getItem('userid')
			},
			Token: localStorage.getItem('Token'),
            username: localStorage.getItem('username'),
            notAdmin: localStorage.getItem('sessionTable')!='"users"',
			timer: '',
			iconArr: [
				'el-icon-star-off',
				'el-icon-goods',
				'el-icon-warning',
				'el-icon-question',
				'el-icon-info',
				'el-icon-help',
				'el-icon-picture-outline-round',
				'el-icon-camera-solid',
				'el-icon-video-camera-solid',
				'el-icon-video-camera',
				'el-icon-bell',
				'el-icon-s-cooperation',
				'el-icon-s-order',
				'el-icon-s-platform',
				'el-icon-s-operation',
				'el-icon-s-promotion',
				'el-icon-s-release',
				'el-icon-s-ticket',
				'el-icon-s-management',
				'el-icon-s-open',
				'el-icon-s-shop',
				'el-icon-s-marketing',
				'el-icon-s-flag',
				'el-icon-s-comment',
				'el-icon-s-finance',
				'el-icon-s-claim',
				'el-icon-s-opportunity',
				'el-icon-s-data',
				'el-icon-s-check'
			],
		}
    },
    created() {
		this.baseUrl = this.$config.baseUrl;
		this.menuList = this.$config.indexNav;
		this.getCarousel();
    },
    mounted() {
        this.activeIndex = localStorage.getItem('keyPath') || '0';
    },
    watch: {
        $route(newValue) {
            let that = this
            let url = window.location.href
            let arr = url.split('#')
            for (let x in this.menuList) {
                if (newValue.path == this.menuList[x].url) {
                    this.activeIndex = x
                }
            }
            this.Token = localStorage.getItem('Token')
        },
    },
    methods: {
        handleSelect(keyPath) {
            if (keyPath) {
                localStorage.setItem('keyPath', keyPath)
            }
        },
		toLogin() {
		  this.$router.push('/login');
		},
		toMerchantLogin() {
		  window.location.href = 'http://localhost:8082/#/login';
		},
        logout() {
            localStorage.clear();
            Vue.http.headers.common['Token'] = "";
            this.$router.push('/index/home');
            this.activeIndex = '0'
            localStorage.setItem('keyPath', this.activeIndex)
            this.Token = ''
            this.$forceUpdate()
            this.$message({
                message: 'Logout successful',
                type: 'success',
                duration: 1000,
            });
        },
		getCarousel() {
			this.$http.get('config/list', {params: { page: 1, limit: 3 }}).then(res => {
				if (res.data.code == 0) {
					this.carouselList = res.data.data.list;
				}
			});
		},
		goBackend() {
			window.open(`${this.$config.baseUrl}admin/dist/index.html`, "_blank");
		},
		goMenu(path) {
            if (!localStorage.getItem('Token')) {
                this.toLogin();
            } else {
                this.$router.push(path);
            }
		},
    }
}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	.menu-preview {
	  .el-scrollbar {
	    height: 100%;

	    & ::v-deep .scrollbar-wrapper {
	      overflow-x: hidden;
	    }
	  }
	}


	.menu-preview .el-menu-horizontal-demo .el-menu-item {
		cursor: pointer;
		padding: 0;
		margin: 0 8px 0 0;
		color: #333;
		white-space: nowrap;
		display: flex;
		font-size: 14px;
		border-color: #ffc800 #ffc800 #ffc800 #ffc800;
		line-height: 40px;
		border-radius: 20%;
		background: linear-gradient(180deg, rgba(255,238,161,1) 0%, rgba(255,238,161,1) 51%, rgba(252,213,69,1) 51%, rgba(252,216,69,1) 100%);
		width: 120px;
		justify-content: center;
		border-width: 1px;
		position: relative;
		border-style: solid;
		list-style: none;
		text-align: center;
		height: 40px;
	}

	.menu-preview .el-menu-horizontal-demo .el-menu-item:hover {
		cursor: pointer;
		padding: 0;
		margin: 0 8px 0 0;
		color: #333;
		white-space: nowrap;
		font-size: 14px;
		border-color: #ffa100 #ffa100 #ffa100 #ffa100;
		line-height: 40px;
		border-radius: 20%;
		background: radial-gradient(circle, rgba(255,203,115,1) 0%, rgba(255,161,0,1) 81%, rgba(255,161,0,1) 100%);
		width: 120px;
		border-width: 1px;
		position: relative;
		border-style: solid;
		list-style: none;
		height: 40px;
	}

	.menu-preview .el-menu-horizontal-demo .el-menu-item.is-active {
		cursor: pointer;
		padding: 0;
		margin: 0 8px 0 0;
		color: #333;
		white-space: nowrap;
		font-size: 14px;
		border-color: #ffa100 #ffa100 #ffa100 #ffa100;
		line-height: 40px;
		border-radius: 20%;
		background: radial-gradient(circle, rgba(255,203,115,1) 0%, rgba(255,161,0,1) 81%, rgba(255,161,0,1) 100%);
		width: 120px;
		border-width: 1px;
		position: relative;
		border-style: solid;
		list-style: none;
		height: 40px;
	}

	.banner-preview {
	  .el-carousel ::v-deep .el-carousel__indicator button {
	    width: 0;
	    height: 0;
	    display: none;
	  }
	}

	.banner-preview .el-carousel ::v-deep .el-carousel__container .el-carousel__arrow--left {
		width: 36px;
		font-size: 12px;
		height: 36px;
	}

	.banner-preview .el-carousel ::v-deep .el-carousel__container .el-carousel__arrow--left:hover {
		background: #2087c3;
	}

	.banner-preview .el-carousel ::v-deep .el-carousel__container .el-carousel__arrow--right {
		width: 36px;
		font-size: 12px;
		height: 36px;
	}

	.banner-preview .el-carousel ::v-deep .el-carousel__container .el-carousel__arrow--right:hover {
		background: #2087c3;
	}

	.banner-preview .el-carousel ::v-deep .el-carousel__indicators {
		padding: 0;
		margin: 0 0 12px 0;
		z-index: 2;
		position: absolute;
		list-style: none;
	}

	.banner-preview .el-carousel ::v-deep .el-carousel__indicators li {
		border-radius: 50%;
		padding: 0;
		margin: 0 4px;
		background: #fff;
		display: inline-block;
		width: 12px;
		opacity: 0.4;
		transition: 0.3s;
		height: 12px;
	}

	.banner-preview .el-carousel ::v-deep .el-carousel__indicators li:hover {
		border-radius: 50%;
		padding: 0;
		margin: 0 4px;
		background: #fff;
		display: inline-block;
		width: 12px;
		opacity: 0.7;
		height: 12px;
	}

	.banner-preview .el-carousel ::v-deep .el-carousel__indicators li.is-active {
		border-radius: 50%;
		padding: 0;
		margin: 0 4px;
		background: #fff;
		display: inline-block;
		width: 12px;
		opacity: 1;
		height: 12px;
	}

    .chat-content {
      .left-content {
          width: 100%;
          text-align: left;
      }
      .right-content {
          width: 100%;
          text-align: right;
      }
    }
</style>
