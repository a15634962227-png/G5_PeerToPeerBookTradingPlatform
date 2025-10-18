package com.dao;

import com.entity.MerchantEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.MerchantVO;
import com.entity.view.MerchantView;


/**
 * 商家
 * 
 * @author 
 * @email 
 * @date 2023-02-23 17:53:12
 */
public interface MerchantDao extends BaseMapper<MerchantEntity> {
	
	List<MerchantVO> selectListVO(@Param("ew") Wrapper<MerchantEntity> wrapper);
	
	MerchantVO selectVO(@Param("ew") Wrapper<MerchantEntity> wrapper);
	
	List<MerchantView> selectListView(@Param("ew") Wrapper<MerchantEntity> wrapper);

	List<MerchantView> selectListView(Pagination page,@Param("ew") Wrapper<MerchantEntity> wrapper);
	
	MerchantView selectView(@Param("ew") Wrapper<MerchantEntity> wrapper);
	

}
