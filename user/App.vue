<script>
	import {
		queryInsert,
		getMessageSign,
		updateClientId,
		selectNewApp
	} from '@/apis/my.js'
	import {
		typeList
	} from '@/apis/pages.js'
	export default {
		onLaunch: function() {
			// #ifdef MP-WEIXIN
			let that = this
			if (!uni.getStorageSync('token')) {
				uni.login({
					provider: 'weixin',
					success: function(loginRes) {
						console.log(loginRes, 'code')

						let data = {
							code: loginRes.code
						}
						that.$Request.get('/app/Login/wxLogin', data).then(res => {
							if (res.code == 0 && res.data) {
								uni.setStorageSync('openId', res.data.open_id)
								uni.setStorageSync('unionId', res.data.unionId)
								uni.setStorageSync('flag', res.data.isPhone)
								uni.setStorageSync('sessionkey', res.data
									.session_key)
								//是否开启小程序自动登录	419
								that.$Request.get('/app/common/type/419').then(rep => {
									if (rep.code == 0 && rep.data) {
										if (rep.data.value == '是' && Number(res.data.isPhone) ==1) {
											//没有登录的时候开始自动登录
											let invitationCode = '';
											if (uni.getStorageSync('invitation')) {
												invitationCode = uni.getStorageSync(
													'invitation')
											}

											let sendData = {
												openId: uni.getStorageSync(
													'openId'),
												unionId: uni.getStorageSync(
													'unionId'),
												userName: '微信用户',
												avatar: '/static/logo.png',
												sex: '', //性别
												inviterCode: invitationCode, //别人登录进来携带你的邀请码
											};
											let postData = {
												openId: sendData
													.openId, //小程序openId
												unionId: sendData
													.unionId, //unionId
												userName: sendData.userName, //微信名称
												avatar: sendData.avatar, //头像
												sex: sendData.sex, //性别
												phone: '',
												inviterCode: sendData.inviterCode,
											};
											that.$Request.postJson(
													'/app/Login/insertWxUser', postData
												)
												.then(ret => {
													uni.hideLoading();
													if (ret.code == 0) {
														uni.setStorageSync('token',
															ret
															.token)
														uni.setStorageSync(
															'userName',
															ret.user.userName)
														uni.setStorageSync(
															'avatar',
															ret.user.avatar)
														uni.setStorageSync('phone',
															ret
															.user.phone)
														uni.setStorageSync(
															'invitationCode',
															ret
															.user
															.invitationCode)
														uni.setStorageSync('sex',
															ret
															.user.sex)
														uni.setStorageSync(
															'userId',
															ret.user.userId)
														uni.setStorageSync(
															'openId',
															ret.user.openId)

													}
												})
										}
									}
								});


							}
						})

					}
				});
			}

			// #endif
			//如果登录了，使用定时器去获取未读消息
			// var inter = setInterval(() => {
			// 	if (uni.getStorageSync('token')) {
			// 		getMessageSign().then(res => {
			// 			if (res.code == 0) {
			// 				let chatCount = res.data.chatCount
			// 				let messageCount = res.data.messageCount

			// 				uni.setStorageSync('messageCount', messageCount)

			// 				let num = chatCount + messageCount
			// 				uni.setStorageSync('TabBarBadge', num)
			// 				// this.$store.commit('setTagNum', num)
			// 				if (num == 0) {
			// 					uni.removeTabBarBadge({
			// 						index: 3
			// 					})
			// 					return;
			// 				}
			// 				uni.setTabBarBadge({
			// 					index: 3,
			// 					text: num + ""
			// 				})
			// 			}
			// 		})

			// 	} else {
			// 		uni.setStorageSync('messageCount', 0)
			// 		uni.setStorageSync('TabBarBadge', 0)
			// 		// this.$store.commit('setTagNum', 0)
			// 		uni.removeTabBarBadge({
			// 			index: 3
			// 		})
			// 	}
			// }, 30000)
			//#ifdef APP-PLUS
			// APP检测更新 具体打包流程可以参考：https://ask.dcloud.net.cn/article/35667
			plus.screen.lockOrientation('portrait-primary'); //竖屏正方向锁定
			//获取是否热更新过
			const updated = uni.getStorageSync('updated'); // 尝试读取storage
			let that = this;
			if (updated.completed === true) {
				// 如果上次刚更新过
				// 删除安装包及安装记录
				console.log('安装记录被删除，更新成功');
				uni.removeSavedFile({
					filePath: updated.packgePath,
					success: res => {
						uni.removeStorageSync('updated');
					}
				});
			} else if (updated.completed === false) {
				uni.removeStorageSync('updated');
				plus.runtime.install(updated.packgePath, {
					force: true
				});
				uni.setStorage({
					key: 'updated',
					data: {
						completed: true,
						packgePath: updated.packgePath
					},
					success: res => {
						console.log('成功安装上次的更新，应用需要重启才能继续完成');
					}
				});
				uni.showModal({
					title: '温馨提示',
					content: '应用将重启以完成更新',
					showCancel: false,
					complete: () => {
						plus.runtime.restart();
					}
				});
			} else {
				//获取当前系统版本信息
				plus.runtime.getProperty(plus.runtime.appid, widgetInfo => {
					//请求后台接口 解析数据 对比版本
					selectNewApp().then(res => {
						// that.$Request.getT('/app/user/selectNewApp').then(res => {
						res = res.data[0];
						if (res.wgtUrl && widgetInfo.version < res.version) {
							let downloadLink = '';
							let androidLink = res.androidWgtUrl;
							let iosLink = res.iosWgtUrl;
							let ready = false;
							//校验是是不是热更新
							if (res.wgtUrl.match(RegExp(/.wgt/))) {
								// 判断系统类型
								if (plus.os.name.toLowerCase() === 'android') {
									console.log('安卓系统');
									if (androidLink && androidLink !== '#') {
										// 我这里默认#也是没有地址，请根据业务自行修改
										console.log('发现下载地址');
										// 安卓：创建下载任务
										if (androidLink.match(RegExp(/.wgt/))) {
											console.log('确认wgt热更新包');
											downloadLink = androidLink;
											ready = true;
										} else {
											console.log('安卓推荐.wgt强制更新，.apk的强制更新请您自行修改程序');
										}
									} else {
										console.log('下载地址是空的，无法继续');
									}
								} else {
									console.log('苹果系统');
									if (iosLink && iosLink !== '#') {
										// 我这里默认#也是没有地址，请根据业务自行修改
										console.log('发现下载地址');
										// 苹果(A)：进行热更新（如果iosLink是wgt更新包的下载地址）判断文件名中是否含有.wgt
										if (iosLink.match(RegExp(/.wgt/))) {
											console.log('确认wgt热更新包');
											downloadLink = iosLink;
											ready = true;
										} else {
											console.log('苹果只支持.wgt强制更新');
										}
									} else {
										console.log('下载地址是空的，无法继续');
									}
								}
								if (ready) {
									console.log('任务开始');
									let downloadTask = uni.downloadFile({
										url: downloadLink,
										success: res => {
											if (res.statusCode === 200) {
												// 保存下载的安装包
												console.log('保存安装包');
												uni.saveFile({
													tempFilePath: res.tempFilePath,
													success: res => {
														const packgePath = res
															.savedFilePath;
														// 保存更新记录到stroage，下次启动app时安装更新
														uni.setStorage({
															key: 'updated',
															data: {
																completed: false,
																packgePath: packgePath
															},
															success: () => {
																console
																	.log(
																		'成功保存记录'
																	);
															}
														});
														// 任务完成，关闭下载任务
														console.log(
															'任务完成，关闭下载任务，下一次启动应用时将安装更新'
														);
														downloadTask.abort();
														downloadTask = null;
													}
												});
											}
										}
									});
								} else {
									console.log('下载地址未准备，无法开启下载任务');
								}
							} else {
								//不是热更新是在线更新 校验是否强制升级
								if (res.method == 'true') {
									uni.showModal({
										showCancel: false,
										confirmText: '立即更新',
										title: '发现新版本',
										content: res.des,
										success: res => {
											if (res.confirm) {
												that.$queue.showLoading('下载中...');
												if (uni.getSystemInfoSync().platform ==
													'android') {
													uni.downloadFile({
														url: androidLink,
														success: downloadResult => {
															if (downloadResult
																.statusCode ===
																200) {
																plus.runtime
																	.install(
																		downloadResult
																		.tempFilePath, {
																			force: false
																		},
																		d => {
																			console
																				.log(
																					'install success...'
																				);
																			plus.runtime
																				.restart();
																		},
																		e => {
																			console
																				.error(
																					'install fail...'
																				);
																		}
																	);
															}
														}
													});
												}
												if (uni.getSystemInfoSync().platform ==
													'ios') {
													plus.runtime.openURL(iosLink, function(
														res) {});
												}
											} else if (res.cancel) {
												console.log('取消');
											}
										}
									});
								} else {
									uni.showModal({
										title: '发现新版本',
										confirmText: '立即更新',
										cancelText: '下次更新',
										content: res.des,
										success: res => {
											if (res.confirm) {
												that.$queue.showLoading('下载中...');
												if (uni.getSystemInfoSync().platform ==
													'android') {
													uni.downloadFile({
														url: androidLink,
														success: downloadResult => {
															if (downloadResult
																.statusCode ===
																200) {
																plus.runtime
																	.install(
																		downloadResult
																		.tempFilePath, {
																			force: false
																		},
																		d => {
																			console
																				.log(
																					'install success...'
																				);
																			plus.runtime
																				.restart();
																		},
																		e => {
																			console
																				.error(
																					'install fail...'
																				);
																		}
																	);
															}
														}
													});
												}
												if (uni.getSystemInfoSync().platform ==
													'ios') {
													plus.runtime.openURL(iosLink, function(
														res) {});
												}
											} else if (res.cancel) {
												console.log('取消');
											}
										}
									});
								}
							}
						}
					});
				});
			}

			//#endif
			console.log('App Launch')
		},
		onShow: function() {
			//用户免费发布次数  308
			typeList('308').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.$queue.setData('maxfabu', res.data.value)
					}
				}
			})
			//关键词过滤  290
			typeList('290').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.$queue.setData('chatSearchKeys', res.data.value)
					}
				}
			})
			//聊天提醒  291
			typeList('291').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.$queue.setData('chatMgsStr', res.data.value)
					}
				}
			})
			//客服类型  296
			typeList('296').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.$queue.setData('kefu', res.data.value)
					}
				}
			})
			//客服微信APPID   297
			typeList('297').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.$queue.setData('kefuAppId', res.data.value)
					}
				}
			})
			//企业客服链接 300
			typeList('300').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.$queue.setData('kefuUrl', res.data.value)
					}
				}
			})
			//客服电话
			typeList('298').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						this.$queue.setData('kefuPhone', res.data.value)
					}
				}
			})

			// //小程序开关
			// typeList('301').then(res => {
			// 	if (res.code == 0) {
			// 		if (res.data && res.data.value) {
			// 			// #ifdef MP-WEIXIN
			// 			this.$queue.setData('XCXIsSelect', res.data.value)
			// 			// #endif
			// 			// #ifndef MP-WEIXIN
			// 			this.$queue.setData('XCXIsSelect', '是')
			// 			// #endif
			// 		}
			// 	}
			// })
			//小程序开关
			typeList('302').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value) {
						// #ifdef MP-WEIXIN
						this.$queue.setData('XCXIsSelect', res.data.value)
						// #endif
						// #ifndef MP-WEIXIN
						this.$queue.setData('XCXIsSelect', '是')
						// #endif
					}
				}
			})
			// #ifdef APP-PLUS
			let userId = this.$queue.getData('userId');
			if (userId) {
				if (uni.getSystemInfoSync().platform == 'android') {
					let clientid = plus.push.getClientInfo().clientid;
					console.log(clientid, userId, '-----')
					let data = {
						clientId: clientid,
						userId: userId
					}
					updateClientId(data).then(res => {})
					// this.$Request.postT('/app/user/updateClientId?clientId=' + clientid + '&userId=' + userId).then(
					// 	res => {});
				}
			}


			//#endif
		},
		onHide: function() {
			console.log('App Hide')
		}
	}
</script>

<style lang="scss">
	/*每个页面公共css */
	@import "uview-ui/index.scss";
	@import 'components/colorui/main.css';
	@import 'components/colorui/icon.css';
</style>