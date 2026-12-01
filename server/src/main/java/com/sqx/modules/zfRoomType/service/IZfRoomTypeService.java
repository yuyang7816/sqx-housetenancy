package com.sqx.modules.zfRoomType.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.sqx.common.utils.Result;
import com.sqx.modules.zfRoomType.entity.ZfRoomType;
import com.baomidou.mybatisplus.extension.service.IService;
import com.sqx.modules.zfRoomType.vo.ZfRoomTypeVo;

import java.util.HashMap;

/**
 * <p>
 * 房型表 服务类
 * </p>
 *
 * @author wuChang
 * @since 2023-08-23
 */
public interface IZfRoomTypeService extends IService<ZfRoomType> {

    Result saveRoomType(ZfRoomType zfRoomType);


    Result showAndDown(Long userId, Long typeId);

    Result updateRoomStatus(Long userId, Long typeId);

    Result deleteRoomType(Long userId, Long typeId);

    ZfRoomTypeVo getRoomTypeById(Long userId, Long typeId);

    IPage<ZfRoomTypeVo> getRoomTypeList(Integer page, Integer limit, ZfRoomTypeVo zfRoomTypeVo);

    Result examine(Integer res, Long typeId, String examineRemarks);

    Result recommend(Long typeId);

    Result banType(Long typeId, String banRemarks);

    HashMap<String,Object> getZfInfo(Long userId);

    HashMap<String,Object> getStatistics(Long userId);
}
