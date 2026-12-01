<template>
  <div class="nf-list-page">
    <div class="nf-detail-back">
      <a href="#" @click.prevent="goBack" class="nf-detail-back__link">
        <icon-svg name="jiantou" class="nf-detail-back__icon"></icon-svg>
        返回
      </a>
      <span class="nf-detail-back__sep">|</span>
      <span class="nf-detail-back__current">修改任务</span>
    </div>
    <div class="nf-page-hero">
      <span class="nf-page-hero__badge">活动派送</span>
      <h2 class="nf-page-hero__title">修改任务</h2>
      <p class="nf-page-hero__desc">编辑活动任务标题、分类、幸运值、封面图与富文本内容</p>
    </div>
    <div class="nf-filter-card">
      <div class="nf-filter-card__head nf-filter-card__head--action">
        <span>基础信息</span>
        <el-button size="mini" type="primary" icon="document" @click="artiReleass">修改任务</el-button>
      </div>
      <div class="nf-filter-card__body">
        <div class="nf-form-row">
          <span class="nf-form-label">任务标题：</span>
          <el-input v-model="title" class="nf-form-input" placeholder="请输入任务标题"></el-input>
        </div>
        <div class="nf-form-row">
          <span class="nf-form-label">任务分类：</span>
          <el-select v-model="classifyId" placeholder="请选择任务分类" class="nf-form-input">
            <el-option v-for="(item,index) in artiCletypes" :key="item.index" :label="item.classifyName" :value="item.id">
            </el-option>
          </el-select>
        </div>
        <div class="nf-form-row">
          <span class="nf-form-label">幸运值：</span>
          <el-input v-model="luckyValue" type="number" class="nf-form-input" placeholder="请输入幸运值"></el-input>
        </div>
        <div class="nf-form-row nf-form-row--top">
          <span class="nf-form-label">标题图片：</span>
          <div class="nf-upload-wrap">
            <el-upload
              v-model="titlePicture"
              :class="{hide:hideUpload}"
              :action="$http.adornUrl('alioss/upload')"
              :limit="1"
              :on-success="handleUploadSuccess"
              list-type="picture-card"
              :on-remove="handleRemove"
              :on-change="handleChange"
            >
              <img v-if="titlePicture" :src="titlePicture" class="nf-upload-preview"/>
              <i v-else class="el-icon-plus"></i>
            </el-upload>
          </div>
        </div>
      </div>
    </div>
    <el-tabs v-model="activeTab" class="nf-list-tabs">
      <el-tab-pane label="任务内容" name="content">
        <div class="nf-table-card nf-tinymce-card">
          <div class="tinymce-content">
            <textarea id="tinymceId" :value="content" class="tinymce-textarea"/>
          </div>
        </div>
      </el-tab-pane>
    </el-tabs>
  </div>
</template>

<script>
    import load from './tinymce-components/dynamicLoadScript'
    import toolbar from './tinymce-components/toolbar'
    import plugins from './tinymce-components/plugins'

    const tinymceCDN = 'https://cdn.jsdelivr.net/npm/tinymce-all-in-one@4.9.3/tinymce.min.js'

    export default {
        name: 'Tinymce',
        data() {
            return {
                activeTab: 'content',
                classifyId: '',
                title: '',
                luckyValue: '',
				titlePicture:'',
				isShow: false,
				hideUpload: false,
				limit:1,
				userId:'',
				id:'',
                hasChange: false,
                hasInit: false,
                tinymceId: 'tinymceId',
                height: 235,
                toolbar: [],
                menubar: 'file edit insert view format table',
                languageTypeList: {
                    'en': 'en',
                    'zh': 'zh_CN'
                },
				artiCletypes: [],
                content: ''
            }
        },
        watch: {
            content(val) {
                if (!this.hasChange && this.hasInit) {
                    this.$nextTick(() => window.tinymce.get(this.tinymceId).setContent(val || ''))
                }
            }
        },
        methods: {
			goBack() {
				this.$router.push({ path: '/missionsye' })
			},
			handleChange(file, fileList){
				this.hideUpload = fileList.length >= this.limit;
			},
			handleRemove(file, fileList) {
				this.hideUpload = fileList.length >= this.limit;
			},
			handleUploadSuccess(file,fileList) {
			  this.titlePicture= file.data
			},
			artiReleass(){
				if (this.title == '') {
				    this.$notify({
				        title: '提示',
				        duration: 1800,
				        message: '请输入任务标题',
				        type: 'warning'
				    });
				    return
				}
				if (this.classifyId == '') {
				    this.$notify({
				        title: '提示',
				        duration: 1800,
				        message: '请选择任务分类',
				        type: 'warning'
				    });
				    return
				}
				if (this.luckyValue == '') {
				    this.$notify({
				        title: '提示',
				        duration: 1800,
				        message: '请选择任务幸运值',
				        type: 'warning'
				    });
				    return
				}
				if (this.content == '') {
				    this.$notify({
				        title: '提示',
				        duration: 1800,
				        message: '请选择任务内容',
				        type: 'warning'
				    });
				    return
				}
				let id = this.$route.query.id
				this.$http({
				  url: this.$http.adornUrl('helpTaskPlatform/updateHelpTaskPlatform'),
				  method: 'post',
				  data: this.$http.adornData({
					 'id':id,
				    'title':this.title,
					'state':this.state,
				    'classifyId':this.classifyId,
				    'content':this.content,
				    'luckyValue':this.luckyValue,
				    'titlePicture':this.titlePicture,
					'createTime' : this.createTime
				  })
				}).then(({data}) => {
					this.dialogFormVisible = false
				    this.$message({
				      message: '修改成功',
				      type: 'success',
				      duration: 1500,
				      onClose: () => {
				        this.$router.push({path: '/missionsye'});
				      }
				    })
				})
			},
            init() {
                load(tinymceCDN, (err) => {
                    if (err) {
                        this.$message.error(err.message)
                        return
                    }
                    this.initTinymce()
                })
				let id = this.$route.query.id
				this.$http({
					url: this.$http.adornUrl('helpTaskPlatform/selectHelpTaskPlatformById'),
					method: 'get',
					params: this.$http.adornParams({
						'id':id
					})
				}).then(({data}) => {
					let returnData = data.data;
					this.title = returnData.title
					this.classifyId = returnData.classifyId
					this.title = returnData.title
					this.state = returnData.state
					this.content = returnData.content
					this.titlePicture = returnData.titlePicture
					this.luckyValue = returnData.luckyValue
					this.createTime = returnData.createTime
				})
            },

            initTinymce() {
                const _this = this
                window.tinymce.init({
                    selector: `#${this.tinymceId}`,
                    images_upload_handler: function (blobInfo, success, failure) {
                        var xhr, formData;

                        xhr = new XMLHttpRequest();
                        xhr.withCredentials = false;
                        xhr.open('POST', "https://tcxxadmin.xianmaxiong.com/sqx_fast/alioss/upload");
                        xhr.onload = function () {
                            var json;

                            if (xhr.status != 200) {
                                failure('HTTP Error: ' + xhr.status);
                                return;
                            }
                            json = xhr.responseText;
                            if (json == "" || json == null) {
                                failure('Invalid JSON: ' + xhr.responseText);
                                return;
                            }
                            success(json);
                        };
                        formData = new FormData();
                        formData.append('file', blobInfo.blob(), blobInfo.filename());
                        xhr.send(formData);
                    },
                    language: this.languageTypeList['zh'],
                    height: this.height,
                    body_class: 'panel-body ',
                    object_resizing: false,
                    toolbar: this.toolbar.length > 0 ? this.toolbar : toolbar,
                    plugins,
                    menubar: this.menubar,
                    end_container_on_empty_block: true,
                    powerpaste_word_import: 'clean',
                    code_dialog_height: 450,
                    code_dialog_width: 1000,
                    advlist_bullet_styles: 'square',
                    advlist_number_styles: 'default',
                    imagetools_cors_hosts: ['www.tinymce.com', 'codepen.io'],
                    default_link_target: '_blank',
                    link_title: false,
                    imagetools_toolbar: 'rotateleft rotateright | flipv fliph | editimage imageoptions',
                    nonbreaking_force_tab: true,
                    init_instance_callback: editor => {
                        if (_this.content) {
                            editor.setContent(_this.content)
                        }
                        _this.hasInit = true
                        editor.on('NodeChange Change KeyUp SetContent', () => {
                            this.hasChange = true
                            this.content = editor.getContent()
                        })
                    },
                    setup(editor) {
                        editor.on('FullscreenStateChanged', (e) => {
                            _this.fullscreen = e.state
                        })
                    }
                })
            },
            destroyTinymce() {
                const tinymce = window.tinymce.get(this.tinymceId)
                if (this.fullscreen) {
                    tinymce.execCommand('mceFullScreen')
                }
                if (tinymce) {
                    tinymce.destroy()
                }
            },
			classifySelect () {
			  this.tableDataLoading = true
			  this.$http({
				url: this.$http.adornUrl('platformClassify/selectClassifyList'),
				method: 'get',
				params: this.$http.adornParams({
				})
			  }).then(({data}) => {
					this.tableDataLoading = false
					let returnData = data.data;
					this.artiCletypes = returnData
			  })
			},
        },
        mounted() {
            this.init()
			this.classifySelect()
        },
        beforeDestroy() {
            this.destroyTinymce()
        },
        activated() {
            if (window.tinymce) {
                this.initTinymce()
            }
        },
        deactivated() {
            this.destroyTinymce()
        }
    }
</script>

<style scoped="scoped">
  .nf-list-page {
    padding: 0;
  }

  .nf-detail-back {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 12px;
    font-size: 14px;
  }

  .nf-detail-back__link {
    display: inline-flex;
    align-items: center;
    gap: 4px;
    color: #1a2433;
    text-decoration: none;
  }

  .nf-detail-back__link:hover {
    opacity: 0.85;
  }

  .nf-detail-back__icon {
    width: 1.2em;
    height: 1.2em;
  }

  .nf-detail-back__sep {
    color: #D9D9D9;
  }

  .nf-detail-back__current {
    font-size: 16px;
    font-weight: 500;
    color: #1A2433;
  }

  .nf-page-hero__badge {
    display: inline-flex;
    align-items: center;
    padding: 2px 8px;
    font-size: 12px;
    font-weight: 500;
    color: #1a2433;
    background: #f9fffe;
    border-radius: 6px;
    margin-bottom: 8px;
  }

  .nf-page-hero__title {
    margin: 0 0 6px;
    font-size: 18px;
    font-weight: 600;
    color: #1A2433;
    line-height: 1.4;
  }

  .nf-page-hero__desc {
    margin: 0;
    font-size: 13px;
    color: #909399;
    line-height: 1.5;
  }

  .nf-filter-card__head--action {
    display: flex;
    align-items: center;
    justify-content: space-between;
  }

  .nf-form-row {
    display: flex;
    align-items: center;
    margin-bottom: 12px;
  }

  .nf-form-row--top {
    align-items: flex-start;
  }

  .nf-form-label {
    flex-shrink: 0;
    width: 120px;
    padding-right: 12px;
    font-size: 14px;
    color: #303133;
    text-align: right;
    line-height: 32px;
  }

  .nf-form-row--top .nf-form-label {
    line-height: 1.5;
    padding-top: 6px;
  }

  .nf-form-input {
    width: 320px;
    max-width: 100%;
  }

  .nf-upload-wrap {
    flex: 1;
  }

  .nf-upload-preview {
    width: 100%;
    height: 100%;
    border-radius: 4px;
    object-fit: cover;
  }

  .nf-list-tabs {
    margin-bottom: 0;
  }

  .nf-list-tabs /deep/ .el-tabs__header {
    margin-bottom: 0;
    background: #fff;
    border-radius: 8px 8px 0 0;
    padding: 0 16px;
    border: 1px solid #E8EAED;
    border-bottom: none;
    box-shadow: 0 1px 4px rgba(0, 0, 0, 0.06);
  }

  .nf-list-tabs /deep/ .el-tabs__content {
    overflow: visible;
  }

  .nf-list-tabs .nf-table-card {
    margin-bottom: 0;
    border-radius: 0 0 8px 8px;
    margin-top: 0;
  }

  .nf-tinymce-card {
    padding: 16px;
  }

  .tinymce-content {
    position: relative;
    line-height: normal;
  }

  .tinymce-content /deep/ .mce-fullscreen {
    z-index: 10000;
  }

  .tinymce-textarea {
    visibility: hidden;
    z-index: -1;
  }

  .hide /deep/ .el-upload--picture-card {
    display: none;
  }
</style>
