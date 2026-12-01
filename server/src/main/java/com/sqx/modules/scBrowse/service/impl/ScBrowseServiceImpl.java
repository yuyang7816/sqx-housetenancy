package com.sqx.modules.scBrowse.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.sqx.common.utils.Result;
import com.sqx.modules.app.service.UserService;
import com.sqx.modules.scBrowse.dao.ScBrowseDao;
import com.sqx.modules.scBrowse.entity.ScBrowse;
import com.sqx.modules.scBrowse.service.ScBrowseService;
import com.sqx.modules.scFollow.entity.ScFollow;
import com.sqx.modules.scFollow.service.ScFollowService;
import com.sqx.modules.zfRoomType.entity.ZfRoomType;
import com.sqx.modules.zfRoomType.service.IZfRoomTypeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
public class ScBrowseServiceImpl extends ServiceImpl<ScBrowseDao, ScBrowse> implements ScBrowseService {
    @Autowired
    private ScBrowseDao browseDao;
    @Autowired
    private ScFollowService scFollowService;
    @Autowired
    private IZfRoomTypeService zfRoomTypeService;
    @Autowired
    private ScBrowseService scBrowseService;
    @Autowired
    private UserService userService;

    @Override
    public IPage<ScBrowse> getMyBrowse(Long userId, Integer page, Integer limit,Long typeId) {
        QueryWrapper<ScBrowse> wrapper = new QueryWrapper<ScBrowse>()
                .eq(userId!=null,"user_id", userId)
                .eq(typeId!=null,"type_id", typeId);
        Page<ScBrowse> pages;
        if (page != null && limit != null) {
            pages = new Page<>(page, limit);
        } else {
            pages = new Page<>();
        }

        wrapper.orderByDesc("update_time");
        IPage<ScBrowse> myBrowse = browseDao.selectPage(pages, wrapper);
        for (ScBrowse scBrowse : myBrowse.getRecords()) {
            ZfRoomType roomType = zfRoomTypeService.getById(scBrowse.getTypeId());
            if (roomType!=null){
                scBrowse.setZfRoomType(roomType);
            }
            scBrowse.setUserEntity(userService.getById(scBrowse.getUserId()));

        }
        return myBrowse;
    }

    @Override
    public Result selectAmount(Long userId) {

        Map<String, Object> map = new HashMap<>();

        //房型收藏
        Integer myScFollowCount = scFollowService.count(new QueryWrapper<ScFollow>().eq("user_id", userId));

        //历史浏览
        Integer browseCount = scBrowseService.getBaseMapper().selectCount(new QueryWrapper<ScBrowse>().eq("user_id", userId));

        map.put("browseCount", browseCount);
        map.put("myScFollowCount", myScFollowCount);
        return Result.success().put("data", map);


    }


}
