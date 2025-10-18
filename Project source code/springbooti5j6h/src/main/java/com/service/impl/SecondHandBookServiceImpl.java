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


import com.dao.SecondHandBookDao;
import com.entity.SecondHandBookEntity;
import com.service.SecondHandBookService;
import com.entity.vo.SecondHandBookVO;
import com.entity.view.SecondHandBookView;

@Service("secondHandBookService")
public class SecondHandBookServiceImpl extends ServiceImpl<SecondHandBookDao, SecondHandBookEntity> implements SecondHandBookService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<SecondHandBookEntity> page = this.selectPage(
                new Query<SecondHandBookEntity>(params).getPage(),
                new EntityWrapper<SecondHandBookEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<SecondHandBookEntity> wrapper) {
		  Page<SecondHandBookView> page =new Query<SecondHandBookView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<SecondHandBookVO> selectListVO(Wrapper<SecondHandBookEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public SecondHandBookVO selectVO(Wrapper<SecondHandBookEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<SecondHandBookView> selectListView(Wrapper<SecondHandBookEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public SecondHandBookView selectView(Wrapper<SecondHandBookEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
