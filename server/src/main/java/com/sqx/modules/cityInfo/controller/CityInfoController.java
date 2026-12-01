package com.sqx.modules.cityInfo.controller;

import com.sqx.common.utils.Result;
import com.sqx.modules.cityInfo.entity.CityInfo;
import com.sqx.modules.cityInfo.service.CityInfoService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 城市-用户端
 * @author wuChang
 * @since 2023-11-20
 */
@RestController
@Api(value = "城市-用户端", tags = {"城市-用户端"})
@RequestMapping("/app/cityInfo/")
public class CityInfoController {
    @Autowired
    private CityInfoService cityInfoService;

    /**
     * 获取城市列表(Tree)
     */
    @ApiOperation("获取城市列表(Tree)")
    @GetMapping(value = "getCityInfoList")
    public Result getCityTreeList(Integer type,String name){
        return Result.success().put("data", cityInfoService.getCityTreeList(type,name));
    }
}
