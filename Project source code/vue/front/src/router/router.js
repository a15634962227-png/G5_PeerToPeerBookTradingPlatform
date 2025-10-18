import VueRouter from 'vue-router'

//引入组件
import Index from '../pages'
import Home from '../pages/home/home'
import Login from '../pages/login/login'
import Register from '../pages/register/register'
import Center from '../pages/center/center'
import Storeup from '../pages/storeup/list'
import AddrList from '../pages/shop-address/list'
import AddrAdd from '../pages/shop-address/addOrUpdate'
import Order from '../pages/shop-order/list'
import OrderConfirm from '../pages/shop-order/confirm'
import Cart from '../pages/shop-cart/list'
import News from '../pages/news/news-list'
import NewsDetail from '../pages/news/news-detail'
import userList from '../pages/user/list'
import userDetail from '../pages/user/detail'
import userAdd from '../pages/user/add'
import merchantList from '../pages/merchant/list'
import merchantDetail from '../pages/merchant/detail'
import merchantAdd from '../pages/merchant/add'
import bookCategoryList from '../pages/book-category/list'
import bookCategoryDetail from '../pages/book-category/detail'
import bookCategoryAdd from '../pages/book-category/add'
import secondHandBookList from '../pages/second-hand-book/list'
import secondHandBookDetail from '../pages/second-hand-book/detail'
import secondHandBookAdd from '../pages/second-hand-book/add'
import secondHandBookCommentList from '../pages/second-hand-book-comment/list'
import secondHandBookCommentDetail from '../pages/second-hand-book-comment/detail'
import secondHandBookCommentAdd from '../pages/second-hand-book-comment/add'
import aboutusList from '../pages/aboutus/list'
import aboutusDetail from '../pages/aboutus/detail'
import aboutusAdd from '../pages/aboutus/add'

const originalPush = VueRouter.prototype.push
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}

//配置路由
export default new VueRouter({
	routes:[
		{
      path: '/',
      redirect: '/index/home'
    },
		{
			path: '/index',
			component: Index,
			children:[
				{
					path: 'home',
					component: Home
				},
				{
					path: 'center',
					component: Center,
				},
				{
					path: 'storeup',
					component: Storeup
				},
                {
                    path: 'shop-address/list',
                    component: AddrList
                },
                {
                    path: 'shop-address/addOrUpdate',
                    component: AddrAdd
                },
				{
					path: 'shop-order/order',
					component: Order
				},
				{
					path: 'cart',
					component: Cart
				},
				{
					path: 'shop-order/orderConfirm',
					component: OrderConfirm
				},
				{
					path: 'news',
					component: News
				},
				{
					path: 'newsDetail',
					component: NewsDetail
				},
				{
					path: 'user',
					component: userList
				},
				{
					path: 'userDetail',
					component: userDetail
				},
				{
					path: 'userAdd',
					component: userAdd
				},
				{
					path: 'merchant',
					component: merchantList
				},
				{
					path: 'merchantDetail',
					component: merchantDetail
				},
				{
					path: 'merchantAdd',
					component: merchantAdd
				},
				{
					path: 'book-category',
					component: bookCategoryList
				},
				{
					path: 'bookCategoryDetail',
					component: bookCategoryDetail
				},
				{
					path: 'bookCategoryAdd',
					component: bookCategoryAdd
				},
				{
					path: 'second-hand-book',
					component: secondHandBookList
				},
				{
					path: 'secondHandBookDetail',
					component: secondHandBookDetail
				},
				{
					path: 'secondHandBookAdd',
					component: secondHandBookAdd
				},
				{
					path: 'second-hand-book-comment',
					component: secondHandBookCommentList
				},
				{
					path: 'secondHandBookCommentDetail',
					component: secondHandBookCommentDetail
				},
				{
					path: 'secondHandBookCommentAdd',
					component: secondHandBookCommentAdd
				},
				{
					path: 'aboutus',
					component: aboutusList
				},
				{
					path: 'aboutusDetail',
					component: aboutusDetail
				},
				{
					path: 'aboutusAdd',
					component: aboutusAdd
				},
			]
		},
		{
			path: '/login',
			component: Login
		},
		{
			path: '/register',
			component: Register
		},
	]
})
