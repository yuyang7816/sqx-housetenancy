package com.sqx.modules.zfRoomType.vo;

import com.baomidou.mybatisplus.annotation.TableField;
import com.sqx.modules.zfRoomType.entity.ZfRoomType;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;

@Data
public class ZfRoomTypeVo extends ZfRoomType implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 是否已关注 0否 1是
     */
    private Integer isFollow;
    /**
     * 搜索: 最小金额
     */
    private Integer minMoney;
    /**
     * 搜索: 最大金额
     */
    private Integer maxMoney;
    /**
     * 搜索:距离筛选
     */
    private Integer maxDistance;
    /**
     * 搜索:最小室
     */
    private Integer minBedroomCount;
    /**
     * 搜索:最大室
     */
    private Integer maxBedroomCount;


    /**
     * 发布人手机号
     */
    private String phone;
    /**
     * 发布人昵称
     */
    private String userName;
    /**
     * 发布人头像
     */
    private String avatar;
    /**
     * 企业名称
     */
    private String enterpriseName;
    /**
     * 营业执照图片
     */
    private String businessLicenseImg;
    /**
     * 距离
     */
    private Double distance;
    /**
     * 经度
     */
    private Double searchLng;
    /**
     * 纬度
     */
    private Double searchLat;

    /**
     * 浏览次数
     */
    private Integer browseCount;

    /**
     * 微信号
     */
    private String zfWxCode;

    /**
     * 房源描述
     */
    private String zfDescribe;

    private String floors;



}
