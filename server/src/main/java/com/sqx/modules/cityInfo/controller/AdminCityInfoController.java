package com.sqx.modules.cityInfo.controller;

import com.sqx.common.utils.Result;
import com.sqx.modules.cityInfo.entity.CityInfo;
import com.sqx.modules.cityInfo.service.CityInfoService;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 城市-用户端
 * @author wuChang
 * @since 2023-11-20
 */
@RestController
@Api(value = "城市-用户端", tags = {"城市-用户端"})
@RequestMapping("/admin/cityInfo/")
public class AdminCityInfoController {
    @Autowired
    private CityInfoService cityInfoService;

    /**
     * 新增或修改城市
     */
    @ApiOperation("新增或修改城市")
    @PostMapping(value = "saveCityInfo")
    public Result saveCityInfo(CityInfo cityInfo) {
        return cityInfoService.saveCityInfo(cityInfo);
    }

    /**
     * 获取城市列表
     */
    @ApiOperation("获取城市列表")
    @GetMapping(value = "getCityInfoList")
    public Result getCityInfoList(Integer page, Integer limit, CityInfo cityInfo) {

        return Result.success().put("data", cityInfoService.getCityInfoList(page, limit, cityInfo));
    }
    /**
     * 获取城市列表(Tree)
     */
    @ApiOperation("获取城市列表(Tree)")
    @GetMapping(value = "getCityTreeList")
    public Result getCityTreeList(Integer type,String name){
        return Result.success().put("data", cityInfoService.getCityTreeList(type,name));
    }

    /**
     * 删除城市信息
     */
    @ApiOperation("删除城市信息")
    @PostMapping(value = "deleteCity")
    public Result deleteCity(Long infoId) {
        return cityInfoService.deleteCity(infoId);
    }
}
