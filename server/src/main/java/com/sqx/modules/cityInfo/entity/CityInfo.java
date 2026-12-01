package com.sqx.modules.cityInfo.entity;

import com.baomidou.mybatisplus.annotation.*;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.util.List;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 *
 * 城市
 *
 * @author wuChang
 * @since 2023-11-20
 */
@Data
@TableName("city_info")
public class CityInfo implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 信息id
     */
    @ApiModelProperty("信息id")
    @TableId(value = "info_id", type = IdType.AUTO)
    private Long infoId;

    /**
     * 1区 2地铁
     */
    @ApiModelProperty("1区 2地铁")
    private Integer type;

    /**
     * 名称
     */
    @ApiModelProperty("名称")
    private String name;

    /**
     * 排序
     */
    @ApiModelProperty("排序")
    private Integer sort;

    /**
     * 上级id
     */
    @ApiModelProperty("上级id")
    private Long parentId;

    /**
     * 创建时间
     */
    @ApiModelProperty("创建时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime createTime;

    @TableField(exist = false)
    private List<CityInfo> childrenList;
}
