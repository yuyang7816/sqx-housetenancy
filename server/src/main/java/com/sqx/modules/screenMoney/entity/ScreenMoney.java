package com.sqx.modules.screenMoney.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

/**
 *
 * 价格筛选
 *
 * @author wuChang
 * @since 2023-11-20
 */
@Data
@TableName("screen_money")
public class ScreenMoney implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 筛选id
     */
    @ApiModelProperty("筛选id")
    @TableId(value = "screen_id", type = IdType.AUTO)
    private Long screenId;

    /**
     * 1价格筛选 2户型筛选
     */
    @ApiModelProperty("1价格筛选 2户型筛选")
    private Integer type;
    /**
     * 最小价格|最小户型
     */
    @ApiModelProperty("最小价格")
    private Integer minMoney;

    /**
     * 最大价格|最大户型
     */
    @ApiModelProperty("最大价格")
    private Integer maxMoney;

    /**
     * 排序
     */
    @ApiModelProperty("排序")
    private Integer sort;

    /**
     * 创建时间
     */
    @ApiModelProperty("创建时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime createTime;


}
