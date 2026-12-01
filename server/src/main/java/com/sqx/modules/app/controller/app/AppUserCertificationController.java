package com.sqx.modules.app.controller.app;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.sqx.common.utils.Result;
import com.sqx.modules.app.annotation.Login;
import com.sqx.modules.app.entity.UserCertification;
import com.sqx.modules.app.service.UserCertificationService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import io.swagger.annotations.ApiParam;
import lombok.AllArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

@RestController
@RequestMapping("/app/userCertification/")
@Api(value = "实名认证-用户端", tags = {"实名认证-用户端"})
public class AppUserCertificationController {
    @Autowired
    private UserCertificationService userCertificationService;

    /**
     * 实名认证
     **/
    @Login
    @RequestMapping("insertCertification")
    @ApiOperation("实名认证")
    public Result insertCertification(@RequestAttribute Long userId, UserCertification userCertification) {
        userCertification.setUserId(userId);
        return userCertificationService.insertCertification(userCertification);

    }

    /**
     * 修改实名认证
     **/
    @Login
    @RequestMapping("updateCertification")
    @ApiOperation("修改实名认证")
    public Result updateCertification(@RequestAttribute Long userId, UserCertification userCertification) {
        userCertification.setUserId(userId);
        return userCertificationService.updateCertification(userCertification);

    }

    /**
     * 查询自己的实名信息
     */
    @RequestMapping("queryInsert")
    @Login
    @ApiOperation("查询自己的实名信息")
    public Result queryInsert(@RequestAttribute Long userId) {

        return Result.success().put("data", userCertificationService.getOne(new QueryWrapper<UserCertification>().eq("user_id", userId)));
    }
}
