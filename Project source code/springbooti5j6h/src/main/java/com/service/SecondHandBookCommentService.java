package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.SecondHandBookCommentEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.SecondHandBookCommentVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.SecondHandBookCommentView;


/**
 * 二手书籍评论表
 *
 * @author 
 * @email 
 * @date 2023-02-23 17:53:13
 */
public interface SecondHandBookCommentService extends IService<SecondHandBookCommentEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<SecondHandBookCommentVO> selectListVO(Wrapper<SecondHandBookCommentEntity> wrapper);
   	
   	SecondHandBookCommentVO selectVO(@Param("ew") Wrapper<SecondHandBookCommentEntity> wrapper);
   	
   	List<SecondHandBookCommentView> selectListView(Wrapper<SecondHandBookCommentEntity> wrapper);
   	
   	SecondHandBookCommentView selectView(@Param("ew") Wrapper<SecondHandBookCommentEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<SecondHandBookCommentEntity> wrapper);
   	

}

