package com.sqx.modules.app.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.sqx.common.utils.Result;
import com.sqx.modules.app.entity.UserCertification;

public interface UserCertificationService extends IService<UserCertification> {

    Result insertCertification(UserCertification userCertification);


    IPage<UserCertification> queryCertification(Integer page, Integer limit, UserCertification userCertification);

    Result auditorUserCertification(Integer status, Long id, String remark, Integer isSubmit);

    Result updateCertification(UserCertification userCertification);
}
