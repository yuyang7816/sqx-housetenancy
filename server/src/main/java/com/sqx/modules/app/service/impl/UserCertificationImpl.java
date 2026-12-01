package com.sqx.modules.app.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.sqx.common.utils.DateUtils;
import com.sqx.common.utils.Result;
import com.sqx.modules.app.dao.UserCertificationDao;
import com.sqx.modules.app.dao.UserDao;
import com.sqx.modules.app.entity.UserCertification;
import com.sqx.modules.app.entity.UserEntity;
import com.sqx.modules.app.service.UserCertificationService;
import com.sqx.modules.app.service.UserService;
import com.sqx.modules.app.utils.VerifyIdCardUtils;
import com.sqx.modules.common.entity.CommonInfo;
import com.sqx.modules.common.service.CommonInfoService;
import com.sqx.modules.message.entity.MessageInfo;
import com.sqx.modules.message.service.MessageService;
import com.sqx.modules.utils.SenInfoCheckUtil;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import weixin.popular.bean.message.templatemessage.TemplateMessageItem;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.List;

@Service
public class UserCertificationImpl extends ServiceImpl<UserCertificationDao, UserCertification> implements UserCertificationService {
    @Autowired
    private UserDao userDao;
    @Autowired
    private CommonInfoService commonInfoService;
    @Autowired
    private MessageService messageService;
    @Autowired
    private UserService userService;

    @Override
    public Result insertCertification(UserCertification userCertification) {
        QueryWrapper<UserCertification> queryWrapper = new QueryWrapper<UserCertification>().eq("user_id", userCertification.getUserId());

        UserCertification certification = baseMapper.selectOne(queryWrapper);
        if (certification != null) {
            return Result.error("您已经提交过了");
        }
        queryWrapper = new QueryWrapper<UserCertification>().eq("identity_card_number", userCertification.getIdentityCardNumber());
        certification = baseMapper.selectOne(queryWrapper);
        if (certification != null) {
            return Result.error("身份证号已被其他账户绑定");
        }

        userCertification.setCreateTime(LocalDateTime.now());
        userCertification.setStatus(0);
        userCertification.setIsSubmit(0);
        return Result.upStatus(baseMapper.insert(userCertification));
    }


    public static Integer getAgeByCertId(String certId) {
        String birthday = "";
        if (certId.length() == 18) {
            birthday = certId.substring(6, 10) + "/"
                    + certId.substring(10, 12) + "/"
                    + certId.substring(12, 14);
        }
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy/MM/dd");
        Date now = new Date();
        Date birth = new Date();
        try {
            birth = sdf.parse(birthday);
        } catch (ParseException e) {
        }
        long intervalMilli = now.getTime() - birth.getTime();
        int age = (int) (intervalMilli / (24 * 60 * 60 * 1000)) / 365;
        return age;
    }


    @Override
    public IPage<UserCertification> queryCertification(Integer page, Integer limit, UserCertification userCertification) {
        Page<UserCertification> pages;
        if (page != null && limit != null) {
            pages = new Page<>(page, limit);
        } else {
            pages = new Page<>();
            pages.setSize(-1);
        }
        IPage<UserCertification> selectPage = baseMapper.selectPage(pages, new QueryWrapper<>(userCertification).orderByDesc("create_time"));
        for (UserCertification record : selectPage.getRecords()) {
            record.setUserEntity(userDao.selectById(record.getUserId()));
        }
        return selectPage;
    }


    @Override
    public Result auditorUserCertification(Integer status, Long id, String remark, Integer isSubmit) {
        UserCertification userCertification = baseMapper.selectById(id);
        if (userCertification != null) {
            UserEntity userEntity = userDao.selectById(userCertification.getUserId());
            if (userEntity == null) {
                return Result.error("用户不存在");
            }
            if (status == 1) {
                if (StringUtils.isNotBlank(userCertification.getIdentityCardNumber())) {
                    Integer age = getAgeByCertId(userCertification.getIdentityCardNumber());
                    userEntity.setAge(age);
                }
                userEntity.setUserType(userCertification.getUserType());

                userDao.updateById(userEntity);
            }
            userCertification.setIsSubmit(isSubmit);
            userCertification.setStatus(status);
            userCertification.setRemark(remark);
            if (StringUtils.isNotBlank(userEntity.getOpenId())) {
                List<String> msgList = new ArrayList<>();
                msgList.add("实名认证");
                DateTimeFormatter fmt = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
                msgList.add(fmt.format(userCertification.getCreateTime()));
                if (status == 1) {
                    msgList.add("审核已通过");
                } else {
                    msgList.add("审核未通过");
                }
                String str = "";
                if (remark.length() > 20) {
                    str = remark.substring(0, 16) + "...";
                } else {
                    str = remark;
                }
                CommonInfo one = commonInfoService.findOne(292);
                msgList.add(str);
                msgList.add(fmt.format(LocalDateTime.now()));
                SenInfoCheckUtil.sendMsg(userEntity.getOpenId(), one.getValue(), msgList, 1);
            }
            String content = "";
            MessageInfo messageInfo = new MessageInfo();
            if (userCertification.getStatus() == 1) {
                content = "您的实名认证审核已通过";

            } else {
                content = "您的实名认证审核未通过,请在实名认证页面查看原因";
            }
            messageInfo.setContent(content);
            messageInfo.setTitle("审核通知");
            messageInfo.setState(String.valueOf(6));
            messageInfo.setUserName(userEntity.getUserName());
            messageInfo.setUserId(String.valueOf(userEntity.getUserId()));
            messageInfo.setCreateAt(DateUtils.format(new Date(), DateUtils.DATE_TIME_PATTERN));
            messageInfo.setIsSee("0");
            messageService.saveBody(messageInfo);

            if (StringUtils.isNotEmpty(userEntity.getClientid())) {
                userService.pushToSingle("审核通知", content, userEntity.getClientid());
            }
            int i = baseMapper.updateById(userCertification);
            if (status == 1) {
                baseMapper.update(null, Wrappers.<UserCertification>lambdaUpdate()
                        .set(UserCertification::getRemark, null)
                        .eq(UserCertification::getId, userCertification.getId()));
            }
            return Result.upStatus(i);
        } else {
            return Result.error("要审核的信息不存在！");
        }

    }

    @Override
    public Result updateCertification(UserCertification userCertification) {
        if (userCertification.getId() == null) {
            return Result.error("id不能为空");
        }
        UserCertification certification = baseMapper.selectById(userCertification.getId());
        if (certification == null) {
            return Result.error("实名认证信息不存在");
        }
        if (certification.getIsSubmit() == 1) {
            return Result.error("你无法再次提交");
        }
        userCertification.setStatus(0);
        return Result.upStatus(baseMapper.updateById(userCertification));

    }


}
