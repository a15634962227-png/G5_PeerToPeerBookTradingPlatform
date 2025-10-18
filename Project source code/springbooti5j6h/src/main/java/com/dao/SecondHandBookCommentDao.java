package com.dao;

import com.entity.SecondHandBookCommentEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.SecondHandBookCommentVO;
import com.entity.view.SecondHandBookCommentView;


/**
 * 二手书籍评论表
 * 
 * @author 
 * @email 
 * @date 2023-02-23 17:53:13
 */
public interface SecondHandBookCommentDao extends BaseMapper<SecondHandBookCommentEntity> {
	
	List<SecondHandBookCommentVO> selectListVO(@Param("ew") Wrapper<SecondHandBookCommentEntity> wrapper);
	
	SecondHandBookCommentVO selectVO(@Param("ew") Wrapper<SecondHandBookCommentEntity> wrapper);
	
	List<SecondHandBookCommentView> selectListView(@Param("ew") Wrapper<SecondHandBookCommentEntity> wrapper);

	List<SecondHandBookCommentView> selectListView(Pagination page,@Param("ew") Wrapper<SecondHandBookCommentEntity> wrapper);
	
	SecondHandBookCommentView selectView(@Param("ew") Wrapper<SecondHandBookCommentEntity> wrapper);
	

}
