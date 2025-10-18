package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.BookCategoryEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.BookCategoryVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.BookCategoryView;


/**
 * 书籍分类
 *
 * @author 
 * @email 
 * @date 2023-02-23 17:53:12
 */
public interface BookCategoryService extends IService<BookCategoryEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<BookCategoryVO> selectListVO(Wrapper<BookCategoryEntity> wrapper);
   	
   	BookCategoryVO selectVO(@Param("ew") Wrapper<BookCategoryEntity> wrapper);
   	
   	List<BookCategoryView> selectListView(Wrapper<BookCategoryEntity> wrapper);
   	
   	BookCategoryView selectView(@Param("ew") Wrapper<BookCategoryEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<BookCategoryEntity> wrapper);
   	

}

