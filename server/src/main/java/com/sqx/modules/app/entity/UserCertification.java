package com.sqx.modules.app.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.SqlCondition;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * @author liyuan
 * @description user_certification
 * @date 2021-08-13
 */
@Data
@ApiModel("user_certification")
public class UserCertification implements Serializable {

    private static final long serialVersionUID = 1L;


    @ApiModelProperty("用户实名认证id")
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    @ApiModelProperty("用户id")
    private Long userId;

    @ApiModelProperty("认证类型  1普通用户 2企业用户")
    private Integer userType;

    @ApiModelProperty("真实姓名|法人姓名")
    private String realName;

    @ApiModelProperty("证件号码|法人身份证")
    private String identityCardNumber;

    @ApiModelProperty("联系电话")
    private String phone;

    @ApiModelProperty("身份证正面图片")
    private String identityCardFront;

    @ApiModelProperty("身份证反面图片")
    private String identityCardVerso;

    @ApiModelProperty("企业名称")
    private String enterpriseName;

    @ApiModelProperty("营业执照号")
    private String businessLicense;

   @ApiModelProperty("门头照片")
    private String doorHeadPhoto;

    @ApiModelProperty("营业执照图片")
    private String businessLicenseImg;

    @ApiModelProperty("0待审核 1已通过 2未通过")
    private Integer status;

    @ApiModelProperty("审核原因")
    private String remark;

    @ApiModelProperty("创建时间")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime createTime;

    @ApiModelProperty("是否允许提交0是 1否")
    private Integer isSubmit;

    /**
     * 主营范围
     */
    @ApiModelProperty("主营范围")
    private String mainBusinessScope;

    /**
     * 主营小区
     */
    @ApiModelProperty("主营小区")
    private String mainVillage;

    /**
     * 小区地址
     */
    @ApiModelProperty("小区地址")
    private String villageAddress;

    /**
     * 周围设施
     */
    @ApiModelProperty("周围设施")
    private String scopeFacilities;

    /**
     * 房源描述
     */
    @ApiModelProperty("房源描述")
    private String sourceDescribe;

    @TableField(exist = false)
    private UserEntity userEntity;


}
