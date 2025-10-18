package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.SecondHandBookEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.SecondHandBookVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.SecondHandBookView;


/**
 * 二手书籍
 *
 * @author 
 * @email 
 * @date 2023-02-23 17:53:12
 */
public interface SecondHandBookService extends IService<SecondHandBookEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<SecondHandBookVO> selectListVO(Wrapper<SecondHandBookEntity> wrapper);
   	
   	SecondHandBookVO selectVO(@Param("ew") Wrapper<SecondHandBookEntity> wrapper);
   	
   	List<SecondHandBookView> selectListView(Wrapper<SecondHandBookEntity> wrapper);
   	
   	SecondHandBookView selectView(@Param("ew") Wrapper<SecondHandBookEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<SecondHandBookEntity> wrapper);
   	

}

