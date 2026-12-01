package com.sqx.modules.zfRoomType.dao;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.sqx.modules.zfRoomType.entity.ZfRoomType;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.sqx.modules.zfRoomType.vo.ZfRoomTypeVo;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

/**
 * <p>
 * 房型表 Mapper 接口
 * </p>
 *
 * @author wuChang
 * @since 2023-08-23
 */
@Mapper
public interface ZfRoomTypeDao extends BaseMapper<ZfRoomType> {

    ZfRoomTypeVo getDataById(@Param("userId") Long userId, @Param("typeId") Long typeId);

    IPage<ZfRoomTypeVo> getRoomTypeList(@Param("pages") Page<ZfRoomTypeVo> pages, @Param("zfRoomTypeVo") ZfRoomTypeVo zfRoomTypeVo);
}
