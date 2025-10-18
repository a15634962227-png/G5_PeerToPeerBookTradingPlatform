package com.entity.view;

import com.entity.SecondHandBookCommentEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
 

/**
 * 二手书籍评论表
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2023-02-23 17:53:13
 */
@TableName("second_hand_book_comment")
public class SecondHandBookCommentView  extends SecondHandBookCommentEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public SecondHandBookCommentView(){
	}
 
 	public SecondHandBookCommentView(SecondHandBookCommentEntity secondHandBookCommentEntity){
 	try {
			BeanUtils.copyProperties(this, secondHandBookCommentEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}
}
