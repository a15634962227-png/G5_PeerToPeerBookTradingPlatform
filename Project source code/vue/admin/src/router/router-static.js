import Vue from 'vue';
//配置路由
import VueRouter from 'vue-router'
Vue.use(VueRouter);
//1.创建组件
import Index from '@/views/index'
import Home from '@/views/home'
import Login from '@/views/login'
import NotFound from '@/views/404'
import UpdatePassword from '@/views/update-password'
import pay from '@/views/pay'
import register from '@/views/register'
import center from '@/views/center'
    import secondHandBook from '@/views/modules/secondhandbook/list'
    import news from '@/views/modules/news/list'
    import secondHandBookComment from '@/views/modules/secondhandbookcomment/list'
    import aboutus from '@/views/modules/aboutus/list'
    import systemintro from '@/views/modules/systemintro/list'
    import bookCategory from '@/views/modules/bookcategory/list'
    import user from '@/views/modules/user/list'
    import orders from '@/views/modules/orders/list'
    import orderReports from '@/views/modules/orders/reports'
    import config from '@/views/modules/config/list'
    import merchant from '@/views/modules/merchant/list'


//2.配置路由   注意：名字
const routes = [{
    path: '/index',
    component: Index,
    children: [{
      // 这里不设置value，是把main作为默认页面
      path: '/',
      name: 'Dashboard',
      component: Home,
      meta: {icon:'', title:'center'}
    }, {
      path: '/updatePassword',
      name: 'Change Password',
      component: UpdatePassword,
      meta: {icon:'', title:'updatePassword'}
    }, {
      path: '/pay',
      name: 'Payment',
      component: pay,
      meta: {icon:'', title:'pay'}
    }, {
      path: '/center',
      name: 'Personal Info',
      component: center,
      meta: {icon:'', title:'center'}
    }
	,{
	path: '/second-hand-book',
        name: 'Second-hand Books',
        component: secondHandBook
      }
      ,{
	path: '/news',
        name: 'Announcements',
        component: news
      }
	,{
	path: '/second-hand-book-comment',
        name: 'Second-hand Book Comments',
        component: secondHandBookComment
      }
      ,{
	path: '/aboutus',
        name: 'About Us',
        component: aboutus
      }
      ,{
	path: '/systemintro',
        name: 'System Introduction',
        component: systemintro
      }
	,{
	path: '/book-category',
        name: 'Book Category',
        component: bookCategory
      }
	,{
	path: '/user',
        name: 'User',
        component: user
      }
      ,{
        path: '/orders/:status',
        name: 'Order Management',
        component: orders
      }
      ,{
        path: '/order-reports',
        name: 'Order Reports',
        component: orderReports
      }
      ,{
	path: '/config',
        name: 'Banner Management',
        component: config
      }
	,{
	path: '/merchant',
        name: 'Merchant',
        component: merchant
      }
    ]
  },
  {
    path: '/login',
    name: 'login',
    component: Login,
    meta: {icon:'', title:'login'}
  },
  {
    path: '/register',
    name: 'register',
    component: register,
    meta: {icon:'', title:'register'}
  },
  {
    path: '/',
    name: '首页重定向',
    redirect: '/index'
  }, /*默认跳转路由*/
  {
    path: '*',
    component: NotFound
  }
]
//3.实例化VueRouter  注意：名字
const router = new VueRouter({
  mode: 'hash',
  /*hash模式改为history*/
  routes // （缩写）相当于 routes: routes
})
const originalPush = VueRouter.prototype.push
//modify原型对象中的push方法
VueRouter.prototype.push = function push(location) {
   return originalPush.call(this, location).catch(err => err)
}
export default router;
