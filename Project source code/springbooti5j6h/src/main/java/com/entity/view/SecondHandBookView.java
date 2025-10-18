package com.entity.view;

import com.entity.SecondHandBookEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
 

/**
 * 二手书籍
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2023-02-23 17:53:12
 */
@TableName("second_hand_book")
public class SecondHandBookView  extends SecondHandBookEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public SecondHandBookView(){
	}
 
 	public SecondHandBookView(SecondHandBookEntity secondHandBookEntity){
 	try {
			BeanUtils.copyProperties(this, secondHandBookEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}
}
