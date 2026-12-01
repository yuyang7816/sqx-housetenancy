package com.sqx.modules.zfRoomType.entity;

import com.baomidou.mybatisplus.annotation.*;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Getter;
import lombok.Setter;

/**
 * <p>
 * 房型表
 * </p>
 *
 * @author wuChang
 * @since 2023-08-23
 */
@Getter
@Setter
@TableName("zf_room_type")
@ApiModel(value = "ZfRoomType对象", description = "房型表")
public class ZfRoomType implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 信息id
     */
    @ApiModelProperty("信息id")
    @TableId(value = "type_id", type = IdType.AUTO)
    private Long typeId;

    /**
     * 1整租 2合租 3长租 4短租 5公寓
     */
    @ApiModelProperty("1整租 2合租 3长租 4短租 5公寓")
    private Integer dataType;

    /**
     * 标题
     */
    @ApiModelProperty("标题")
    private String title;

    /**
     * 首页图
     */
    @ApiModelProperty("室内图")
    private String roomImg;

    /**
     * 轮播图
     */
    @ApiModelProperty("视频")
    private String roomVideoUrl;

    /**
     * 省
     */
    @ApiModelProperty("省")
    private String province;

    /**
     * 市
     */
    @ApiModelProperty("市")
    private String city;

    /**
     * 区
     */
    @ApiModelProperty("区")
    private String district;

    /**
     * 街道
     */
    @ApiModelProperty("街道")
    private String street;

    /**
     * 地铁线路
     */
    private String metroLine;

    /**
     * 地铁
     */
    @ApiModelProperty("地铁")
    private String metro;

    /**
     * 经度
     */
    @ApiModelProperty("经度")
    private BigDecimal lng;

    /**
     * 纬度
     */
    @ApiModelProperty("纬度")
    private BigDecimal lat;

    /**
     * 详细地址
     */
    @ApiModelProperty("详细地址")
    private String address;

    /**
     * 价格
     */
    @ApiModelProperty("价格")
    private BigDecimal money;

    /**
     * 付款方式(字典)
     */
    @ApiModelProperty("付款方式(字典)")
    private String payWay;

    /**
     * 租金包含费用(字典)
     */
    @TableField(updateStrategy = FieldStrategy.IGNORED)
    @ApiModelProperty("租金包含费用(字典)")
    private String containCost;

    /**
     * 面积(单位:m²)
     */
    @ApiModelProperty("面积(单位:m²)")
    private BigDecimal roomArea;

    /**
     * 看房时间(字典)
     */
    @ApiModelProperty("看房时间(字典)")
    private String checkRoomTime;

    /**
     * 入住时间
     */
    @ApiModelProperty("入住时间")
    @JsonFormat(pattern = "yyyy-MM-dd")
    private LocalDate checkTime;

    /**
     * 房型-室
     */
    @ApiModelProperty("房型-室")
    private Integer bedroomCount;

    /**
     * 房型-厅
     */
    @ApiModelProperty("房型-厅")
    private Integer livingRoomCount;

    /**
     * 房型-卫
     */
    @ApiModelProperty("房型-卫")
    private Integer toiletCount;

    /**
     * 朝向(字典)
     */
    @ApiModelProperty("朝向(字典)")
    private String toward;

    /**
     * 发布人id
     */
    @ApiModelProperty("发布人id")
    private Long userId;

    @ApiModelProperty("搜索人id")
    @TableField(exist = false)
    private Long searchUserId;

    /**
     * 是否是推荐 0否 1是
     */
    @ApiModelProperty("是否是推荐 0否 1是")
    private Integer isRecommend;

    /**
     * 总楼层
     */
    @ApiModelProperty("总楼层")
    private Integer maxFloor;

    /**
     * 楼层
     */
    @ApiModelProperty("楼层")
    private Integer floor;

    /**
     * 状态 1待审核 2审核通过 3审核未通过 4已封禁
     */
    @ApiModelProperty("状态 1待审核 2审核通过 3审核未通过 4已封禁 5已租赁")
    private Integer status;

    /**
     * 1正常 2vip过期超出次数的服务已下架
     */
    @ApiModelProperty("1正常 2vip过期超出次数的服务已下架")
    private Integer state;

    /**
     * 审核备注
     */
    @ApiModelProperty("审核备注")
    private String examineRemarks;

    /**
     * 封禁备注
     */
    @ApiModelProperty("封禁备注")
    private String banRemarks;


    /**
     * 是否上架 0否 1是
     */
    @ApiModelProperty("是否上架 0否 1是")
    private Integer isEnable;

    /**
     * 1用戶发布 2企业发布
     */
    @ApiModelProperty("1用戶发布 2企业发布")
    private Integer userType;

    /**
     * 卧室设施(字典)
     */
    @ApiModelProperty("卧室设施(字典)")
    private String bedroomFacilities;

    /**
     * 公共设施(字典)
     */
    @ApiModelProperty("亮点(字典)")
    private String commonFacilities;

    /**
     * 库存
     */
    @ApiModelProperty("总库存")
    private Integer sumInventory;

    /**
     * 库存
     */
    @ApiModelProperty("库存")
    private Integer inventory;

    /**
     * 创建时间
     */
    @ApiModelProperty("创建时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime createTime;

    /**
     * 更新时间
     */
    @ApiModelProperty("更新时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime updateTime;


}
