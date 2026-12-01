package com.sqx.modules.apply.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.sqx.modules.app.entity.UserEntity;
import lombok.Data;

import java.io.Serializable;

/**
 * @description apply
 * @author fang
 * @date 2022-08-05
 */
@Data
public class Apply implements Serializable {

    private static final long serialVersionUID = 1L;


    /**
     * 申请id
     */
    @TableId(type = IdType.AUTO)
    private Long applyId;

    /**
     * 申请人
     */
    private String applyName;

    /**
     * 电话
     */
    private String applyPhone;

    /**
     * 地址
     */
    private String address;

    /**
     * 内容
     */
    private String applyContent;

    /**
     * 用户id
     */
    private Long userId;

    /**
     * 状态 1待审核 2通过 3拒绝
     */
    private Integer status;

    /**
     * 审核内容
     */
    private String auditContent;

    /**
     * 创建时间
     */
    private String createTime;

    @TableField(exist = false)
    private UserEntity user;

    public Apply() {}
}
