package com.sqx.modules.zfRoomType.controller;

import com.sqx.common.utils.Result;
import com.sqx.modules.app.annotation.Login;
import com.sqx.modules.zfRoomType.entity.ZfRoomType;
import com.sqx.modules.zfRoomType.service.IZfRoomTypeService;
import com.sqx.modules.zfRoomType.vo.ZfRoomTypeVo;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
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
@RequestMapping("/admin/zfRoomType/")
@Api(value = "房型管理-用户端", tags = {"房型管理-用户端"})
public class AdminZfRoomTypeController {

    @Autowired
    private IZfRoomTypeService roomTypeService;

    @Login
    @ApiOperation("新增或修改房源")
    @PostMapping("saveRoomType")
    public Result saveRoomType( @RequestBody ZfRoomType zfRoomType) {
        zfRoomType.setStatus(2);
        return roomTypeService.saveRoomType(zfRoomType);
    }


    @ApiOperation("房源上下架")
    @PostMapping("showAndDown")
    public Result showAndDown(Long typeId) {
        return roomTypeService.showAndDown(null, typeId);
    }

    @ApiOperation("删除房源")
    @PostMapping("deleteRoomType")
    public Result deleteRoomType(Long typeId) {
        return roomTypeService.deleteRoomType(null, typeId);
    }


    @ApiOperation("根据id查询房源详情")
    @GetMapping("getRoomTypeById")
    public Result getRoomTypeById(Long userId, Long typeId) {
        return Result.success().put("data", roomTypeService.getRoomTypeById(userId, typeId));
    }

    @ApiOperation("获取房源列表")
    @GetMapping("getRoomTypeList")
    public Result getRoomTypeList(Integer page, Integer limit, ZfRoomTypeVo zfRoomTypeVo) {
        return Result.success().put("data", roomTypeService.getRoomTypeList(page, limit, zfRoomTypeVo));
    }

    /**
     * @param res            1审核通过2审核未通过
     * @param typeId         信息id
     * @param examineRemarks 拒绝理由
     * @return
     */
    @ApiOperation("管理审核房源")
    @PostMapping("examine")
    public Result examine(Integer res, Long typeId, String examineRemarks) {
        return roomTypeService.examine(res, typeId, examineRemarks);
    }

    @ApiOperation("推荐房源")
    @GetMapping("recommend")
    public Result recommend(Long typeId) {
        return roomTypeService.recommend(typeId);
    }
    @ApiOperation("封禁或取消封禁房源")
    @PostMapping("banType")
    public Result banType(Long typeId,String banRemarks) {
        return roomTypeService.banType(typeId,banRemarks);
    }
}
