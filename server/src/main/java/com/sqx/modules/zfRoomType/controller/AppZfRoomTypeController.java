package com.sqx.modules.zfRoomType.controller;

import com.sqx.common.utils.Result;
import com.sqx.modules.app.annotation.Login;
import com.sqx.modules.search.service.SearchService;
import com.sqx.modules.zfRoomType.entity.ZfRoomType;
import com.sqx.modules.zfRoomType.service.IZfRoomTypeService;
import com.sqx.modules.zfRoomType.vo.ZfRoomTypeVo;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

/**
 * <p>
 * 房型表
 * </p>
 *
 * @author wuChang
 * @since 2023-08-23
 */
@RestController
@RequestMapping("/app/zfRoomType/")
@Api(value = "房型管理-用户端", tags = {"房型管理-用户端"})
public class AppZfRoomTypeController {

    @Autowired
    private IZfRoomTypeService roomTypeService;
    @Autowired
    private SearchService searchService;

    @Login
    @ApiOperation("新增或修改房源")
    @PostMapping("saveRoomType")
    public Result saveRoomType(@RequestAttribute("userId") Long userId, @RequestBody ZfRoomType zfRoomType) {
        zfRoomType.setStatus(1);
        zfRoomType.setUserId(userId);
        return roomTypeService.saveRoomType(zfRoomType);
    }

    @Login
    @ApiOperation("修改库存")
    @PostMapping("updateRoomTypeInventory")
    public Result updateRoomTypeInventory(Long typeId,Integer inventory) {
        ZfRoomType zfRoomType=new ZfRoomType();
        zfRoomType.setTypeId(typeId);
        zfRoomType.setInventory(inventory);
        roomTypeService.updateById(zfRoomType);
        return Result.success();
    }

    @Login
    @ApiOperation("获取我发布的房源列表")
    @GetMapping("getMyRoomTypeList")
    public Result getMyRoomTypeList(@RequestAttribute("userId") Long userId, Integer page, Integer limit, ZfRoomTypeVo zfRoomTypeVo) {
        zfRoomTypeVo.setUserId(userId);
        return Result.success().put("data", roomTypeService.getRoomTypeList(page, limit, zfRoomTypeVo));
    }

    @Login
    @ApiOperation("房源上下架")
    @PostMapping("showAndDown")
    public Result showAndDown(@RequestAttribute("userId") Long userId, Long typeId) {
        return roomTypeService.showAndDown(userId, typeId);
    }

    @Login
    @ApiOperation("房源上下架")
    @PostMapping("updateRoomStatus")
    public Result updateRoomStatus(@RequestAttribute("userId") Long userId, Long typeId) {

        return roomTypeService.updateRoomStatus(userId, typeId);
    }

    @Login
    @ApiOperation("删除房源")
    @PostMapping("deleteRoomType")
    public Result deleteRoomType(@RequestAttribute("userId") Long userId, Long typeId) {
        return roomTypeService.deleteRoomType(userId, typeId);
    }


    @ApiOperation("根据id查询房源详情")
    @GetMapping("getRoomTypeById")
    public Result getRoomTypeById(Long userId, Long typeId) {
        return Result.success().put("data", roomTypeService.getRoomTypeById(userId, typeId));
    }


    @ApiOperation("获取房源列表")
    @GetMapping("getRoomTypeList")
    public Result getRoomTypeList(Integer page, Integer limit, ZfRoomTypeVo zfRoomTypeVo) {
        zfRoomTypeVo.setIsEnable(1);
        zfRoomTypeVo.setStatus(2);
        //搜索记录
        if (zfRoomTypeVo.getSearchUserId() != null && StringUtils.isNotBlank(zfRoomTypeVo.getTitle())) {
            searchService.insertSearch(zfRoomTypeVo.getSearchUserId(), zfRoomTypeVo.getTitle());
        }
        return Result.success().put("data", roomTypeService.getRoomTypeList(page, limit, zfRoomTypeVo));
    }

    @Login
    @ApiOperation("获取发布数据")
    @GetMapping("getZfInfo")
    public Result getZfInfo(@RequestAttribute("userId") Long userId) {
        return Result.success().put("data", roomTypeService.getZfInfo(userId));
    }

    @Login
    @ApiOperation("房源发布角标")
    @GetMapping("getStatistics")
    public Result getStatistics(@RequestAttribute("userId") Long userId) {
        return Result.success().put("data", roomTypeService.getStatistics(userId));
    }
}
