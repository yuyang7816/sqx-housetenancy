package com.sqx.modules.zfRoomType.service.impl;

import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.sqx.common.utils.DateUtils;
import com.sqx.common.utils.Result;
import com.sqx.modules.app.entity.UserCertification;
import com.sqx.modules.app.entity.UserEntity;
import com.sqx.modules.app.service.UserCertificationService;
import com.sqx.modules.app.service.UserService;
import com.sqx.modules.common.entity.CommonInfo;
import com.sqx.modules.common.service.CommonInfoService;
import com.sqx.modules.message.entity.MessageInfo;
import com.sqx.modules.message.service.MessageService;
import com.sqx.modules.scBrowse.entity.ScBrowse;
import com.sqx.modules.scBrowse.service.ScBrowseService;
import com.sqx.modules.utils.BaiDuUtils;
import com.sqx.modules.utils.SenInfoCheckUtil;
import com.sqx.modules.zfRoomType.entity.ZfRoomType;
import com.sqx.modules.zfRoomType.dao.ZfRoomTypeDao;
import com.sqx.modules.zfRoomType.service.IZfRoomTypeService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.sqx.modules.zfRoomType.vo.ZfRoomTypeVo;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;

/**
 * <p>
 * 房型表 房源实现类
 * </p>
 *
 * @author wuChang
 * @since 2023-08-23
 */
@Service
public class ZfRoomTypeServiceImpl extends ServiceImpl<ZfRoomTypeDao, ZfRoomType> implements IZfRoomTypeService {

    @Autowired
    private UserService userService;
    @Autowired
    private ScBrowseService scBrowseService;
    @Autowired
    private UserCertificationService certificationService;
    @Autowired
    private CommonInfoService commonInfoService;
    @Autowired
    private MessageService messageService;

    @Override
    public Result saveRoomType(ZfRoomType zfRoomType) {
        UserEntity userEntity = userService.getById(zfRoomType.getUserId());
        if (userEntity.getIsVip() != 1) {
            return Result.error("开通会员后即可发布房源！");
        }
        zfRoomType.setIsEnable(0);
        String value = commonInfoService.findOne(418).getValue();
        if("是".equals(value)){
            JSONObject jsonObject = BaiDuUtils.auditBaiDuText(zfRoomType.getTitle());
            if(jsonObject==null){
                return Result.error("文本审核失败！");
            }
            log.error("百度云审核活动名称返回值："+jsonObject.toJSONString());
            String conclusionType = jsonObject.getString("conclusionType");
            if(!"1".equals(conclusionType)){
                JSONArray data = jsonObject.getJSONArray("data");
                JSONArray hits = data.getJSONObject(0).getJSONArray("hits");
                JSONArray words = hits.getJSONObject(0).getJSONArray("words");
                if(words.size()>0){
                    String string = words.getString(0);
                    return Result.error("内容不合规关键词："+string);
                }else{
                    return Result.error("内容不合规");
                }
            }
            for (String roomImg:zfRoomType.getRoomImg().split(",")){
                if(!SenInfoCheckUtil.imgFilter(SenInfoCheckUtil.createFileItem(roomImg,null))){
                    return Result.error("图片违规");
                }
            }
            zfRoomType.setStatus(2);
            zfRoomType.setIsEnable(1);
            zfRoomType.setCreateTime(LocalDateTime.now());
            if (StringUtils.isNotBlank(userEntity.getOpenId())) {
                List<String> msgList = new ArrayList<>();
                msgList.add("发布房源");
                DateTimeFormatter fmt = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
                msgList.add(fmt.format(zfRoomType.getCreateTime()));
                msgList.add("审核已通过");
                String str = "系统自动审核通过";
                CommonInfo one = commonInfoService.findOne(292);
                msgList.add(str);
                msgList.add(fmt.format(LocalDateTime.now()));
                SenInfoCheckUtil.sendMsg(userEntity.getOpenId(), one.getValue(), msgList, 1);
            }
            MessageInfo messageInfo = new MessageInfo();
            String content = "";
            content = "您的房源《" + zfRoomType.getTitle() + "》系统自动审核通过";
            messageInfo.setTitle("审核通知");
            messageInfo.setState(String.valueOf(6));
            messageInfo.setContent(content);
            messageInfo.setUserName(userEntity.getUserName());
            messageInfo.setUserId(String.valueOf(userEntity.getUserId()));
            messageInfo.setCreateAt(DateUtils.format(new Date(), DateUtils.DATE_TIME_PATTERN));
            messageInfo.setIsSee("0");
            messageInfo.setState("7");
            messageService.saveBody(messageInfo);

            if (StringUtils.isNotEmpty(userEntity.getClientid())) {
                userService.pushToSingle("审核通知", content, userEntity.getClientid());
            }

        }




        //新增
        if (zfRoomType.getTypeId() == null) {
            zfRoomType.setCreateTime(LocalDateTime.now());
            zfRoomType.setUpdateTime(LocalDateTime.now());
            zfRoomType.setIsRecommend(0);
            zfRoomType.setUserType(userEntity.getUserType());

            return Result.upStatus(baseMapper.insert(zfRoomType));
            //修改
        } else {
            ZfRoomType roomType = baseMapper.selectOne(new QueryWrapper<ZfRoomType>().eq("type_id", zfRoomType.getTypeId()).eq("user_id", zfRoomType.getUserId()));
            if (roomType == null) {
                return Result.error("当前房源不存在!");
            }
            zfRoomType.setUpdateTime(LocalDateTime.now());
            return Result.upStatus(baseMapper.updateById(zfRoomType));
        }


    }

    @Override
    public Result showAndDown(Long userId, Long typeId) {

        ZfRoomType zfRoomType = baseMapper.selectById(typeId);
        if (zfRoomType != null) {
            UserEntity userEntity = userService.getById(zfRoomType.getUserId());
            if (zfRoomType.getStatus() == 1) {
                return Result.error("当前房源未通过审核");
            }
            if (zfRoomType.getStatus() == 4) {
                return Result.error("当前房源已被管理员封禁");
            }
            if (userId != null && !userId.equals(zfRoomType.getUserId())) {
                return Result.error("你无权操作当前数据");
            }

            if (zfRoomType.getIsEnable() == 0) {
                if (userEntity.getIsVip() != 1) {
                    return Result.error("开通会员后操作房源");
                }
                zfRoomType.setIsEnable(1);
            } else {
                zfRoomType.setIsEnable(0);
            }
            return Result.upStatus(baseMapper.updateById(zfRoomType));
        } else {
            return Result.error("房源不存在");
        }


    }

    @Override
    public Result updateRoomStatus(Long userId, Long typeId) {

        ZfRoomType zfRoomType = baseMapper.selectById(typeId);
        if (zfRoomType != null) {
            UserEntity userEntity = userService.getById(zfRoomType.getUserId());
            if (zfRoomType.getStatus() == 1) {
                return Result.error("当前房源未通过审核");
            }
            if (zfRoomType.getStatus() == 4) {
                return Result.error("当前房源已被管理员封禁");
            }
            if (userId != null && !userId.equals(zfRoomType.getUserId())) {
                return Result.error("你无权操作当前数据");
            }
            if (userEntity.getIsVip() != 1) {
                return Result.error("开通会员后操作房源");
            }
            if (zfRoomType.getStatus()!=5){
                zfRoomType.setStatus(5);
            }else{
                zfRoomType.setStatus(1);
            }
            return Result.upStatus(baseMapper.updateById(zfRoomType));
        } else {
            return Result.error("房源不存在");
        }


    }

    @Override
    public Result deleteRoomType(Long userId, Long typeId) {
        ZfRoomType zfRoomType = baseMapper.selectOne(new QueryWrapper<ZfRoomType>().eq("type_id", typeId));
        if (zfRoomType != null) {
            if (userId != null) {
                if (!zfRoomType.getUserId().equals(userId)) {
                    return Result.error("您无权操作");
                }
            }
            return Result.upStatus(baseMapper.deleteById(typeId));
        } else {
            return Result.error("当前房源不存在!");
        }


    }

    @Override
    public ZfRoomTypeVo getRoomTypeById(Long userId, Long typeId) {
        UserEntity userEntity = userService.getOne(new QueryWrapper<UserEntity>().eq("user_id", userId));

        ZfRoomType zfRoomType = baseMapper.selectOne(new QueryWrapper<ZfRoomType>().eq("type_id", typeId));

        if (zfRoomType != null) {
            baseMapper.updateById(zfRoomType);
            //历史浏览记录
            if (userEntity != null) {
                ScBrowse browse = scBrowseService.getOne(new QueryWrapper<ScBrowse>().eq("type_id", typeId).eq("user_id", userId));
                if (browse == null) {
                    ScBrowse scBrowse = new ScBrowse();
                    scBrowse.setTypeId(typeId);
                    scBrowse.setUserId(userId);
                    scBrowse.setUpdateTime(LocalDateTime.now());
                    scBrowseService.save(scBrowse);
                } else {
                    browse.setUpdateTime(LocalDateTime.now());
                    scBrowseService.updateById(browse);
                }
            }
        }
        return baseMapper.getDataById(userId, typeId);

    }

    @Override
    public IPage<ZfRoomTypeVo> getRoomTypeList(Integer page, Integer limit, ZfRoomTypeVo zfRoomTypeVo) {
        Page<ZfRoomTypeVo> pages;
        if (page != null && limit != null) {
            pages = new Page<>(page, limit);
        } else {
            pages = new Page<>();
            pages.setSize(-1);
        }
        return baseMapper.getRoomTypeList(pages, zfRoomTypeVo);
    }

    @Override
    public Result examine(Integer res, Long typeId, String examineRemarks) {
        ZfRoomType zfRoomType = baseMapper.selectOne(new QueryWrapper<ZfRoomType>().eq("type_Id", typeId));
        if (zfRoomType == null) {
            return Result.error("当前房源不存在!");
        } else {
            if (res == 1) {
                zfRoomType.setStatus(2);
            } else {
                zfRoomType.setStatus(3);
                zfRoomType.setExamineRemarks(examineRemarks);
            }
            UserEntity userEntity = userService.getById(zfRoomType.getUserId());
            if (StringUtils.isNotBlank(userEntity.getOpenId())) {
                List<String> msgList = new ArrayList<>();
                msgList.add("发布房源");
                DateTimeFormatter fmt = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
                msgList.add(fmt.format(zfRoomType.getCreateTime()));
                if (res == 1) {
                    msgList.add("审核已通过");
                } else {
                    msgList.add("审核未通过");
                }
                String str = "";
                if (examineRemarks.length() > 20) {
                    str = examineRemarks.substring(0, 16) + "...";
                } else {
                    str = examineRemarks;
                }
                CommonInfo one = commonInfoService.findOne(292);
                msgList.add(str);
                msgList.add(fmt.format(LocalDateTime.now()));
                SenInfoCheckUtil.sendMsg(userEntity.getOpenId(), one.getValue(), msgList, 1);
            }
            MessageInfo messageInfo = new MessageInfo();
            String content = "";
            if (res == 1) {
                content = "您的房源《" + zfRoomType.getTitle() + "》审核已通过";
            } else {
                content = "您的房源《" + zfRoomType.getTitle() + "》审核未通过,原因是:" + examineRemarks;
            }
            messageInfo.setTitle("审核通知");
            messageInfo.setState(String.valueOf(6));
            messageInfo.setContent(content);
            messageInfo.setUserName(userEntity.getUserName());
            messageInfo.setUserId(String.valueOf(userEntity.getUserId()));
            messageInfo.setCreateAt(DateUtils.format(new Date(), DateUtils.DATE_TIME_PATTERN));
            messageInfo.setIsSee("0");
            messageInfo.setState("7");
            messageService.saveBody(messageInfo);

            if (StringUtils.isNotEmpty(userEntity.getClientid())) {
                userService.pushToSingle("审核通知", content, userEntity.getClientid());
            }

            return Result.upStatus(baseMapper.updateById(zfRoomType));
        }


    }

    @Override
    public Result recommend(Long typeId) {

        ZfRoomType roomType = baseMapper.selectOne(new QueryWrapper<ZfRoomType>().eq("type_id", typeId));
        if (roomType == null) {
            return Result.error("当前服务不存在!");
        }
        if (roomType.getIsRecommend() == 0) {
            roomType.setIsRecommend(1);
            baseMapper.updateById(roomType);
            return Result.success("推荐成功!");
        } else {
            roomType.setIsRecommend(0);
            baseMapper.updateById(roomType);
            return Result.success("取消推荐成功!");
        }
    }

    @Override
    public Result banType(Long typeId, String banRemarks) {
        ZfRoomType zfRoomType = baseMapper.selectById(typeId);
        if (zfRoomType != null) {
            if (zfRoomType.getStatus() == 2) {
                zfRoomType.setStatus(4);
                zfRoomType.setIsEnable(0);
            } else {
                zfRoomType.setStatus(2);
                zfRoomType.setIsEnable(1);
            }
            zfRoomType.setBanRemarks(banRemarks);
            return Result.upStatus(baseMapper.updateById(zfRoomType));
        } else {
            return Result.error("当前服务不存在,请刷新后重试");
        }

    }

    @Override
    public HashMap<String, Object> getZfInfo(Long userId) {
        HashMap<String, Object> hashMap = new HashMap<>();
        int allCount = baseMapper.selectCount(new QueryWrapper<ZfRoomType>().eq("user_id", userId));
        int upCount = baseMapper.selectCount(new QueryWrapper<ZfRoomType>().eq("user_id", userId).eq("is_enable", 1));
        int zuCount = baseMapper.selectCount(new QueryWrapper<ZfRoomType>().eq("user_id", userId)
                .eq("is_enable", 1).eq("status",5));
        int browseCount = scBrowseService.count(new QueryWrapper<ScBrowse>()
                .last(" where type_id in (select type_id from zf_room_type where user_id=" + userId + ") "));
        hashMap.put("allCount", allCount);
        hashMap.put("upCount", upCount);
        hashMap.put("zuCount", zuCount);
        hashMap.put("browseCount", browseCount);
        return hashMap;


    }

    @Override
    public HashMap<String, Object> getStatistics(Long userId) {
        HashMap<String, Object> hashMap = new HashMap<>();
        int waitExamine = baseMapper.selectCount(new QueryWrapper<ZfRoomType>().eq("user_id", userId).eq("status", 1));
        int accumulate = baseMapper.selectCount(new QueryWrapper<ZfRoomType>().eq("user_id", userId).eq("is_enable", 0).eq("status", 2));
        int upCount = baseMapper.selectCount(new QueryWrapper<ZfRoomType>().eq("user_id", userId).eq("is_enable", 1).eq("status", 2));
        hashMap.put("waitExamine", waitExamine);
        hashMap.put("accumulate", accumulate);
        hashMap.put("upCount", upCount);
        return hashMap;


    }
}
