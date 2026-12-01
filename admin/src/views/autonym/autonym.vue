<template>
	<div class="nf-list-page">
		<div class="nf-page-hero">
			<span class="nf-page-hero__badge">房源管理</span>
			<h2 class="nf-page-hero__title">房源列表</h2>
			<p class="nf-page-hero__desc">管理房源发布、审核、上下架与推荐，支持筛选查询与新增编辑</p>
		</div>
		<div class="nf-filter-card">
			<div class="nf-filter-card__head">筛选条件</div>
			<div class="nf-filter-card__body">
				<div class="nf-filter-row">
					<div class="nf-filter-item">
						<span class="nf-filter-item__label">状态：</span>
						<el-select v-model="status" class="nf-filter-select" @change="select()">
							<el-option v-for="(item,index) in statesnum" :key="index" :label="item.label"
								:value="item.value">
							</el-option>
						</el-select>
					</div>
					<div class="nf-filter-item">
						<span class="nf-filter-item__label">用户昵称：</span>
						<el-input v-model="userNameT" class="nf-filter-input" placeholder="请输入用户昵称"
							@keydown.enter.native="select">
						</el-input>
					</div>
					<div class="nf-filter-item">
						<span class="nf-filter-item__label">手机号：</span>
						<el-input v-model="phoneT" class="nf-filter-input" placeholder="请输入手机号"
							@keydown.enter.native="select">
						</el-input>
					</div>
					<div class="nf-filter-item nf-filter-item--actions">
						<el-button icon="document" size="mini" type="primary" @click="select">查询</el-button>
						<el-button icon="document" size="mini" type="primary" @click="cleans">重置</el-button>
						<el-button icon="document" size="mini" type="primary"
							:disabled="!isAuth('autonym:add')" @click="addBtn(1)">添加</el-button>
					</div>
				</div>
			</div>
		</div>
		<el-tabs v-model="activeName" @tab-click="handleClick" class="nf-list-tabs">
			<el-tab-pane label="房源列表" name="first">
				<div class="nf-table-card">
				<el-table v-loading="tableDataLoading" :data="tableData.records" height="600px">
					<el-table-column label="编号" prop="typeId" width="80" fixed="left">
					</el-table-column>
					<!-- <el-table-column label="租赁类型" prop="dataType" width="80" fixed="left">
						<template slot-scope="scope">
							<span v-if="scope.row.dataType == 1">整租</span>
							<span v-if="scope.row.dataType == 2">合租</span>
							<span v-if="scope.row.dataType == 3">长租</span>
							<span v-if="scope.row.dataType == 4">短租</span>
							<span v-if="scope.row.dataType == 5">公寓</span>
						</template>
					</el-table-column>
					<el-table-column label="发布类型" prop="userType">
						<template slot-scope="scope">
							<div v-if="scope.row.userType==1">用户发布</div>
							<div v-if="scope.row.userType==2">企业发布</div>
						</template>
					</el-table-column> -->
					<el-table-column label="标题" prop="title" width="230">
					</el-table-column>
					<el-table-column label="用户昵称" prop="realName">
						<template slot-scope="scope">
							<span class="nf-link-text" @click="updates(scope.row)">{{
									scope.row.userName ? scope.row.userName : '未绑定'
								}}</span>
						</template>
					</el-table-column>
					<el-table-column label="用户手机号" prop="phone">
						<template slot-scope="scope">
							<span v-if="scope.row.phone">{{ scope.row.phone }}</span>
						</template>
					</el-table-column>
					<el-table-column label="用户头像" prop="avatar" width="100">
						<template slot-scope="scope">
							<div v-if="scope.row.avatar == null || scope.row.avatar == ''">
								暂无图片
							</div>
							<div v-if="scope.row.avatar" style="display:flex;flex-wrap: wrap;">
								<el-popover placement="top-start" title="" trigger="hover">
									<img slot="reference" :src="scope.row.avatar" alt=""
										style="width: 50px; height: 50px">
									<img :src="scope.row.avatar" alt="" style="width: 200px; height: auto">
								</el-popover>
							</div>
						</template>
					</el-table-column>
					<!-- <el-table-column label="首页图" prop="titleImg" width="100">
						<template slot-scope="scope">
							<div v-if="scope.row.titleImg == null || scope.row.titleImg == ''">
								暂无图片
							</div>
							<div v-if="scope.row.titleImg" style="display:flex;flex-wrap: wrap;">
								<el-popover placement="top-start" title="" trigger="hover">
									<img slot="reference" :src="scope.row.titleImg" alt=""
										style="width: 50px; height: 50px">
									<img :src="scope.row.titleImg" alt="" style="width: 200px; height: auto">
								</el-popover>
							</div>
						</template>
					</el-table-column> -->
					<!-- <el-table-column label="轮播图" prop="rotationImg" width="230">
						<template slot-scope="scope">
							<div v-if="scope.row.rotationImg == null || scope.row.rotationImg == ''">
								暂无图片
							</div>
							<div v-if="scope.row.titleImg">
								<el-popover v-for="(item,index) in scope.row.rotationImg.split(',')" :key="index"
									placement="top-start" style="margin-right: 5px" title="" trigger="hover">
									<img slot="reference" :src="item" alt=""
										style="width: 50px; height: 50px;margin: 3px;">
									<img :src="item" alt="" style="width: 200px; height: 200px">
								</el-popover>
							</div>
						</template>
					</el-table-column> -->
					<el-table-column label="室内图片" prop="roomImg" width="230">
						<template slot-scope="scope">
							<div v-if="scope.row.roomImg == null || scope.row.roomImg == ''">
								暂无图片
							</div>
							<div v-if="scope.row.roomImg">
								<el-popover v-for="(item,index) in scope.row.roomImg.split(',')" :key="index"
									placement="top-start" style="margin-right: 5px" title="" trigger="hover">
									<img slot="reference" :src="item" alt=""
										style="width: 50px; height: 50px;margin: 3px;">
									<img :src="item" alt="" style="width: 200px; height: auto">
								</el-popover>
							</div>
						</template>
					</el-table-column>
					<el-table-column prop="roomVideoUrl" label="发布视频" width="360">
						<template slot-scope="scope">
							<div>
								<div  v-if="scope.row.roomVideoUrl">
									<div v-for="(item,index) in scope.row.roomVideoUrl.split(',')" :key="index" style="display: inline-block;">
										<video style="width: 100px;height: 100px;margin: 5px;"  :src="item"
											type="audio/wav" controls="controls"></video>
									</div>
								</div>
								<span v-else>暂无视频</span>
							</div>
						</template>
					</el-table-column>
					<el-table-column label="地址" prop="province" width="230">
						<template slot-scope="scope">
							<span>{{ scope.row.province + '' + scope.row.city + '' + scope.row.district+ '' +scope.row.address }}</span>
						</template>
					</el-table-column>
					<el-table-column label="地铁" prop="metro">
					</el-table-column>
					<el-table-column label="街道" prop="street">
					</el-table-column>
					<el-table-column label="经纬度" prop="province" width="230">
						<template slot-scope="scope">
							<div>经度：{{ scope.row.lng }}</div>
							<div>纬度：{{ scope.row.lat }}</div>
						</template>
					</el-table-column>
					<el-table-column label="付款方式" prop="payWay" width="200">
					</el-table-column>
					<!-- <el-table-column label="租金包含费用" prop="containCost">
					</el-table-column> -->
					<el-table-column label="面积(单位:m²)" prop="roomArea">
					</el-table-column>
					<!-- <el-table-column label="看房时间" prop="checkRoomTime">
					</el-table-column> -->
					<el-table-column label="房型-室" prop="bedroomCount">
					</el-table-column>
					<el-table-column label="房型-厅" prop="livingRoomCount">
					</el-table-column>
					<el-table-column label="房型-卫" prop="toiletCount">
					</el-table-column>
					<!-- <el-table-column label="朝向" prop="toward">
					</el-table-column> -->
					<el-table-column label="总楼层" prop="maxFloor">
					</el-table-column>
					<el-table-column label="楼层" prop="floor">
					</el-table-column>
					<el-table-column label="月租金(元)" prop="money">
					</el-table-column>
					
					<el-table-column label="审核备注" prop="examineRemarks">
					</el-table-column>
					<el-table-column label="封禁备注" prop="banRemarks">
					</el-table-column>
					
					<el-table-column label="配套设施" prop="bedroomFacilities" width="200">
					</el-table-column>
					<el-table-column label="房型-亮点" prop="commonFacilities" width="200">
					</el-table-column>
					<el-table-column label="房源描述" prop="zfDescribe" width="230">
						<template slot-scope="scope">
							<div v-if="scope.row.zfDescribe">
								<el-popover placement="top-start" style="margin-right: 5px" title="" trigger="hover">
									<div style="display: -webkit-box;-webkit-box-orient: vertical;-webkit-line-clamp: 3;overflow: hidden;max-height:80px;" slot="reference">{{scope.row.zfDescribe}}</div>
									<div style="width: 500px;height: auto;">{{scope.row.zfDescribe}}</div>
									
								</el-popover>
							</div>
						</template>
					</el-table-column>
					<el-table-column label="浏览量" prop="browseCount">
					</el-table-column>
					<el-table-column label="现库存" prop="inventory">
					</el-table-column>
					<el-table-column label="总库存" prop="sumInventory">
					</el-table-column>
					<el-table-column label="创建时间" prop="createTime">
					</el-table-column>
					<el-table-column label="是否推荐" prop="status" fixed="right">
						<template slot-scope="scope">
							<el-switch :disabled="scope.row.status===3" v-model="scope.row.isRecommend"
								active-color="#13ce66" inactive-color="#ff4949" :active-value="1" inactive-value="0"
								@change="change(scope.row.typeId)">
							</el-switch>
						</template>
					</el-table-column>
					<el-table-column label="是否上下架" prop="isEnable"  fixed="right">
						<template slot-scope="scope">
							<el-switch v-model="scope.row.isEnable" @change="changeTj(scope.row.isEnable,scope.row)"
								:active-value="openValue" :inactive-value="closeValue" active-color="#13ce66"
								inactive-color="#ff4949">
							</el-switch>
						</template>
					</el-table-column>
					<el-table-column fixed='right' label="状态" prop="checkCertification" width="80">
						<template slot-scope="scope"> 
							<span v-if="scope.row.status == 1">待审核</span>
							<span v-if="scope.row.status == 2">审核通过</span>
							<span v-if="scope.row.status == 3">审核拒绝</span>
							<span v-if="scope.row.status == 4">已封禁</span>
							<span v-if="scope.row.status == 5">已租赁</span>
						</template>
					</el-table-column>
					<el-table-column fixed='right' label="操作" width="180">
						<template slot-scope="scope">
							<el-button :disabled="scope.row.status !== 1 || !isAuth('autonym:jujue')" size="mini"
								style='margin:5px;' type="primary" @click="refuseClick(scope.row)">
								拒绝
							</el-button>
							<el-button :disabled="scope.row.status !== 1 || !isAuth('autonym:tongguo')" size="mini"
								style='margin:5px;' type="primary" @click="passClicks(scope.row)">通过
							</el-button>
							<el-button icon="document" size="mini" style='margin:5px;' type="primary"
								@click="addBtn(2,scope.row)" :disabled="!isAuth('autonym:update')">修改
							</el-button>
							<el-button icon="document" size="mini" plain style='margin:5px;' type="danger"
								@click="deleteBtn(scope.row)" :disabled="!isAuth('autonym:delete')">删除
							</el-button>
							<el-button size="mini" type="danger" style='margin:5px;'  v-if="scope.row.status == 2"
								:disabled="!isAuth('autonym:fengjin')" @click="updateBans(scope.row)">封禁</el-button>
							<el-button size="mini" type="danger" style='margin:5px;' plain v-if="scope.row.status == 4"
								:disabled="!isAuth('autonym:fengjin')" @click="updateBansJ(scope.row)">解封</el-button>
						</template>
					</el-table-column>
				</el-table>
				<div class="nf-table-card__pagination">
					<el-pagination :current-page="page" :page-size="limit" :page-sizes="[10, 20, 30, 50, 100]"
						:total="tableData.total" layout="total,sizes, prev, pager, next,jumper"
						@size-change="handleSizeChange" @current-change="handleCurrentChange">
					</el-pagination>
				</div>
				</div>
			</el-tab-pane>
		</el-tabs>
			<!-- 审核拒绝弹框 -->
			<el-dialog :visible.sync="dialogFormVisible" center title="审核拒绝">
				<div style="margin-bottom: 10px;">
					<span
						style="width: 200px;display: inline-block;text-align: right;position: relative;top: -70px;">拒绝理由：</span>
					<el-input v-model="content" :rows="4" placeholder="请输入拒绝理由" style="width:50%;" type="textarea">
					</el-input>
				</div>
				<div slot="footer" class="dialog-footer">
					<el-button @click="dialogFormVisible = false">取 消</el-button>
					<el-button type="primary" @click="refuseto()">确 定</el-button>
				</div>
			</el-dialog>
			<!-- 添加、修改弹框 -->
			<el-dialog :title="titles" :visible.sync="dialogFormVisibleR" center width="80%">
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">发布人：</span>
					<el-input v-model="nickName1" @focus="userselect" style="width:50%;" placeholder="请选择发布人">
					</el-input>
				</div>
				<!-- <div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">服务分类：</span>
					<el-select v-model="classId" style="width:50%;" @change="selectAu()">
						<el-option v-for="item in classListA" :key="item.classId" :label="item.className"
							:value="item.classId">
						</el-option>
					</el-select>
				</div> -->
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">标题：</span>
					<el-input style="width:50%;" v-model="dataTitle" type="text" placeholder="请输入标题"></el-input>
				</div>
				<!-- <div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">封面图：</span>
					<div style="display: inline-block;">
						<el-upload class="avatar-uploader" v-model="titleImg"
							:action="$http.adornUrl('alioss/upload')" :show-file-list="false"
							:on-success="handleAvatarSuccess1">
							<img v-if="titleImg" :src="titleImg" class="avatar" style="width: 148px;height: 148px;" />
							<i v-else class="el-icon-plus avatar-uploader-icon"
								style="border: 1px dashed #c0ccda;line-height: 148px;width: 148px;height: 148px;font-size: 28px;color: #8c939d"></i>
						</el-upload>
					</div>
				</div> -->
				<!-- <div style="margin-bottom: 10px;display: flex;align-items: center;">
					<span style="width: 200px;display: inline-block;text-align: right;">轮播图：</span>
					<div style="display: flex;flex-wrap: wrap;">
						<div class="imgs" v-for="(item,index) in rotationImg" :key="index">
							<img width="100%" class="images" height="100%" :src="item" alt="">
							<span class="dels">
								<i class="el-icon-delete" @click="clear1(index)"></i>
							</span>
						</div>
						<div class="imgs">
							<el-upload :action="$http.adornUrl('alioss/upload')"
								list-type="picture-card" :show-file-list="false" :on-success="handleUploadSuccess3"
								:on-progress="onprogress1">
								<el-progress v-if="percentage1>0 && percentage1<100" type="circle"
									:percentage="percentage1"></el-progress>
								<i v-else class="el-icon-plus"></i>
							</el-upload>
						</div>
					</div>
				</div> -->
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">月租金(元)：</span>
					<el-input style="width:50%;" v-model="money" type="text"
						placeholder="请输入月租金(元)"></el-input>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">支付类型：</span>
					<el-radio-group v-model="payWay">
						<el-radio v-for="(it,index3) in fukuanData" :key="index3" :label="it.value">{{it.value}}</el-radio>
					</el-radio-group>
				</div>
				<!-- <div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">租金包含费用：</span>
					<el-checkbox-group v-model="containCost"
						style="display: inline-block;" @change="duoxian(item,index)">
						<el-checkbox v-for="(it,index1) in zujinbaohanData" :key="index1"
							:label="it.value">{{it.value}}</el-checkbox>
					</el-checkbox-group>
				</div> -->
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">面积(单位:m²)：</span>
					<el-input style="width:50%;" v-model="roomArea" type="number" placeholder="请输入面积(单位:m²)"></el-input>
				</div>
				<!-- <div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">看房时间：</span>
					<el-radio-group v-model="checkRoomTime">
						<el-radio v-for="(it,index3) in kanfangtimeData" :key="index3" :label="it.value">{{it.value}}</el-radio>
					</el-radio-group>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">入住时间：</span>
					<el-date-picker style="width: 50%;" v-model="checkTime"
						align="right" type="date" format="yyyy-MM-dd" value-format="yyyy-MM-dd"
						placeholder="选择入住时间">
					</el-date-picker>
				</div> -->
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">房型-室：</span>
					<el-radio-group v-model="bedroomCount">
						<el-radio v-for="(it,index3) in shishuliangData" :key="index3" :label="it.value">{{it.value}}</el-radio>
					</el-radio-group>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">房型-厅：</span>
					<el-radio-group v-model="livingRoomCount">
						<el-radio v-for="(it,index3) in tingshuliangData" :key="index3" :label="it.value">{{it.value}}</el-radio>
					</el-radio-group>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">房型-卫：</span>
					<el-radio-group v-model="toiletCount">
						<el-radio v-for="(it,index3) in weishuliangData" :key="index3" :label="it.value">{{it.value}}</el-radio>
					</el-radio-group>
				</div>
				<!-- <div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">朝向：</span>
					<el-radio-group v-model="toward">
						<el-radio v-for="(it,index3) in chaoxiangData" :key="index3" :label="it.value">{{it.value}}</el-radio>
					</el-radio-group>
					
				</div> -->
				<div style="margin-bottom: 10px;display: flex;align-items: center;">
					<span style="width: 200px;display: inline-block;text-align: right;">室内图片：</span>
					<div style="display: flex;flex-wrap: wrap;">
						<div class="imgs" v-for="(item,index) in roomImg" :key="index">
							<img width="100%" class="images" height="100%" :src="item" alt="">
							<span class="dels">
								<i class="el-icon-delete" @click="clear1(index)"></i>
							</span>
						</div>
						<div class="imgs">
							<el-upload :action="$http.adornUrl('alioss/upload')"
								list-type="picture-card" :show-file-list="false" :on-success="handleUploadSuccess4"
								:on-progress="onprogress4">
								<el-progress v-if="percentage4>0 && percentage4<100" type="circle"
									:percentage="percentage4"></el-progress>
								<i v-else class="el-icon-plus"></i>
							</el-upload>
						</div>
					</div>
				</div>
				<div style="margin-bottom: 10px;display: flex;align-items: center;">
					<span style="width: 200px;display: inline-block;text-align: right;">视频：</span>
					<div style="display: flex;flex-wrap: wrap;">
						<div style="display: inline-block;" v-if="roomVideoUrl&&roomVideoUrl!=''">
							<video style="width: 200px;height: 100px;margin: 5px;"  :src="roomVideoUrl"
								type="audio/wav" controls="controls"></video>
						</div>
						<el-upload style="display: inline-block;margin-left: 10px;" class="upload-demo" v-model="roomVideoUrl" :action="$http.adornUrlUp('alioss/upload')"
							:show-file-list="false" :on-success="videoSuccess1" :before-upload="beforeVideoUpload"
							:on-progress="handlePreviewV">
							<el-button size="small" type="primary" v-loading="tableDataLoading5">点击上传</el-button>
							
						</el-upload>
						<el-button size="small" type="warning" @click="videoDelete" style="height: 32px;margin-left: 10px;">重置</el-button>
					</div>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">总楼层：</span>
					<el-input style="width:50%;" v-model="maxFloor" type="number" placeholder="请输入总楼层"></el-input>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">楼层：</span>
					<el-input style="width:50%;" v-model="floor" type="number" placeholder="请输入楼层"></el-input>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">配套设施：</span>
					<div style="margin-left: 200px;">
						<el-checkbox-group v-model="bedroomFacilities"
							style="display: inline-block;" @change="duoxian(item,index)">
							<el-checkbox v-for="(it,index1) in woshiData" :key="index1"  style="margin: 5px;"
								:label="it.value">{{it.value}}</el-checkbox>
						</el-checkbox-group>
					</div>
					
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">房型-亮点：</span>
					<div style="margin-left: 200px;" >
						<el-checkbox-group v-model="commonFacilities" @change="duoxian(item,index)">
							<el-checkbox v-for="(it,index1) in gonggongData" :key="index1" style="margin: 5px;"
								:label="it.value">{{it.value}}</el-checkbox>
						</el-checkbox-group>
					</div>
					
				</div>
				
				<div style="margin-bottom: 10px;position: relative;">
					<span style="width: 200px;text-align: right;position:absolute;top: 0;">房源描述：</span>
					<el-input style="width:50%;margin-left: 200px;" v-model="zfDescribe" type="textarea" :rows="5" placeholder="请输入房源描述"></el-input>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">现库存：</span>
					<el-input style="width:50%;" v-model="inventory" type="text"
						placeholder="请输入现库存"></el-input>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">总库存：</span>
					<el-input style="width:50%;" v-model="sumInventory" type="text"
						placeholder="请输入总库存"></el-input>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">房源地区：</span>
					<el-select v-model="shengparentId" style="width:150px;" @change="dataSelectShi()">
						<el-option v-for="(item,index) in shengDatas" :key="index" :label="item.name" placeholder="请选择省"
							:value="item.infoId">
						</el-option>
					</el-select>
					<el-select v-model="shiparentId" style="width:150px;margin-left: 10px;" @change="dataSelectQu()">
						<el-option v-for="(item,index) in shiDatas" :key="index" :label="item.name" placeholder="请选择市"
							:value="item.infoId">
						</el-option>
					</el-select>
					<el-select v-model="quparentId" style="width:150px;margin-left: 10px;" @change="dataSelectQy()">
						<el-option v-for="(item,index) in quDatas" :key="index" :label="item.name" placeholder="请选择区县"
							:value="item.infoId">
						</el-option>
					</el-select>
					<!-- <el-cascader style="width:50%" size="large" :options="options" ref="cascaderAddr" filterable remote
						v-model="storeAddress" :placeholder="storeAddre" @change="handleChange55" :value="storeAddre">
					</el-cascader> -->
				</div>
				<!-- quyuDatas:[],
				ditieDatas:[], -->
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">附近地铁：</span>
					<!-- <el-input style="width:50%;" v-model="metro" type="text" placeholder="请输入地铁"></el-input> -->
					<el-select v-model="metroIs" style="width:150px;" @change="dataSelectDtx()">
						<el-option v-for="(item,index) in ditieDatas" :key="index" :label="item.name" placeholder="请选择地铁线路"
							:value="item.infoId">
						</el-option>
					</el-select>
					<el-select v-model="metro2" style="width:150px;">
						<el-option v-for="(item,index) in ditiezhanDatas" :key="index" :label="item.name" placeholder="请选择地铁站"
							:value="item.name">
						</el-option>
					</el-select>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">所属街道：</span>
					<!-- <el-input style="width:50%;" v-model="street" type="text" placeholder="请输入街道"></el-input> -->
					<el-select v-model="street" style="width:150px;width:50%;">
						<el-option v-for="(item,index) in quyuDatas" :key="index" :label="item.name" placeholder="请选择街道"
							:value="item.name">
						</el-option>
					</el-select>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">详细地址：</span>
					<el-input style="width:50%;" v-model="address" @keydown.enter.native="phoneSelect" type="text" placeholder="请输入详细地址"></el-input>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">纬度：</span>
					<el-input v-model="latitude" style="width:50%;" placeholder="请输入纬度" disabled></el-input>
				</div>
				<div style="margin-bottom: 10px;">
					<span style="width: 200px;display: inline-block;text-align: right;">经度：</span>
					<el-input v-model="longitude" style="width:50%;" placeholder="请输入经度" disabled></el-input>
				</div>
				<div>
					<div id="container1" style="width:80%;height:500px;margin-left: 10%;"></div>
				</div>
				<div slot="footer" class="dialog-footer">
					<el-button @click="dialogFormVisibleR = false">取 消</el-button>
					<el-button type="primary" @click="refusetoUp()">确 定</el-button>
				</div>
			</el-dialog>
			<!-- 用户列表 -->
			<el-dialog title="用户列表" :visible.sync="dialogFormVisible3" center>
				<div style="margin:2% 0;display: inline-block;">
					<el-input style="width: 150px;" @keydown.enter.native="userclick" clearable placeholder="请输入手机号"
						v-model="phone1"></el-input>&nbsp;&nbsp;&nbsp;&nbsp;
					<el-input style="width: 150px;" @keydown.enter.native="userclick" clearable placeholder="请输入昵称"
						v-model="nickName2"></el-input>
					<el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="userclick">
						查询
					</el-button>
					<el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="userclose">
						重置
					</el-button>
				</div>
				<el-table width="780px" v-loading="tableDataLoading4" :data="userIds.records">
					<el-table-column fixed prop="nickName" width="220" label="昵称">
						<template slot-scope="scope">
							<span style="color: #f56c6c;">{{scope.row.userName ? scope.row.userName : '未设置'}}</span>
						</template>
					</el-table-column>
					<el-table-column prop="phone" width="220" label="手机号">
						<template slot-scope="scope">
							<span>{{scope.row.phone ? scope.row.phone : '未绑定'}}</span>
						</template>
					</el-table-column>
					<el-table-column prop="createTime" width="220" label="创建时间">
					</el-table-column>
					</el-table-column>
					<el-table-column label="操作" fixed='right' width="120">
						<template slot-scope="scope">
							<el-button size="mini" type="primary" @click="confirm(scope.row)">确定
							</el-button>
						</template>
					</el-table-column>
				</el-table>
				<div style="text-align: center;margin-top: 10px;">
					<el-pagination @size-change="handleSizeChange2" @current-change="handleCurrentChange2"
						:page-sizes="[5, 10, 15, 20]" :page-size="limitU" :current-page="pageU"
						layout="total,sizes, prev, pager, next,jumper" :total="userIds.total">
					</el-pagination>
				</div>
			</el-dialog>
			<el-dialog title="封禁服务" :visible.sync="dialogVisibleBan" width="30%">
				<el-form ref="form" label-width="80px">
					<el-form-item label="封禁理由">
						<el-input v-model="banRemark" type="textarea" :rows="3" placeholder="请输入封禁理由"></el-input>
					</el-form-item>

				</el-form>
				<span slot="footer" class="dialog-footer">
					<el-button @click="dialogVisibleBan = false">取 消</el-button>
					<el-button type="primary" @click="updateBan()">确 定</el-button>
				</span>
			</el-dialog>
	</div>
</template>

<script>
	import {
		provinceAndCityData,
		regionData,
		provinceAndCityDataPlus,
		regionDataPlus,
		CodeToText,
		TextToCode
	} from 'element-china-area-data'
	import {
		jsonp
	} from 'vue-jsonp'
	var geocoder, map, markersArray = [];
	export default {
		data() {
			return {
				limit: 10,
				page: 1,
				dataTitleT: '',
				userNameT: '',
				phoneT: '',
				content: '',
				status: '',
				cityT:'',
				screen: '',
				statesnum2: [{
						value: '',
						label: '全部'
					},{
						value: 1,
						label: '用户发布'
					},
					{
						value: 2,
						label: '企业发布'
					}
				],
				statesnum: [{ // 1待审核 2审核通过 3审核未通过 4已封禁 5已租赁
						value: '',
						label: '全部'
					},
					// {
					// 	value: 0,
					// 	label: '待提交'
					// }, 
					{
						value: 1,
						label: '待审核'
					}, {
						value: 2,
						label: '上架中'
					}, {
						value: 3,
						label: '已拒绝'
					}, {
						value: 4,
						label: '已封禁'
					}, {
						value: 5,
						label: '已租赁'
					}
				],
				classIdT: '',
				classList: [{
					classId: '',
					className: '全部'
				},
				{
					classId: 1,
					className: '整租'
				},
				{
					classId: 2,
					className: '合租'
				},
				{
					classId: 3,
					className: '长租'
				},
				{
					classId: 4,
					className: '短租'
				},
				{
					classId: 5,
					className: '公寓'
				},
				],

				nickName: '',
				activeName: 'first',
				tableDataLoading: false,
				dialogFormVisible: false,
				tableData: {},
				checkBoxData: [], //多选框选择的值
				activeName: 'first',
				openValue: 1,
				closeValue: 0,
				// 添加、修改
				classListA: [
					{
						classId: 1,
						className: '整租'
					},
					{
						classId: 2,
						className: '合租'
					},
					{
						classId: 3,
						className: '长租'
					},
					{
						classId: 4,
						className: '短租'
					},
					{
						classId: 5,
						className: '公寓'
					},
				],
				titles: '添加服务',
				dialogFormVisibleR: false,
				phone: '', //联系方式
				
				label: [], //标签
				classId: '', //类型分类id
				dataType:'',//类型：1整租 2合租 3长租 4短租 5公寓
				titleImg: '', //首页图
				dataTitle: '', //标题
				rotationImg: [], //轮播图
				province: '', //省
				city: '', //市
				district: '', //县
				address:'',//详细地址
				money:'',//金额
				payWay:'',//支付方式：押一付三等
				containCost:[],//租金包含费用，如：水费,电费,燃气费
				roomArea:'',//面积(单位:m²)
				checkRoomTime:'',//看房时间
				checkTime:'',//入住时间
				bedroomCount:'',//房型-室
				livingRoomCount:'',//房型-厅
				toiletCount:'',//房型-卫
				toward:'',//朝向(字典)
				roomImg:[],//房型图片
				roomVideoUrl:'',//视频
				commonFacilities:[],//房型-亮点
				tableDataLoading5:false,
				
				maxFloor:'',//总楼层
				floor:'',//楼层
				zfDescribe:'',
				metro1:'',
				metro2:'',
				street:'',
				bedroomFacilities:[],//卧室设施，如：暖气,床,冰箱,空调
				commonFacilities:[],//公共设施，如：洗衣机,冰箱,沙发
				lng:'',//经度
				lat:'',//纬度
				longitude: '', //维度
				latitude: '', //经度
				storeAddress: [],
				storeAddre: '请选择城市',
				options: regionData,
				fukuanData:[],//付款方式
				zujinbaohanData:[],//租金包含费用
				kanfangtimeData:[],//看房时间
				chaoxiangData:[],//朝向
				woshiData:[],//卧室设施
				gonggongData:[],//房型-亮点
				shishuliangData:[],//房型-室数量
				tingshuliangData:[],//房型-厅数量
				weishuliangData:[],//房型-卫数量
				
				
				priceInfo: '', //价格信息,这里不是仅填写货币,而是包括货币及单位
				browseCount: '', //浏览次数
				details: '', //描述信息
				dataJson: [], //分类动态字段
				percentage1: 0,
				percentage4:0,
				
				bq: '',
				dialogFormVisible3: false,
				tableDataLoading4: false,
				phone1: '',
				nickName2: '',
				limitU: 10,
				pageU: 1,
				userIds: {},
				nickName1: '',
				userIdss: '',
				dialogVisibleBan: false,
				banRemark: '',
				shopId: '',
				shengDatas:[],
				shiDatas:[],
				quDatas:[],
				quyuDatas:[],
				ditieDatas:[],
				ditiezhanDatas:[],
				shengparentId:'',
				shiparentId:'',
				quparentId:'',
				metroIs:'',
				inventory:'',
				sumInventory:'',

			}
		},
		methods: {
			change(typeId) {
				this.$http({
					url: this.$http.adornUrl('admin/zfRoomType/recommend'),
					method: 'get',
					params: this.$http.adornParams({
						'typeId': typeId,
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.$message({
							message: '操作成功',
							type: 'success',
							duration: 1500,
							onClose: () => {
								this.dataSelect()
							}
						})
					} else {
						this.$message({
							message: data.msg,
							type: 'error',
							duration: 1500,
							onClose: () => {
								this.dataSelect()
							}
						})
					}

				})
			},
			handleClick(tab, event) {
				if (tab._props.label === '房源列表') {
					this.page = 1
					this.limit = 10
					this.status = ''
					this.dataSelect()
				}
			},
			// 多选
			changeFun(val) {
				this.checkBoxData = val
			},
			// 详情跳转
			updates(row) {
				this.$router.push({
					path: '/userDetail',
					query: {
						userId: row.userId
					}
				})
			},
			handleSizeChange(val) {
				this.limit = val
				this.dataSelect()
			},
			handleCurrentChange(val) {
				this.page = val
				this.dataSelect()
			},
			handleSizeChange2(val) {
				this.limitU = val
				this.userClass()
			},
			handleCurrentChange2(val) {
				this.pageU = val
				this.userClass()
			},
			//单条任务通过
			passClicks(row) {
				this.status = 1
				this.content = '同意'
				this.$http({
					url: this.$http.adornUrl('admin/zfRoomType/examine'),
					method: 'post',
					params: this.$http.adornParams({
						'res': this.status,
						'typeId': row.typeId,
						'examineRemarks': ''
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.$message({
							message: '操作成功',
							type: 'success',
							duration: 1500,
							onClose: () => {
								this.content = ''
								this.status = ''
								this.dataSelect()
							}
						})
					} else {
						this.$message({
							message: data.msg,
							type: 'error',
							duration: 1500,
							onClose: () => {
								this.content = ''
								this.status = ''
								this.dataSelect()
							}
						})
					}

				})
			},
			//审核拒绝
			refuseClick(rows) {
				this.status = 2
				this.helpTakeId = rows.typeId
				this.content = ''
				this.dialogFormVisible = true
			},
			refuseto() {
				if (this.content == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入拒绝理由',
						type: 'warning'
					})
					return
				}
				this.$http({
					url: this.$http.adornUrl('admin/zfRoomType/examine'),
					method: 'post',
					params: this.$http.adornParams({
						'res': this.status,
						'typeId': this.helpTakeId,
						'examineRemarks': this.content
					})
				}).then(({
					data
				}) => {
					if(data.code==0){
						this.dialogFormVisible = false
						this.$message({
							message: '操作成功',
							type: 'success',
							duration: 1500,
							onClose: () => {
								this.content = ''
								this.status = ''
								this.dataSelect()
							}
						})
					}else {
						this.$message({
							message: data.msg,
							type: 'error',
							duration: 1500,
							onClose: () => {
								this.content = ''
								this.status = ''
								this.dataSelect()
							}
						})
					}
					
				})
			},
			// 查询
			select() {
				this.page = 1
				this.limit = 10
				this.dataSelect()
			},
			// 重置
			cleans() {
				this.status = ''
				this.dataTitleT = ''
				this.cityT = ''
				this.userNameT = ''
				this.phoneT = ''
				this.classIdT = ''
				this.screen = ''
				this.dataSelect()
			},
			//获取分类列表
			getClassList() {
				this.$http({
					url: this.$http.adornUrl('admin/scTableClass/getClassList'),
					method: 'get',
					params: this.$http.adornParams({
						'className': '',
						'isEnable': 1
					})
				}).then(({
					data
				}) => {
					let returnData = data.data.records
					this.classList = [...this.classList, ...returnData]
					this.classListA = data.data.records
				})
			},
			// 获取服务数据列表
			dataSelect() {
				this.tableDataLoading = true
				this.$http({
					url: this.$http.adornUrl('admin/zfRoomType/getRoomTypeList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.limit,
						// 'dataTitle': this.dataTitleT,
						// 'classId': this.classIdT,
						'status': this.status,
						'userType': this.screen,
						// 'city': this.cityT,
						// 'county': '',
						'dataType': this.classIdT,
						'userName': this.userNameT,
						'phone': this.phoneT,
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data
					this.tableData = returnData
				})
			},
			// 查询
			selectZ() {
				this.page = 1
				this.limit = 10
				this.dataSelectC()
			},
			// 重置
			cleansZ() {
				this.status = ''
				this.userName = ''
				this.nickName = ''
				this.identityCardNumber = ''
				this.dataSelectC()
			},
			// 是否推荐
			changeTj(val, row) {
				this.$http({
					url: this.$http.adornUrl('admin/zfRoomType/showAndDown'),
					method: 'post',
					params: this.$http.adornParams({
						// data: this.$http.adornData({
						'typeId': row.typeId,
						// 'isEnable': row.isEnable,
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.$message({
							message: '操作成功',
							type: 'success',
							duration: 1500,
							onClose: () => {
								this.dataSelect()
							}
						})
					} else {
						this.$message({
							message: data.msg,
							type: 'warning',
							duration: 1500,
							onClose: () => {
								this.dataSelect()
							}
						})
					}
				})
			},
			// 添加、修改 房源
			addBtn(index, row) {
				if (index == 1) {
					this.titles = '添加房源'
					this.dataId = ''
					this.classId = ''
					this.titleImg = ''
					this.dataTitle = ''
					this.rotationImg = []
					this.label = []
					this.province = ''
					this.city = ''
					this.district = ''
					this.userIdss = ''
					this.nickName1 = ''
					this.storeAddress = []
					this.storeAddre = '请选择城市'
					this.address = ''
					this.money = ''
					this.payWay = ''
					this.containCost = []
					this.roomArea = ''
					this.checkRoomTime = ''
					this.checkTime = ''
					this.bedroomCount = ''
					this.livingRoomCount = ''
					this.toiletCount = ''
					this.toward = ''
					this.roomImg = []
					this.maxFloor = ''
					this.floor = ''
					this.bedroomFacilities = []
					this.commonFacilities = []
					this.roomVideoUrl = ''
					
					this.longitude = ''
					this.latitude = ''
					this.zfDescribe = ''
					this.metroIs = ''
					this.metro2 = ''
					this.street = ''
					this.shengparentId = ''
					this.shiparentId = ''
					this.quparentId = ''
					this.inventory = ''
					this.sumInventory = ''
					
					
				} else {
					this.titles = '修改房源'
					this.dataId = row.typeId
					this.classId = row.dataType
					this.titleImg = row.titleImg
					this.dataTitle = row.title
					// this.rotationImg = row.rotationImg.split(',')
					this.province = row.province
					this.city = row.city
					this.district = row.district
					this.address = row.address
					this.userIdss = row.userId
					this.nickName1 = row.userName
					this.storeAddre = this.province + '/' + this.city + '/' + this.district
					this.storeAddress = []
					this.longitude = row.lng
					this.latitude = row.lat
					this.money = row.money
					this.payWay = row.payWay
					if(row.containCost){
						this.containCost = row.containCost.split(',')
					}else{
						this.containCost = []
					}
					
					this.roomArea = row.roomArea
					this.checkRoomTime = row.checkRoomTime
					this.checkTime = row.checkTime
					
					this.bedroomCount = row.bedroomCount.toString()
					this.livingRoomCount = row.livingRoomCount.toString()
					this.toiletCount = row.toiletCount.toString()
					this.toward = row.toward
					if(row.roomImg){
						this.roomImg = row.roomImg.split(',')
					}else{
						this.roomImg = []
					}
					
					this.maxFloor = row.maxFloor
					this.floor = row.floor
					
					if(row.bedroomFacilities){
						this.bedroomFacilities = row.bedroomFacilities.split(',')
					}else{
						this.bedroomFacilities = []
					}
					if(row.commonFacilities){
						this.commonFacilities = row.commonFacilities.split(',')
					}else{
						this.commonFacilities = []
					}
					
					this.roomVideoUrl = row.roomVideoUrl
					// this.bedroomFacilities = row.bedroomFacilities.split(',')
					// this.commonFacilities = row.commonFacilities.split(',')
					this.zfDescribe = row.zfDescribe
					this.metro2 = row.metro
					if(row.metroLine){
						this.metroIs = Number(row.metroLine) 
						this.dataSelectDtx()
					}else{
						this.metroIs = ''
					}
					if(row.inventory){
						this.inventory = row.inventory
					}else{
						this.inventory = ''
					}
					if(row.sumInventory){
						this.sumInventory = row.sumInventory
					}else{
						this.sumInventory = ''
					}
					
					
					
					this.street = row.street
					
					
					
				}
				this.dataSelectSheng()
				this.getMyLocation();
				this.xmlxSelect()
				this.dialogFormVisibleR = true
			},
			// 确认 添加、修改
			refusetoUp() {
				if (this.userIdss == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择发布人',
						type: 'warning'
					})
					return
				}
				// if (this.classId == '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '请选择服务分类',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				if (this.dataTitle == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入标题',
						type: 'warning'
					})
					return
				}
				// if (this.titleImg == '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '请上传封面图',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				// if (this.phone == '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '请输入联系电话',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				
				if (this.roomImg.length == 0) {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请上传室内图片',
						type: 'warning'
					})
					return
				}
				if (this.province == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择房源地区',
						type: 'warning'
					})
					return
				}
				if (this.address == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入详细地址',
						type: 'warning'
					})
					return
				}
				
				
				
				if (this.money === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入月租金(元)',
						type: 'warning'
					})
					return
				}
				if (this.payWay === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择支付类型',
						type: 'warning'
					})
					return
				}
				if (this.roomArea === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入面积',
						type: 'warning'
					})
					return
				}
				// if (this.checkRoomTime === '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '请选择看房时间',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				// if (this.checkTime === '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '请选择入住时间',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				if (this.bedroomCount === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择房型-室',
						type: 'warning'
					})
					return
				}
				if (this.livingRoomCount === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择房型-厅',
						type: 'warning'
					})
					return
				}
				if (this.toiletCount === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择房型-卫',
						type: 'warning'
					})
					return
				}
				// if (this.toward === '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '请选择朝向',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				if (this.maxFloor === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入总楼层',
						type: 'warning'
					})
					return
				}
				if (this.floor === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入所在楼层',
						type: 'warning'
					})
					return
				}
				if (this.bedroomFacilities.length == 0) {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择配套设施',
						type: 'warning'
					})
					return
				}
				if (this.commonFacilities.length == 0) {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择房型-亮点',
						type: 'warning'
					})
					return
				}
				
				if (this.zfDescribe == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入房源描述',
						type: 'warning'
					})
					return
				}
				if (this.street == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择所属街道',
						type: 'warning'
					})
					return
				}
				// if (this.metroIs == '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '请选择地铁线路',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				// if (this.metro2 == '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '请选择地铁站',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				if (this.inventory === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入现库存',
						type: 'warning'
					})
					return
				}
				if (this.sumInventory === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入总库存',
						type: 'warning'
					})
					return
				}
				

				this.$http({
					url: this.$http.adornUrl('admin/zfRoomType/saveRoomType'),
					method: 'post',
					data: this.$http.adornData({
						'typeId':this.dataId,
						'dataType':this.classId,
						'titleImg': this.titleImg,
						'title': this.dataTitle,
						'rotationImg': this.rotationImg.toString(),
						'province': this.province,
						'city': this.city,
						'district': this.district,
						'address':this.address,
						'money': this.money,
						'payWay': this.payWay,
						'containCost': this.containCost.toString(),
						'roomArea': this.roomArea,
						'checkRoomTime': this.checkRoomTime,
						'checkTime': this.checkTime,
						'userId': this.userIdss,
						'bedroomCount': this.bedroomCount,
						'livingRoomCount': this.livingRoomCount,
						'toiletCount':this.toiletCount,
						'toward':this.toward,
						'roomImg':this.roomImg.toString(),
						'maxFloor':this.maxFloor,
						'floor':this.floor,
						'bedroomFacilities':this.bedroomFacilities.toString(),
						'commonFacilities':this.commonFacilities.toString(),
						'lng':this.longitude,
						'lat':this.latitude,
						'zfDescribe':this.zfDescribe,
						'metro':this.metro2,
						'street':this.street,
						'metroLine':this.metroIs,
						'roomVideoUrl':this.roomVideoUrl,
						'inventory':this.inventory,
						'sumInventory':this.sumInventory,
					})
				}).then(({
					data
				}) => {
					if (data.code === 0) {
						this.$message({
							type: 'success',
							message: '操作成功'
						})
						this.dataSelect()
						this.dialogFormVisibleR = false
					} else {
						this.$message({
							type: 'error',
							message: data.msg
						})
					}
				});
			},
			// 上传封面图
			handleAvatarSuccess1(file, fileList) {
				this.titleImg = file.data
			},
			//上传轮播图
			handleUploadSuccess3(file, fileList) {
				this.rotationImg.push(file.data)
				console.log('this.contentImg', this.rotationImg)
			},
			onprogress1(event, file, fileList) {
				this.percentage1 = parseInt(event.percent)
			},
			
			// 删除轮播图
			clear1(index) {
				this.roomImg.splice(index, 1);
			},
			//上传轮播图
			handleUploadSuccess4(file, fileList) {
				this.roomImg.push(file.data)
				console.log('this.contentImg', this.rotationImg)
			},
			onprogress4(event, file, fileList) {
				this.percentage4 = parseInt(event.percent)
			},
			
			
			// 删除标签
			clear2(index) {
				this.label.splice(index, 1);
			},
			// 添加标签
			btnTj() {
				if (this.bq == '' || this.bq == ' ') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入标签',
						type: 'warning'
					});
					return
				} else {
					console.log('this.bq', this.bq)
					this.label.push(this.bq)
					this.bq = ''
				}
			},
			// 获取省市区
			handleChange55(value) {
				value = this.$refs['cascaderAddr'].currentLabels
				this.province = value[0]
				this.city = value[1]
				this.district = value[2]

				if (this.city == '市辖区') {
					this.city = this.province
				}
				this.dataSelectQy()
				this.dataSelectDt()
				console.log(this.$refs['cascaderAddr'].currentLabels)
			},
			// 获取分类模板
			selectAu() {
				// this.classId = classId
				this.$http({
					url: this.$http.adornUrl('admin/scTableColumn/getTableByClassId'),
					method: 'get',
					params: this.$http.adornParams({
						'classId': this.classId
					})
				}).then(({
					data
				}) => {
					// if (data.code == 0) {
					if (data.data.length > 0) {
						for (var i in data.data) {
							if (data.data[i].htmlType == 4) {
								data.data[i].columnValueA = []
							}
						}
					}
					this.dataJson = data.data


					// this.show = true
					// } else {
					// 	this.$message({
					// 		type: 'error',
					// 		message: data.msg
					// 	})
					// }
				})
			},
			// 多选框
			duoxian(item, index) {
				this.$forceUpdate()
				console.log("------" + JSON.stringify(item))
				this.dataJson[index].columnValue = this.dataJson[index].columnValueA.toString()
				console.log(this.dataJson[index].columnValue)
				console.log('this.dataJson[index].columnValueA', this.dataJson[index].columnValueA)
				/* 
				// this.dataJson[index].columnValue = this.dataJson[index].columnValueA.toString()
				console.log(this.dataJson[index].columnValue )
				console.log('this.dataJson[index].columnValueA',this.dataJson[index].columnValueA) */
			},
			// 获取用户列表弹框
			userselect() {
				this.dialogFormVisible3 = true
				this.pageU = 1
				this.nickName2 = ''
				this.phone1 = ''
				this.userClass()
			},
			// 获取用户列表
			userClass() {

				this.tableDataLoading4 = true
				this.$http({
					url: this.$http.adornUrl('user/selectUserList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.pageU,
						'limit': this.limitU,
						'isVip': '',
						'userName': this.nickName2,
						'phone': this.phone1,
						'platform': '',
						'userType': '',
						'inviterCode': '',
					})

				}).then(({
					data
				}) => {
					this.tableDataLoading4 = false
					let returnData = data.data
					this.userIds = returnData
				})
			},
			// 查询用户列表
			userclick() {
				this.pageU = 1
				this.tableDataLoading4 = true
				this.userClass()
			},
			// 重置用户列表数据
			userclose() {
				this.pageU = 1
				this.phone1 = ''
				this.nickName2 = ''
				this.tableDataLoading4 = true
				this.userClass()
			},
			// 确定用户
			confirm(row) {
				this.userIdss = row.userId
				this.nickName1 = row.userName
				this.phone = row.phone
				this.dialogFormVisible3 = false
			},
			//打开封禁店铺弹窗
			updateBans(row) {
				this.shopId = row.typeId
				this.banRemark = ''
				this.dialogVisibleBan = true

			},
			//封禁店铺
			updateBan() {
				if (!this.banRemark) {
					this.$message({
						message: '请输入封禁理由',
						type: 'warning'
					});
					return
				}
				let that = this
				that.$confirm('确定封禁该房源吗？', '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					that.$http({
						url: that.$http.adornUrl('admin/zfRoomType/banType'),
						method: 'post',
						params: that.$http.adornParams({
							'typeId': that.shopId,
							'banRemarks': that.banRemark
						})
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							that.$message({
								message: '操作成功',
								type: 'success'
							});
							that.dialogVisibleBan = false
							that.dataSelect()
						} else {
							that.$message.error(data.msg);
						}
					})
				}).catch(() => {
					that.$message({
						type: 'info',
						message: '已取消'
					});
				});
			},
			// 解封服务
			updateBansJ(row){
				this.$confirm('确定解禁该服务吗？', '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('admin/zfRoomType/banType'),
						method: 'post',
						params: this.$http.adornParams({
							'typeId': row.typeId,
							'refuseReason': '解禁房源'
						})
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								message: '操作成功',
								type: 'success'
							});
							this.dataSelect()
						} else {
							this.$message.error(data.msg);
						}
					})
				}).catch(() => {
					this.$message({
						type: 'info',
						message: '已取消'
					});
				});
			},
			dataSelect1() {
				if (this.$route.query.status) {
					this.status = Number(this.$route.query.status)
				} else {
					this.status = ''
				}
				this.dataSelect()
			},
			// 删除
			deleteBtn(row){
				this.$confirm('确定删除该服务吗？', '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('admin/zfRoomType/deleteRoomType'),
						method: 'post',
						params: this.$http.adornParams({
							'typeId': row.typeId,
							'userId':row.userId,
						})
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								message: '操作成功',
								type: 'success'
							});
							this.dataSelect()
						} else {
							this.$message.error(data.msg);
						}
					})
				}).catch(() => {
					that.$message({
						type: 'info',
						message: '已取消'
					});
				});
			},
			// 字典数据
			xmlxSelect() {
				// 付款方式
				this.$http({
					url: this.$http.adornUrl('sys/dict/getDictList'),
					method: 'get',
					params: this.$http.adornParams({
						'name': '付款方式'
					})
				}).then(({
					data
				}) => {
					let returnData = data.data
					this.fukuanData = returnData
				})
				// 租金包含费用
				// this.$http({
				// 	url: this.$http.adornUrl('sys/dict/getDictList'),
				// 	method: 'get',
				// 	params: this.$http.adornParams({
				// 		'name': '租金包含费用'
				// 	})
				// }).then(({
				// 	data
				// }) => {
				// 	let returnData = data.data
				// 	this.zujinbaohanData = returnData
				// })
				// 看房时间
				// this.$http({
				// 	url: this.$http.adornUrl('sys/dict/getDictList'),
				// 	method: 'get',
				// 	params: this.$http.adornParams({
				// 		'name': '看房时间'
				// 	})
				// }).then(({
				// 	data
				// }) => {
				// 	let returnData = data.data
				// 	this.kanfangtimeData = returnData
				// })
				// 朝向
				// this.$http({
				// 	url: this.$http.adornUrl('sys/dict/getDictList'),
				// 	method: 'get',
				// 	params: this.$http.adornParams({
				// 		'name': '朝向'
				// 	})
				// }).then(({
				// 	data
				// }) => {
				// 	let returnData = data.data
				// 	this.chaoxiangData = returnData
				// })
				// 卧室设施
				this.$http({
					url: this.$http.adornUrl('sys/dict/getDictList'),
					method: 'get',
					params: this.$http.adornParams({
						'name': '配套设施'
					})
				}).then(({
					data
				}) => {
					let returnData = data.data
					this.woshiData = returnData
				})
				// 公共设施
				this.$http({
					url: this.$http.adornUrl('sys/dict/getDictList'),
					method: 'get',
					params: this.$http.adornParams({
						'name': '房型-亮点'
					})
				}).then(({
					data
				}) => {
					let returnData = data.data
					this.gonggongData = returnData
				})
				// 房型-室数量
				this.$http({
					url: this.$http.adornUrl('sys/dict/getDictList'),
					method: 'get',
					params: this.$http.adornParams({
						'name': '房型-室数量'
					})
				}).then(({
					data
				}) => {
					let returnData = data.data
					this.shishuliangData = returnData
				})
				// 房型-厅数量
				this.$http({
					url: this.$http.adornUrl('sys/dict/getDictList'),
					method: 'get',
					params: this.$http.adornParams({
						'name': '房型-厅数量'
					})
				}).then(({
					data
				}) => {
					let returnData = data.data
					this.tingshuliangData = returnData
				})
				// 房型-卫数量
				this.$http({
					url: this.$http.adornUrl('sys/dict/getDictList'),
					method: 'get',
					params: this.$http.adornParams({
						'name': '房型-卫数量'
					})
				}).then(({
					data
				}) => {
					let returnData = data.data
					this.weishuliangData = returnData
				})
			},
			//定位获得当前位置信息
			getMyLocation() {
				if(this.longitude==''||this.latitude==''){
					let data = {
						key: "ZBABZ-ZWECU-UQTVV-4LYDR-COK3F-5SF75", //申请的密钥
						output: "jsonp",
					};
					let url = "https://apis.map.qq.com/ws/location/v1/ip"
					this.$jsonp(url, data).then(res => {
						console.log('获取Ip定位成功----',res.result)
						this.longitude = res.result.location.lng
						this.latitude = res.result.location.lat
						this.province = res.result.ad_info.province
						this.city = res.result.ad_info.city
						this.district = res.result.ad_info.district
					
					}).catch(err => {
						this.$toast('获取Ip定位失败--', err.message)
					})
				}
				
				// this.setMap();
				var geolocation = new qq.maps.Geolocation("ZBABZ-ZWECU-UQTVV-4LYDR-COK3F-5SF75", "来点小收入");
				geolocation.getIpLocation(this.showPosition, this.showErr);
			},
			showPosition(position) {
				console.log(position);
				// this.latitude = position.lat;
				// this.longitude = position.lng;
				// this.city = position.city;
				this.setMap();
			},
			showErr(e) {
				console.log("定位失败", e);
				this.getMyLocation(); //定位失败再请求定位，测试使用
			},
			//位置信息在地图上展示
			setMap() {
				//步骤：定义map变量 调用 qq.maps.Map() 构造函数   获取地图显示容器
				//设置地图中心点
				var myLatlng = new qq.maps.LatLng(this.latitude, this.longitude);
				//定义工厂模式函数
				var myOptions = {
					zoom: 13, //设置地图缩放级别
					center: myLatlng, //设置中心点样式
					mapTypeId: qq.maps.MapTypeId.ROADMAP //设置地图样式详情参见MapType
				}
				// //获取dom元素添加地图信息
				var map = new qq.maps.Map(document.getElementById("container1"), myOptions);
				//给地图添加点击事件
			
				//给定位的位置添加图片标注
				var marker = new qq.maps.Marker({
					position: myLatlng,
					map: map
				});
				// `````````````
				var that = this;
				if (that.longitude == '') {
					var center = new qq.maps.LatLng(34.34281541842994, 108.93970884382725);
				} else {
					var center = new qq.maps.LatLng(that.latitude, that.longitude);
				}
			
				var map = new qq.maps.Map(document.getElementById("container1"), {
					center: center,
					zoom: 13
				});
				var marker = new qq.maps.Marker({
					position: center,
					map: map
				});
				var latlngBounds = new qq.maps.LatLngBounds();
				qq.maps.event.addListener(map, "click", function(event) {
					console.log(event, qq.maps);
					that.longitude = event.latLng.getLng(); // 经度
					that.latitude = event.latLng.getLat(); // 纬度
					jsonp('https://apis.map.qq.com/ws/geocoder/v1/?location=' + event.latLng.getLat() + ',' + event
						.latLng
						.getLng() + '&key=ZBABZ-ZWECU-UQTVV-4LYDR-COK3F-5SF75&get_poi=1&output=jsonp', {
							myCustomUrlParam: 'veryNice'
						}).then(response => {
						console.log('response', response, response.result.formatted_addresses.recommend)
						that.detailedAddress = response.result.formatted_addresses.recommend
			
					}).catch(error => {
						// handle error
					}).then(() => {
						// always executed
					});
					if (markersArray) {
						for (let i in markersArray) {
							markersArray[i].setMap(null);
						}
					}
					var marker = new qq.maps.Marker({
						map: map,
						position: event.latLng
					});
					markersArray.push(marker);
			
				});
				geocoder = new qq.maps.Geocoder({
					complete: function(result) {
						console.log(result);
						that.longitude = result.detail.location.lng;
						that.latitude = result.detail.location.lat;
						map.setCenter(result.detail.location);
						var marker = new qq.maps.Marker({
							map: map,
							position: result.detail.location
						});
						markersArray.push(marker);
					}
				});
			},
			// 地图定位
			phoneSelect() {
				console.log(this.address)
				// this.address = this.province+ this.city+this.district+this.address
				var addr = this.province+ this.city+this.district+this.address
				let that = this
				jsonp('https://apis.map.qq.com/ws/geocoder/v1/?address==' + addr +
					'&key=ZBABZ-ZWECU-UQTVV-4LYDR-COK3F-5SF75&get_poi=1&output=jsonp', {
						myCustomUrlParam: 'veryNice'
					}).then(response => {
					// handle success
					console.log('response', response)
					that.longitude = response.result.location.lng; // 经度
					that.latitude = response.result.location.lat; // 纬度
					// that.address = response.result.title
					that.setMap()
				}).catch(error => {
					// handle error
				}).then(() => {
					// always executed
				});
			},
			dataSelectSheng() {
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'parentId': 0,
					})
				}).then(({
					data
				}) => {
					let returnData = data.data;
					this.shengDatas = returnData.records
					if(this.titles == '修改房源'){
						console.log(this.province,'---',this.shengparentId)
						if(this.province!=''){
							for(var i in this.shengDatas){
								if(this.province==this.shengDatas[i].name){
									this.shengparentId = this.shengDatas[i].infoId
									console.log(this.province,'---',this.shengparentId)
									this.dataSelectShi2()
								}
							}
							
						}
					}
				})
				
				
			},
			dataSelectShi() {
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'parentId': this.shengparentId,
					})
				}).then(({
					data
				}) => {
					let returnData = data.data;
					this.shiDatas = returnData.records
					
				})
				
				for(var i in this.shengDatas){
					if(this.shengparentId==this.shengDatas[i].infoId){
						this.province = this.shengDatas[i].name
					}
				}
				
				
			},
			dataSelectShi2() {
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'parentId': this.shengparentId,
					})
				}).then(({
					data
				}) => {
					let returnData = data.data;
					this.shiDatas = returnData.records
						if(this.city!=''){
							for(var i in this.shiDatas){
								if(this.city==this.shiDatas[i].name){
									this.shiparentId = this.shiDatas[i].infoId
									console.log(this.city,'---',this.shiparentId)
									this.dataSelectQu2()
								}
							}
							
						}
				})
				
				
			},
			dataSelectQu() {
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'parentId': this.shiparentId,
						'type': 1
					})
				}).then(({
					data
				}) => {
					let returnData = data.data;
					this.quDatas = returnData.records
					if(this.titles == '修改房源'){
						if(this.district!=''){
							for(var i in this.quDatas){
								if(this.district==this.quDatas[i].name){
									
									this.quparentId = this.quDatas[i].infoId
								}
							}
						}
					}
				})
				for(var i in this.shengDatas){
					if(this.shiparentId==this.shengDatas[i].infoId){
						this.city = this.shiDatas[i].name
					}
				}
				this.dataSelectDt()
			},
			dataSelectQu2() {
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'parentId': this.shiparentId,
						'type': 1
					})
				}).then(({
					data
				}) => {
					let returnData = data.data;
					this.quDatas = returnData.records
						if(this.district!=''){
							for(var i in this.quDatas){
								if(this.district==this.quDatas[i].name){
									this.quparentId = this.quDatas[i].infoId
									// console.log(this.district,'---',this.quparentId)
								}
							}
						}
				})
				this.dataSelectDt()
			},
			dataSelectQy() {
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'parentId': this.quparentId,
						'type': 1
					})
				}).then(({
					data
				}) => {
					let returnData = data.data;
					this.quyuDatas = returnData.records
				})
				for(var i in this.quDatas){
					if(this.quparentId==this.quDatas[i].infoId){
						this.district = this.quDatas[i].name
					}
				}
			},
			dataSelectDt() {
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'parentId': this.shiparentId,
						'type': 2
					})
				}).then(({
					data
				}) => {
					let returnData = data.data;
					this.ditieDatas = returnData.records
				})
			},
			dataSelectDtx() {
				this.$http({
					url: this.$http.adornUrl('admin/cityInfo/getCityInfoList'),
					method: 'get',
					params: this.$http.adornParams({
						'parentId': this.metroIs,
						'type': 2
					})
				}).then(({
					data
				}) => {
					let returnData = data.data;
					this.ditiezhanDatas = returnData.records
					
				})
				// for(var i in this.quDatas){
				// 	if(this.quparentId==this.quDatas[i].infoId){
				// 		this.district = this.quDatas[i].name
				// 	}
				// }
			},
			videoSuccess1(file) {
				console.log(file)
				this.roomVideoUrl = file.data;
			
				this.tableDataLoading5 = false
			},
			// 验证只能上传视频
			beforeVideoUpload(file) {
				var testmsg = file.name.substring(file.name.lastIndexOf('.') + 1)
				const extension = testmsg === 'mp4'
				if (!extension) {
					this.$message({
						message: "上传文件只能是mp4格式！",
						type: 'error'
					})
				}
				return extension;
			},
			handlePreviewV(file) {
				this.tableDataLoading5 = true
			},
			videoDelete(){
				this.roomVideoUrl = ''	
			},
		},
		mounted() {
			if (this.$route.query.status) {
				this.status = Number(this.$route.query.status)
			} else {
				this.status = ''
			}
			//分类列表
			// this.getClassList()
			//房源列表
			this.dataSelect()
		},
		watch: {
			'$route': 'dataSelect1'
		}
	}
</script>

<style scoped="scoped">
	.nf-list-page {
		padding: 0;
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

	.nf-filter-row {
		display: flex;
		flex-wrap: wrap;
		align-items: center;
		gap: 12px 16px;
	}

	.nf-filter-item {
		display: inline-flex;
		align-items: center;
		gap: 8px;
	}

	.nf-filter-item__label {
		font-size: 14px;
		color: #303133;
		white-space: nowrap;
	}

	.nf-filter-input {
		width: 200px;
	}

	.nf-filter-select {
		width: 150px;
	}

	.nf-filter-item--actions .el-button + .el-button {
		margin-left: 8px !important;
		margin-top: 0 !important;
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

	.nf-table-card__pagination {
		text-align: center;
		margin-top: 12px;
		padding-top: 4px;
	}

	.nf-link-text {
		color: #1a2433;
		cursor: pointer;
	}

	.nf-link-text:hover {
		opacity: 0.85;
	}

	.nf-table-card .el-button + .el-button {
		margin-left: 0 !important;
		margin-top: 5px !important;
	}

	.imgs {
		position: relative;
		border-radius: 6px;
		width: 148px;
		height: 148px;
		margin-right: 10px;
		display: inline-block;
	}

	.dels {
		position: absolute;
		top: 0;
		left: 0;
		display: none;
	}

	.dels .el-icon-delete {
		line-height: 148px;
		padding-left: 58px;
		font-size: 25px;
		color: #fff;
	}

	.imgs:hover .dels {
		width: 100%;
		height: 100%;
		background: #000;
		display: block;
		opacity: 0.5;
	}

	.bqList {
		padding: 4px 14px;
		margin: 4px;
		border: 1px solid #efefef;
		font-size: 12px;
		color: #999;
		border-radius: 4px;
		margin-right: 15px;
	}

	.delss {
		display: none;
		position: relative;
	}

	.delss .el-icon-delete {
		position: absolute;
		top: 0;
	}

	.bqList:hover .delss {
		display: initial;
		opacity: 0.5;

	}

	.tj {
		padding: 6px !important;
		margin: 4px;
		font-size: 12px;
		border: 1px solid #ccc;
		border-radius: 4px;
	}
</style>