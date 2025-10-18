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


import com.dao.SecondHandBookCommentDao;
import com.entity.SecondHandBookCommentEntity;
import com.service.SecondHandBookCommentService;
import com.entity.vo.SecondHandBookCommentVO;
import com.entity.view.SecondHandBookCommentView;

@Service("secondHandBookCommentService")
public class SecondHandBookCommentServiceImpl extends ServiceImpl<SecondHandBookCommentDao, SecondHandBookCommentEntity> implements SecondHandBookCommentService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<SecondHandBookCommentEntity> page = this.selectPage(
                new Query<SecondHandBookCommentEntity>(params).getPage(),
                new EntityWrapper<SecondHandBookCommentEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<SecondHandBookCommentEntity> wrapper) {
		  Page<SecondHandBookCommentView> page =new Query<SecondHandBookCommentView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<SecondHandBookCommentVO> selectListVO(Wrapper<SecondHandBookCommentEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public SecondHandBookCommentVO selectVO(Wrapper<SecondHandBookCommentEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<SecondHandBookCommentView> selectListView(Wrapper<SecondHandBookCommentEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public SecondHandBookCommentView selectView(Wrapper<SecondHandBookCommentEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
