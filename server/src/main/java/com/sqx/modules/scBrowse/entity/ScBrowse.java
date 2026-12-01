package com.sqx.modules.scBrowse.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.sqx.modules.app.entity.UserEntity;
import com.sqx.modules.zfRoomType.entity.ZfRoomType;
import com.sqx.modules.zfRoomType.vo.ZfRoomTypeVo;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Date;

@Data
@TableName("sc_browse")
public class ScBrowse implements Serializable {
    private static final long serialVersionUID = 1L;
    /**
     * 浏览记录id
     */
    @TableId(type = IdType.AUTO)
    private Long browseId;
    /**
     * 访问人id
     */
    private Long userId;

    @TableField(exist = false)
    private UserEntity userEntity;

    /**
     * 房源id
     */
    private Long typeId;



    /**
     * 更新时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private LocalDateTime updateTime;
    /**
     * 房源信息
     */
    @TableField(exist = false)
    private ZfRoomType zfRoomType;

}
