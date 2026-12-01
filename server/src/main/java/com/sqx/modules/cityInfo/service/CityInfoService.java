package com.sqx.modules.cityInfo.service;

import com.sqx.modules.cityInfo.entity.CityInfo;
import com.baomidou.mybatisplus.extension.service.IService;
import com.sqx.common.utils.Result;
import com.baomidou.mybatisplus.core.metadata.IPage;

import java.util.List;

/**
 * 城市 服务类
 * @author wuChang
 * @since 2023-11-20
 */

public interface CityInfoService extends IService<CityInfo> {
    /**
     * 新增或修改城市
     */
    Result saveCityInfo (CityInfo cityInfo);

    /**
     * 获取改城市列表
     */
    IPage<CityInfo> getCityInfoList(Integer page, Integer limit, CityInfo cityInfo);

    List<CityInfo> getCityTreeList(Integer type, String name);

    Result deleteCity(Long infoId);
}
