package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.BookCategoryDao;
import com.entity.BookCategoryEntity;
import com.service.BookCategoryService;
import com.entity.vo.BookCategoryVO;
import com.entity.view.BookCategoryView;

@Service("bookCategoryService")
public class BookCategoryServiceImpl extends ServiceImpl<BookCategoryDao, BookCategoryEntity> implements BookCategoryService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<BookCategoryEntity> page = this.selectPage(
                new Query<BookCategoryEntity>(params).getPage(),
                new EntityWrapper<BookCategoryEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<BookCategoryEntity> wrapper) {
		  Page<BookCategoryView> page =new Query<BookCategoryView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<BookCategoryVO> selectListVO(Wrapper<BookCategoryEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public BookCategoryVO selectVO(Wrapper<BookCategoryEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<BookCategoryView> selectListView(Wrapper<BookCategoryEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public BookCategoryView selectView(Wrapper<BookCategoryEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
