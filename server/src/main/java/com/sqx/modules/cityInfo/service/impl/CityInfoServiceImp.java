package com.sqx.modules.cityInfo.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.sqx.modules.cityInfo.entity.CityInfo;
import com.sqx.modules.cityInfo.dao.CityInfoDao;
import com.sqx.modules.cityInfo.service.CityInfoService;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;
import com.sqx.common.utils.Result;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedList;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 城市 服务实现类
 * @author wuChang
 * @since 2023-11-20
 */
@Service
public class CityInfoServiceImp extends ServiceImpl<CityInfoDao, CityInfo> implements CityInfoService {


    @Override
    public Result saveCityInfo(CityInfo cityInfo) {
        if (cityInfo.getInfoId() != null) {
            return Result.upStatus(baseMapper.updateById(cityInfo));
        } else {
            cityInfo.setCreateTime(LocalDateTime.now());
            return Result.upStatus(baseMapper.insert(cityInfo));
        }
    }

    @Override
    public IPage<CityInfo> getCityInfoList(Integer page, Integer limit, CityInfo cityInfo) {
        Page<CityInfo> pages;
        if (page != null && limit != null) {
            pages = new Page<>(page, limit);
        } else {
            pages = new Page<>();
            pages.setSize(-1);
        }
        return baseMapper.selectPage(pages, new QueryWrapper<>(cityInfo).orderByAsc("sort"));
    }

    @Override
    public List<CityInfo> getCityTreeList(Integer type, String name) {
        List<CityInfo> cityInfoList = new ArrayList<>();

        CityInfo cityInfo = baseMapper.selectOne(new QueryWrapper<CityInfo>().eq("name", name));
        if (cityInfo != null) {
            List<CityInfo> list = baseMapper.selectList(new QueryWrapper<CityInfo>().eq("parent_id", cityInfo.getInfoId()).eq("type", type));

            cityInfoList = getChildren(cityInfo.getInfoId(), list,type);

        }

        return cityInfoList;

    }

    //递归获取children节点
    private List<CityInfo> getChildren(Long parentId, List<CityInfo> colList,Integer type) {
        //孩子集合
        LinkedList<CityInfo> colLinkedList = new LinkedList<>();
        colList.forEach(data -> {
            if (parentId.equals(data.getParentId())) {
                colLinkedList.add(data);
            }
        });

        // 递归退出条件
        if (colLinkedList.isEmpty()) {
            return null;
        }
        // 把子菜单的子菜单再递归循环一遍
        colLinkedList.forEach(data -> {
            data.setChildrenList(getChildren(data.getInfoId(), baseMapper.selectList(new QueryWrapper<CityInfo>().eq("parent_id", data.getInfoId()).eq("type", type)),type));
        });
        return colLinkedList.stream().sorted(Comparator.comparing(CityInfo::getSort)).collect(Collectors.toList());
    }


    @Override
    public Result deleteCity(Long infoId) {
        CityInfo cityInfo = baseMapper.selectById(infoId);
        if (cityInfo == null) {
            return Result.error("所选城市不存在");
        }
        int count = baseMapper.selectCount(new QueryWrapper<CityInfo>().eq("parent_id", infoId));
        if (count > 0) {
            return Result.error("请先删除下级");
        }
        return Result.upStatus(baseMapper.deleteById(infoId));

    }


}
