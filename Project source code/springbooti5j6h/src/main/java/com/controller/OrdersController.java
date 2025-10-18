package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Map;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import com.utils.ValidatorUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;

import com.entity.OrdersEntity;
import com.entity.view.OrdersView;
import com.entity.SecondHandBookEntity;

import com.service.OrdersService;
import com.service.SecondHandBookService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MD5Util;
import com.utils.MPUtil;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 订单
 * 后端接口
 * @author 
 * @email 
 * @date 2023-02-23 17:53:13
 */
@RestController
@RequestMapping("/orders")
public class OrdersController {
    @Autowired
    private OrdersService ordersService;

    @Autowired
    private SecondHandBookService secondHandBookService;

    /**
     * 获取商家的商品ID列表
     */
    private List<Long> getMerchantBookIds(String merchantAccount) {
        EntityWrapper<SecondHandBookEntity> wrapper = new EntityWrapper<SecondHandBookEntity>();
        wrapper.eq("merchant_account", merchantAccount);
        List<SecondHandBookEntity> books = secondHandBookService.selectList(wrapper);
        List<Long> bookIds = new ArrayList<Long>();
        for(SecondHandBookEntity book : books) {
            bookIds.add(book.getId());
        }
        return bookIds;
    }


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,OrdersEntity orders,
		HttpServletRequest request){
    	if(!request.getSession().getAttribute("role").toString().equals("Admin")) {
    		orders.setUserid((Long)request.getSession().getAttribute("userId"));
    	}
        EntityWrapper<OrdersEntity> ew = new EntityWrapper<OrdersEntity>();

		PageUtils page = ordersService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, orders), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,OrdersEntity orders, 
		HttpServletRequest request){
        EntityWrapper<OrdersEntity> ew = new EntityWrapper<OrdersEntity>();

		PageUtils page = ordersService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, orders), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( OrdersEntity orders){
       	EntityWrapper<OrdersEntity> ew = new EntityWrapper<OrdersEntity>();
      	ew.allEq(MPUtil.allEQMapPre( orders, "orders")); 
        return R.ok().put("data", ordersService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(OrdersEntity orders){
        EntityWrapper< OrdersEntity> ew = new EntityWrapper< OrdersEntity>();
 		ew.allEq(MPUtil.allEQMapPre( orders, "orders")); 
		OrdersView ordersView =  ordersService.selectView(ew);
		return R.ok("查询订单成功").put("data", ordersView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        OrdersEntity orders = ordersService.selectById(id);
        return R.ok().put("data", orders);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        OrdersEntity orders = ordersService.selectById(id);
        return R.ok().put("data", orders);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody OrdersEntity orders, HttpServletRequest request){
    	orders.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(orders);
    	orders.setUserid((Long)request.getSession().getAttribute("userId"));
        ordersService.insert(orders);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody OrdersEntity orders, HttpServletRequest request){
    	orders.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(orders);
        ordersService.insert(orders);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody OrdersEntity orders, HttpServletRequest request){
        //ValidatorUtils.validateEntity(orders);
        ordersService.updateById(orders);//全部更新
        return R.ok();
    }


    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        ordersService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
    /**
     * 提醒接口
     */
	@RequestMapping("/remind/{columnName}/{type}")
	public R remindCount(@PathVariable("columnName") String columnName, HttpServletRequest request, 
						 @PathVariable("type") String type,@RequestParam Map<String, Object> map) {
		map.put("column", columnName);
		map.put("type", type);
		
		if(type.equals("2")) {
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
			Calendar c = Calendar.getInstance();
			Date remindStartDate = null;
			Date remindEndDate = null;
			if(map.get("remindstart")!=null) {
				Integer remindStart = Integer.parseInt(map.get("remindstart").toString());
				c.setTime(new Date()); 
				c.add(Calendar.DAY_OF_MONTH,remindStart);
				remindStartDate = c.getTime();
				map.put("remindstart", sdf.format(remindStartDate));
			}
			if(map.get("remindend")!=null) {
				Integer remindEnd = Integer.parseInt(map.get("remindend").toString());
				c.setTime(new Date());
				c.add(Calendar.DAY_OF_MONTH,remindEnd);
				remindEndDate = c.getTime();
				map.put("remindend", sdf.format(remindEndDate));
			}
		}
		
		Wrapper<OrdersEntity> wrapper = new EntityWrapper<OrdersEntity>();
		if(map.get("remindstart")!=null) {
			wrapper.ge(columnName, map.get("remindstart"));
		}
		if(map.get("remindend")!=null) {
			wrapper.le(columnName, map.get("remindend"));
		}
		if(!request.getSession().getAttribute("role").toString().equals("Admin")) {
    		wrapper.eq("userid", (Long)request.getSession().getAttribute("userId"));
    	}


		int count = ordersService.selectCount(wrapper);
		return R.ok().put("count", count);
	}
	






    /**
     * （按值统计）
     */
    @RequestMapping("/value/{xColumnName}/{yColumnName}")
    public R value(@PathVariable("yColumnName") String yColumnName, @PathVariable("xColumnName") String xColumnName,HttpServletRequest request) {
        Map<String, Object> params = new HashMap<String, Object>();
        params.put("xColumn", xColumnName);
        params.put("yColumn", yColumnName);
        EntityWrapper<OrdersEntity> ew = new EntityWrapper<OrdersEntity>();
            ew.in("status", new String[]{"Paid","已发货","已完成"});
        List<Map<String, Object>> result = ordersService.selectValue(params, ew);
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        for(Map<String, Object> m : result) {
            for(String k : m.keySet()) {
                if(m.get(k) instanceof Date) {
                    m.put(k, sdf.format((Date)m.get(k)));
                }
            }
        }
        return R.ok().put("data", result);
    }

    /**
     * （按值统计）时间统计类型
     */
    @RequestMapping("/value/{xColumnName}/{yColumnName}/{timeStatType}")
    public R valueDay(@PathVariable("yColumnName") String yColumnName, @PathVariable("xColumnName") String xColumnName, @PathVariable("timeStatType") String timeStatType,HttpServletRequest request) {
        Map<String, Object> params = new HashMap<String, Object>();
        params.put("xColumn", xColumnName);
        params.put("yColumn", yColumnName);
        params.put("timeStatType", timeStatType);
        EntityWrapper<OrdersEntity> ew = new EntityWrapper<OrdersEntity>();
            ew.in("status", new String[]{"Paid","已发货","已完成"});
        List<Map<String, Object>> result = ordersService.selectTimeStatValue(params, ew);
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        for(Map<String, Object> m : result) {
            for(String k : m.keySet()) {
                if(m.get(k) instanceof Date) {
                    m.put(k, sdf.format((Date)m.get(k)));
                }
            }
        }
        return R.ok().put("data", result);
    }

    /**
     * 分组统计
     */
    @RequestMapping("/group/{columnName}")
    public R group(@PathVariable("columnName") String columnName,HttpServletRequest request) {
        Map<String, Object> params = new HashMap<String, Object>();
        params.put("column", columnName);
        EntityWrapper<OrdersEntity> ew = new EntityWrapper<OrdersEntity>();
            ew.in("status", new String[]{"Paid","已发货","已完成"});
        List<Map<String, Object>> result = ordersService.selectGroup(params, ew);
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        for(Map<String, Object> m : result) {
            for(String k : m.keySet()) {
                if(m.get(k) instanceof Date) {
                    m.put(k, sdf.format((Date)m.get(k)));
                }
            }
        }
        return R.ok().put("data", result);
    }

    /**
     * Dashboard统计接口
     */
    @RequestMapping("/dashboard/statistics")
    public R dashboardStatistics(HttpServletRequest request) {
        Map<String, Object> result = new HashMap<String, Object>();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String today = sdf.format(new Date());

        // 获取商家过滤条件
        String role = request.getSession().getAttribute("role").toString();
        List<Long> merchantBookIds = null;
        if("Merchant".equals(role) || "商家".equals(role)) {
            String merchantAccount = request.getSession().getAttribute("username").toString();
            merchantBookIds = getMerchantBookIds(merchantAccount);
            if(merchantBookIds.isEmpty()) {
                // 商家没有商品，返回空数据
                result.put("todayTotal", 0);
                result.put("todayPending", 0);
                result.put("todayCompleted", 0);
                result.put("todayRevenue", "0.00");
                result.put("monthTotal", 0);
                result.put("monthRevenue", "0.00");
                return R.ok().put("data", result);
            }
        }

        // 今日订单统计
        EntityWrapper<OrdersEntity> todayWrapper = new EntityWrapper<OrdersEntity>();
        todayWrapper.ge("addtime", today + " 00:00:00");
        todayWrapper.le("addtime", today + " 23:59:59");
        if(merchantBookIds != null) {
            todayWrapper.in("goodid", merchantBookIds);
        }
        int todayTotal = ordersService.selectCount(todayWrapper);

        // 今日未完成订单
        EntityWrapper<OrdersEntity> todayPendingWrapper = new EntityWrapper<OrdersEntity>();
        todayPendingWrapper.ge("addtime", today + " 00:00:00");
        todayPendingWrapper.le("addtime", today + " 23:59:59");
        todayPendingWrapper.notIn("status", new String[]{"Completed", "已完成"});
        if(merchantBookIds != null) {
            todayPendingWrapper.in("goodid", merchantBookIds);
        }
        int todayPending = ordersService.selectCount(todayPendingWrapper);

        // 今日已完成订单
        EntityWrapper<OrdersEntity> todayCompletedWrapper = new EntityWrapper<OrdersEntity>();
        todayCompletedWrapper.ge("addtime", today + " 00:00:00");
        todayCompletedWrapper.le("addtime", today + " 23:59:59");
        todayCompletedWrapper.in("status", new String[]{"Completed", "已完成"});
        if(merchantBookIds != null) {
            todayCompletedWrapper.in("goodid", merchantBookIds);
        }
        int todayCompleted = ordersService.selectCount(todayCompletedWrapper);

        // 今日销售额
        EntityWrapper<OrdersEntity> todayRevenueWrapper = new EntityWrapper<OrdersEntity>();
        todayRevenueWrapper.ge("addtime", today + " 00:00:00");
        todayRevenueWrapper.le("addtime", today + " 23:59:59");
        todayRevenueWrapper.in("status", new String[]{"Paid", "Shipped", "Completed", "已发货", "已完成"});
        if(merchantBookIds != null) {
            todayRevenueWrapper.in("goodid", merchantBookIds);
        }
        List<OrdersEntity> todayOrders = ordersService.selectList(todayRevenueWrapper);
        double todayRevenue = 0;
        for(OrdersEntity order : todayOrders) {
            if(order.getTotal() != null) {
                todayRevenue += order.getTotal();
            }
        }

        // 本月订单统计
        Calendar cal = Calendar.getInstance();
        cal.set(Calendar.DAY_OF_MONTH, 1);
        String monthStart = sdf.format(cal.getTime());
        EntityWrapper<OrdersEntity> monthWrapper = new EntityWrapper<OrdersEntity>();
        monthWrapper.ge("addtime", monthStart + " 00:00:00");
        if(merchantBookIds != null) {
            monthWrapper.in("goodid", merchantBookIds);
        }
        int monthTotal = ordersService.selectCount(monthWrapper);

        // 本月销售额
        EntityWrapper<OrdersEntity> monthRevenueWrapper = new EntityWrapper<OrdersEntity>();
        monthRevenueWrapper.ge("addtime", monthStart + " 00:00:00");
        monthRevenueWrapper.in("status", new String[]{"Paid", "Shipped", "Completed", "已发货", "已完成"});
        if(merchantBookIds != null) {
            monthRevenueWrapper.in("goodid", merchantBookIds);
        }
        List<OrdersEntity> monthOrders = ordersService.selectList(monthRevenueWrapper);
        double monthRevenue = 0;
        for(OrdersEntity order : monthOrders) {
            if(order.getTotal() != null) {
                monthRevenue += order.getTotal();
            }
        }

        result.put("todayTotal", todayTotal);
        result.put("todayPending", todayPending);
        result.put("todayCompleted", todayCompleted);
        result.put("todayRevenue", String.format("%.2f", todayRevenue));
        result.put("monthTotal", monthTotal);
        result.put("monthRevenue", String.format("%.2f", monthRevenue));

        return R.ok().put("data", result);
    }

    /**
     * 订单趋势统计（最近N天）
     */
    @RequestMapping("/dashboard/trend")
    public R orderTrend(@RequestParam(required = false, defaultValue = "7") Integer days, HttpServletRequest request) {
        List<Map<String, Object>> result = new ArrayList<Map<String, Object>>();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

        // 获取商家过滤条件
        String role = request.getSession().getAttribute("role").toString();
        List<Long> merchantBookIds = null;
        if("Merchant".equals(role) || "商家".equals(role)) {
            String merchantAccount = request.getSession().getAttribute("username").toString();
            merchantBookIds = getMerchantBookIds(merchantAccount);
        }

        for(int i = days - 1; i >= 0; i--) {
            Calendar cal = Calendar.getInstance();
            cal.add(Calendar.DAY_OF_MONTH, -i);
            String date = sdf.format(cal.getTime());

            EntityWrapper<OrdersEntity> totalWrapper = new EntityWrapper<OrdersEntity>();
            totalWrapper.ge("addtime", date + " 00:00:00");
            totalWrapper.le("addtime", date + " 23:59:59");
            if(merchantBookIds != null && !merchantBookIds.isEmpty()) {
                totalWrapper.in("goodid", merchantBookIds);
            }
            int total = ordersService.selectCount(totalWrapper);

            EntityWrapper<OrdersEntity> completedWrapper = new EntityWrapper<OrdersEntity>();
            completedWrapper.ge("addtime", date + " 00:00:00");
            completedWrapper.le("addtime", date + " 23:59:59");
            completedWrapper.in("status", new String[]{"Completed", "已完成"});
            if(merchantBookIds != null && !merchantBookIds.isEmpty()) {
                completedWrapper.in("goodid", merchantBookIds);
            }
            int completed = ordersService.selectCount(completedWrapper);

            EntityWrapper<OrdersEntity> pendingWrapper = new EntityWrapper<OrdersEntity>();
            pendingWrapper.ge("addtime", date + " 00:00:00");
            pendingWrapper.le("addtime", date + " 23:59:59");
            pendingWrapper.notIn("status", new String[]{"Completed", "已完成"});
            if(merchantBookIds != null && !merchantBookIds.isEmpty()) {
                pendingWrapper.in("goodid", merchantBookIds);
            }
            int pending = ordersService.selectCount(pendingWrapper);

            Map<String, Object> dayData = new HashMap<String, Object>();
            dayData.put("date", date);
            dayData.put("total", total);
            dayData.put("completed", completed);
            dayData.put("pending", pending);
            result.add(dayData);
        }

        return R.ok().put("data", result);
    }

    /**
     * 订单状态分布统计
     */
    @RequestMapping("/dashboard/statusDistribution")
    public R statusDistribution(HttpServletRequest request) {
        List<Map<String, Object>> result = new ArrayList<Map<String, Object>>();

        // 获取商家过滤条件
        String role = request.getSession().getAttribute("role").toString();
        List<Long> merchantBookIds = null;
        if("Merchant".equals(role) || "商家".equals(role)) {
            String merchantAccount = request.getSession().getAttribute("username").toString();
            merchantBookIds = getMerchantBookIds(merchantAccount);
        }

        String[] statuses = {"Unpaid", "Paid", "Shipped", "Completed", "Cancelled", "Refunded"};
        String[] statusesChinese = {"待支付", "已支付", "已发货", "已完成", "已取消", "已退款"};

        for(int i = 0; i < statuses.length; i++) {
            EntityWrapper<OrdersEntity> wrapper = new EntityWrapper<OrdersEntity>();
            wrapper.eq("status", statuses[i]).or().eq("status", statusesChinese[i]);
            if(merchantBookIds != null && !merchantBookIds.isEmpty()) {
                wrapper.in("goodid", merchantBookIds);
            }
            int count = ordersService.selectCount(wrapper);

            Map<String, Object> statusData = new HashMap<String, Object>();
            statusData.put("status", statuses[i]);
            statusData.put("count", count);
            result.add(statusData);
        }

        return R.ok().put("data", result);
    }

    /**
     * 热门商品排行榜
     */
    @RequestMapping("/dashboard/topProducts")
    public R topProducts(@RequestParam(required = false, defaultValue = "10") Integer limit, HttpServletRequest request) {
        // 获取商家过滤条件
        String role = request.getSession().getAttribute("role").toString();
        List<Long> merchantBookIds = null;
        if("Merchant".equals(role) || "商家".equals(role)) {
            String merchantAccount = request.getSession().getAttribute("username").toString();
            merchantBookIds = getMerchantBookIds(merchantAccount);
        }

        EntityWrapper<OrdersEntity> ew = new EntityWrapper<OrdersEntity>();
        ew.in("status", new String[]{"Paid", "Shipped", "Completed", "已支付", "已发货", "已完成"});
        if(merchantBookIds != null && !merchantBookIds.isEmpty()) {
            ew.in("goodid", merchantBookIds);
        }

        List<OrdersEntity> allOrders = ordersService.selectList(ew);
        List<Map<String, Object>> result = new ArrayList<Map<String, Object>>();

        Map<String, Integer> productCount = new HashMap<String, Integer>();
        Map<String, Double> productRevenue = new HashMap<String, Double>();

        for(OrdersEntity order : allOrders) {
            String goodname = order.getGoodname();
            if(goodname != null) {
                productCount.put(goodname, productCount.getOrDefault(goodname, 0) + (order.getBuynumber() != null ? order.getBuynumber() : 0));
                productRevenue.put(goodname, productRevenue.getOrDefault(goodname, 0.0) + (order.getTotal() != null ? order.getTotal() : 0.0));
            }
        }

        productCount.entrySet().stream()
            .sorted(Map.Entry.<String, Integer>comparingByValue().reversed())
            .limit(limit)
            .forEach(entry -> {
                Map<String, Object> item = new HashMap<String, Object>();
                item.put("goodname", entry.getKey());
                item.put("count", entry.getValue());
                item.put("revenue", String.format("%.2f", productRevenue.getOrDefault(entry.getKey(), 0.0)));
                result.add(item);
            });

        return R.ok().put("data", result);
    }

}
