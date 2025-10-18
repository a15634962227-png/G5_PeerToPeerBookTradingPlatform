package com.dao;

import com.entity.SecondHandBookEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.SecondHandBookVO;
import com.entity.view.SecondHandBookView;


/**
 * 二手书籍
 * 
 * @author 
 * @email 
 * @date 2023-02-23 17:53:12
 */
public interface SecondHandBookDao extends BaseMapper<SecondHandBookEntity> {
	
	List<SecondHandBookVO> selectListVO(@Param("ew") Wrapper<SecondHandBookEntity> wrapper);
	
	SecondHandBookVO selectVO(@Param("ew") Wrapper<SecondHandBookEntity> wrapper);
	
	List<SecondHandBookView> selectListView(@Param("ew") Wrapper<SecondHandBookEntity> wrapper);

	List<SecondHandBookView> selectListView(Pagination page,@Param("ew") Wrapper<SecondHandBookEntity> wrapper);
	
	SecondHandBookView selectView(@Param("ew") Wrapper<SecondHandBookEntity> wrapper);
	

}
