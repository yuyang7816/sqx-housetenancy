package com.sqx.modules.scFollow.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.sqx.common.utils.Result;
import com.sqx.modules.app.entity.UserEntity;
import com.sqx.modules.scFollow.dao.ScFollowDao;
import com.sqx.modules.scFollow.entity.ScFollow;
import com.sqx.modules.scFollow.service.ScFollowService;

import com.sqx.modules.zfRoomType.service.IZfRoomTypeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.Date;


@Service
public class ScFollowServiceImpl extends ServiceImpl<ScFollowDao, ScFollow> implements ScFollowService {
    @Autowired
    private ScFollowDao scFollowDao;
    @Autowired
    private IZfRoomTypeService roomTypeService;

    @Override
    public IPage<ScFollow> getMyFollowList(Integer page, Integer limit, ScFollow follow) {
        Page<ScFollow> pages;
        if (page != null && limit != null) {
            pages = new Page<>(page, limit);
        } else {
            pages = new Page<>();
        }
        IPage<ScFollow> followIPage = baseMapper.selectPage(pages, new QueryWrapper<>(follow).orderByDesc("create_time"));
        for (ScFollow record : followIPage.getRecords()) {
            record.setZfRoomType(roomTypeService.getById(record.getTypeId()));
        }

        return followIPage;

    }

    @Override
    public Result updateFollow(ScFollow follow) {
        ScFollow scFollow = scFollowDao.selectOne(new QueryWrapper<ScFollow>().eq("user_id", follow.getUserId()).eq("type_id", follow.getTypeId()));
        if (scFollow != null) {
            scFollowDao.deleteById(scFollow.getFollowId());
            return Result.success("取消收藏成功");
        } else {
            follow.setCreateTime(LocalDateTime.now());
            scFollowDao.insert(follow);
            return Result.success("收藏成功");
        }
    }

    @Override
    public IPage<UserEntity> getMyFollowList(Long userId, Integer page, Integer limit) {
        Page<UserEntity> pages;
        if (page != null && limit != null) {
            pages = new Page<>(page, limit);
        } else {
            pages = new Page<>();
        }
        return baseMapper.getMyFollowList(pages, userId);

    }



}
