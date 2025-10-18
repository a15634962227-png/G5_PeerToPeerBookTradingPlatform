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
    import ershoushuji from '@/views/modules/ershoushuji/list'
    import news from '@/views/modules/news/list'
    import discussershoushuji from '@/views/modules/discussershoushuji/list'
    import aboutus from '@/views/modules/aboutus/list'
    import systemintro from '@/views/modules/systemintro/list'
    import shujifenlei from '@/views/modules/shujifenlei/list'
    import yonghu from '@/views/modules/yonghu/list'
    import orders from '@/views/modules/orders/list'
    import config from '@/views/modules/config/list'
    import shangjia from '@/views/modules/shangjia/list'


//2.配置路由   注意：名字
const routes = [{
    path: '/index',
    component: Index,
    children: [{
      // 这里不设置值，是把main作为默认页面
      path: '/',
      name: 'System Home',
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
      name: 'Profile',
      component: center,
      meta: {icon:'', title:'center'}
    }
      ,{
	path: '/ershoushuji',
        name: 'Second-hand Books',
        component: ershoushuji
      }
      ,{
	path: '/news',
        name: 'Announcements',
        component: news
      }
      ,{
	path: '/discussershoushuji',
        name: 'Second-hand Book Comments',
        component: discussershoushuji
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
	path: '/shujifenlei',
        name: 'Book Categories',
        component: shujifenlei
      }
      ,{
	path: '/yonghu',
        name: 'Users',
        component: yonghu
      }
      ,{
        path: '/orders/:status',
        name: 'Order Management',
        component: orders
      }
      ,{
	path: '/config',
        name: 'Carousel Management',
        component: config
      }
      ,{
	path: '/shangjia',
        name: 'Merchants',
        component: shangjia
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
    name: 'System Home',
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
//修改原型对象中的push方法
VueRouter.prototype.push = function push(location) {
   return originalPush.call(this, location).catch(err => err)
}
export default router;
