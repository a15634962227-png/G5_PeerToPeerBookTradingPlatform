package com.dao;

import com.entity.BookCategoryEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.BookCategoryVO;
import com.entity.view.BookCategoryView;


/**
 * 书籍分类
 * 
 * @author 
 * @email 
 * @date 2023-02-23 17:53:12
 */
public interface BookCategoryDao extends BaseMapper<BookCategoryEntity> {
	
	List<BookCategoryVO> selectListVO(@Param("ew") Wrapper<BookCategoryEntity> wrapper);
	
	BookCategoryVO selectVO(@Param("ew") Wrapper<BookCategoryEntity> wrapper);
	
	List<BookCategoryView> selectListView(@Param("ew") Wrapper<BookCategoryEntity> wrapper);

	List<BookCategoryView> selectListView(Pagination page,@Param("ew") Wrapper<BookCategoryEntity> wrapper);
	
	BookCategoryView selectView(@Param("ew") Wrapper<BookCategoryEntity> wrapper);
	

}
