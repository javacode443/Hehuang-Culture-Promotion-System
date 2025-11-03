	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import news from '@/views/news/list'
	import discussyinletuijian from '@/views/discussyinletuijian/list'
	import yinletuijian from '@/views/yinletuijian/list'
	import jingdianxinxi from '@/views/jingdianxinxi/list'
	import hehuangwenhua from '@/views/hehuangwenhua/list'
	import dianyingtuijian from '@/views/dianyingtuijian/list'
	import storeup from '@/views/storeup/list'
	import discussxuanchuanshipin from '@/views/discussxuanchuanshipin/list'
	import users from '@/views/users/list'
	import forum from '@/views/forum/list'
	import xuanchuanshipin from '@/views/xuanchuanshipin/list'
	import yonghu from '@/views/yonghu/list'
	import neirongleixing from '@/views/neirongleixing/list'
	import discussjingdianxinxi from '@/views/discussjingdianxinxi/list'
	import discusshehuangwenhua from '@/views/discusshehuangwenhua/list'
	import config from '@/views/config/list'
	import discussdianyingtuijian from '@/views/discussdianyingtuijian/list'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/news',
			name: '公告资讯',
			component: news
		}
		,{
			path: '/discussyinletuijian',
			name: '音乐推荐评论',
			component: discussyinletuijian
		}
		,{
			path: '/yinletuijian',
			name: '音乐推荐',
			component: yinletuijian
		}
		,{
			path: '/jingdianxinxi',
			name: '景点信息',
			component: jingdianxinxi
		}
		,{
			path: '/hehuangwenhua',
			name: '河湟文化',
			component: hehuangwenhua
		}
		,{
			path: '/dianyingtuijian',
			name: '电影推荐',
			component: dianyingtuijian
		}
		,{
			path: '/storeup',
			name: '我的收藏',
			component: storeup
		}
		,{
			path: '/discussxuanchuanshipin',
			name: '宣传视频评论',
			component: discussxuanchuanshipin
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		,{
			path: '/forum',
			name: '我的发布',
			component: forum
		}
		,{
			path: '/xuanchuanshipin',
			name: '宣传视频',
			component: xuanchuanshipin
		}
		,{
			path: '/yonghu',
			name: '用户',
			component: yonghu
		}
		,{
			path: '/neirongleixing',
			name: '内容类型',
			component: neirongleixing
		}
		,{
			path: '/discussjingdianxinxi',
			name: '景点信息评论',
			component: discussjingdianxinxi
		}
		,{
			path: '/discusshehuangwenhua',
			name: '河湟文化评论',
			component: discusshehuangwenhua
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/discussdianyingtuijian',
			name: '电影推荐评论',
			component: discussdianyingtuijian
		}
		]
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
