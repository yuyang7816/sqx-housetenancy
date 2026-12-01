<template>
	<nav class="site-navbar site-navbar--nf" :class="'site-navbar--' + navbarLayoutType">
		<div class="site-navbar__body">
			<div class="site-navbar__left">
				<el-menu class="site-navbar__menu" mode="horizontal">
					<el-menu-item class="site-navbar__switch" index="0" @click="sidebarFold = !sidebarFold">
						<icon-svg name="zhedie"></icon-svg>
					</el-menu-item>
				</el-menu>
				<div class="site-navbar__brand-wrap">
					<img src="~@/assets/img/avatar.png" alt="logo">
					<span class="site-navbar__brand-title site-navbar__brand-lg">{{ entryName }}</span>
					<span class="site-navbar__brand-mini site-navbar__brand-title">{{ entryName }}</span>
				</div>
			</div>
			<div class="site-navbar__center">
				<span class="nf-context-badge">当前页面</span>
				<span class="nf-context-title">{{ pageTitle }}</span>
			</div>
			<div class="site-navbar__right">
				<el-menu class="site-navbar__menu site-navbar__menu--right" mode="horizontal">
					<el-menu-item class="site-navbar__avatar" index="3">
						<el-dropdown :show-timeout="0" placement="bottom-end">
							<div class="user-pill">
								<img class="user-pill__avatar" src="~@/assets/img/avatar.png" :alt="userName">
								<div class="user-pill__info">
									<span class="user-pill__name">{{ username || userName || '管理员' }}</span>
									<span class="user-pill__role">欢迎您登录</span>
								</div>
								<i class="el-icon-arrow-down user-pill__arrow"></i>
							</div>
							<el-dropdown-menu slot="dropdown">
								<el-dropdown-item @click.native="logoutHandle()">退出</el-dropdown-item>
							</el-dropdown-menu>
						</el-dropdown>
					</el-menu-item>
				</el-menu>
			</div>
		</div>

		<update-password v-if="updatePassowrdVisible" ref="updatePassowrd"></update-password>
	</nav>
</template>

<script>
	import UpdatePassword from './main-navbar-update-password'
	import {
		clearLoginInfo
	} from '@/utils'
	import { entryName } from '@/utils/httpRequest'
	export default {
		data() {
			return {
				updatePassowrdVisible: false,
				username: '',
				intervalId: 0,
				storeId: 0,
				isshow: false,
				chatNum: 0,
				errCount: 0,
				code: 0,
				chatNumRz: 0,
				chatNumDp: 0,
				chatNumFw: 0,
				entryName:'',
			}
		},
		components: {
			UpdatePassword
		},
		computed: {
			navbarLayoutType: {
				get() {
					return this.$store.state.common.navbarLayoutType
				}
			},
			sidebarFold: {
				get() {
					return this.$store.state.common.sidebarFold
				},
				set(val) {
					this.$store.commit('common/updateSidebarFold', val)
				}
			},
			mainTabs: {
				get() {
					return this.$store.state.common.mainTabs
				},
				set(val) {
					this.$store.commit('common/updateMainTabs', val)
				}
			},
			userName: {
				get() {
					return this.$store.state.user.name
				}
			},
			pageTitle() {
				return (this.$route.meta && this.$route.meta.title) || '首页'
			}
		},
		methods: {
			updatePasswordHandle() {
				this.updatePassowrdVisible = true
				this.$nextTick(() => {
					this.$refs.updatePassowrd.init()
				})
			},
			logoutHandle() {
				this.$confirm(`确定进行[退出]操作?`, '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$cookie.set('token', '')
					this.$cookie.set('userId', '')
					clearInterval(this.chatNum2)
					clearInterval(this.chatNum)
					this.$router.push({
						name: 'login'
					})

				}).catch(() => {})
			},
			userSelect() {
				let userId = this.$cookie.get('userId')
				this.$http({
					url: this.$http.adornUrl(`sys/user/info`),
					method: 'get',
					params: this.$http.adornParams({})
				}).then(({
					data
				}) => {
					let returnData = data.user;
					
					this.username = returnData.username
				})
			},
			chatSelect() {
				this.$http({
					url: this.$http.adornUrl('chats/count'),
					method: 'get',
					params: this.$http.adornParams({
						'storeId': this.storeId
					})
				}).then(({
					data
				}) => {
					this.code = data.code
					
					console.log('this.chatNum', data.data)
					if (data.data > 0) {
						if (this.errCount != data.data) {
							this.$notify.info({
								title: '消息',
								dangerouslyUseHTMLString: true,
								message: '您有' + data.data + '条未读消息。',
								offset: 80,
								duration: 2500,
								type: "warning"
							});
							this.chatNum = data.data
							this.errCount = data.data
						}
					} else {
						this.chatNum = 0
						this.errCount = 0
					}
					if (this.chatNum == 0) {
						this.isshow = false
					} else {
						this.isshow = true
					}

				})
			},
			notification() {
				let that = this;
				if (!("Notification" in window)) {
					console.log("浏览器不支持消息通知");
					return;
				}
				Notification.requestPermission(function(permission) {});
			},
			chatSelect2() {
				this.$http({
					url: this.$http.adornUrl('chats/count'),
					method: 'get',
					params: this.$http.adornParams({
						'storeId': this.storeId
					})
				}).then(({
					data
				}) => {
					let returnData = data.data;
					if (data.data > 0) {
						this.$notify.info({
							title: '消息',
							dangerouslyUseHTMLString: true,
							message: '您有' + data.data + '条未读消息。',
							offset: 80,
							duration: 2500,
							type: "warning"
						});
					}
				})
			},
			aplayAudio() {
				console.log('语音提示')
				document.getElementById('audio').play()

			},
			dataSelectRz() {
				this.$http({
					url: this.$http.adornUrl('apply/selectApplyList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': 1,
						'limit': 10,
						'status': 1,
						'applyName': '',
						'applyPhone': '',
					})
				}).then(({
					data
				}) => {
					console.log('认证待审核数据',data.data.total)
					if (data.data) {
						this.$cookie.set('numberRz', data.data.total)
					}
			
				})
			},
			dataSelectDp() {
				this.$http({
					url: this.$http.adornUrl('admin/scShop/getAdminShopList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': 1,
						'limit': 10,
						'status': 1,
						'shopName': '',
					})
				}).then(({
					data
				}) => {
					if (data.data) {
						this.$cookie.set('numberDp', data.data.total)
					}
				})
			},
			dataSelectFw() {
				this.$http({ 
					url: this.$http.adornUrl('admin/zfRoomType/getRoomTypeList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': 1,
						'limit': 10,
						'userType': '',
						'dataType': '',
						'status': 1,
						'userName': '',
						'phone': '',
					})
				}).then(({
					data
				}) => {
					if (data.data) {
						this.$cookie.set('numberFw', data.data.total)
					}
				})
			},
		},
		mounted() {
			this.entryName = entryName
			this.userSelect()
			this.notification();
			this.dataSelectFw()
		},
		created() {
			this.chatNum = setInterval(() => {
				var token = this.$cookie.get('token')
				if (token !== '') {
				} else {
					clearInterval(this.chatNum)
				}
			}, 6000)
		},
		beforeDestroy() {
			clearInterval(this.chatNum)
			clearInterval(this.chatNumRz)
			clearInterval(this.chatNumDp)
			clearInterval(this.chatNumFw)
		},
		watch: {
			'chatNum': function() {
				if (this.chatNum > 0) {
				}
			},
		}
	}
</script>
<style scoped="scoped">
	.site-navbar__brand-mini {
		display: none;
	}
</style>
<style>
	.site-sidebar--fold .site-navbar__brand-lg {
		display: none;
	}
	.site-sidebar--fold .site-navbar__brand-mini {
		display: inline;
	}
</style>
