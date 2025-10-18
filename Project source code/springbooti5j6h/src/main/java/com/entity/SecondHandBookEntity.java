package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.beanutils.BeanUtils;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 二手书籍
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2023-02-23 17:53:12
 */
@TableName("second_hand_book")
public class SecondHandBookEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public SecondHandBookEntity() {
		
	}
	
	public SecondHandBookEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	/**
	 * 主键id
	 */
	@TableId
	private Long id;
	/**
	 * 书籍编号
	 */
					
	private String bookNumber;
	
	/**
	 * 书籍名称
	 */
					
	private String bookTitle;
	
	/**
	 * 书籍封面
	 */
					
	private String bookCover;
	
	/**
	 * 书籍作者
	 */
					
	private String bookAuthor;
	
	/**
	 * 书籍分类
	 */
					
	private String bookCategory;
	
	/**
	 * 书籍简介
	 */
					
	private String bookIntroduction;
	
	/**
	 * 新旧程度
	 */
					
	private String bookCondition;
	
	/**
	 * 出版社
	 */
					
	private String publisher;
	
	/**
	 * 上架日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date listingDate;
	
	/**
	 * 商家账号
	 */
					
	private String merchantAccount;
	
	/**
	 * 商家姓名
	 */
					
	private String merchantName;
	
	/**
	 * 价格
	 */
					
	private Float price;
	
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：书籍编号
	 */
	public void setBookNumber(String bookNumber) {
		this.bookNumber = bookNumber;
	}
	/**
	 * 获取：书籍编号
	 */
	public String getBookNumber() {
		return bookNumber;
	}
	/**
	 * 设置：书籍名称
	 */
	public void setBookTitle(String bookTitle) {
		this.bookTitle = bookTitle;
	}
	/**
	 * 获取：书籍名称
	 */
	public String getBookTitle() {
		return bookTitle;
	}
	/**
	 * 设置：书籍封面
	 */
	public void setBookCover(String bookCover) {
		this.bookCover = bookCover;
	}
	/**
	 * 获取：书籍封面
	 */
	public String getBookCover() {
		return bookCover;
	}
	/**
	 * 设置：书籍作者
	 */
	public void setBookAuthor(String bookAuthor) {
		this.bookAuthor = bookAuthor;
	}
	/**
	 * 获取：书籍作者
	 */
	public String getBookAuthor() {
		return bookAuthor;
	}
	/**
	 * 设置：书籍分类
	 */
	public void setBookCategory(String bookCategory) {
		this.bookCategory = bookCategory;
	}
	/**
	 * 获取：书籍分类
	 */
	public String getBookCategory() {
		return bookCategory;
	}
	/**
	 * 设置：书籍简介
	 */
	public void setBookIntroduction(String bookIntroduction) {
		this.bookIntroduction = bookIntroduction;
	}
	/**
	 * 获取：书籍简介
	 */
	public String getBookIntroduction() {
		return bookIntroduction;
	}
	/**
	 * 设置：新旧程度
	 */
	public void setBookCondition(String bookCondition) {
		this.bookCondition = bookCondition;
	}
	/**
	 * 获取：新旧程度
	 */
	public String getBookCondition() {
		return bookCondition;
	}
	/**
	 * 设置：出版社
	 */
	public void setPublisher(String publisher) {
		this.publisher = publisher;
	}
	/**
	 * 获取：出版社
	 */
	public String getPublisher() {
		return publisher;
	}
	/**
	 * 设置：上架日期
	 */
	public void setListingDate(Date listingDate) {
		this.listingDate = listingDate;
	}
	/**
	 * 获取：上架日期
	 */
	public Date getListingDate() {
		return listingDate;
	}
	/**
	 * 设置：商家账号
	 */
	public void setMerchantAccount(String merchantAccount) {
		this.merchantAccount = merchantAccount;
	}
	/**
	 * 获取：商家账号
	 */
	public String getMerchantAccount() {
		return merchantAccount;
	}
	/**
	 * 设置：商家姓名
	 */
	public void setMerchantName(String merchantName) {
		this.merchantName = merchantName;
	}
	/**
	 * 获取：商家姓名
	 */
	public String getMerchantName() {
		return merchantName;
	}
	/**
	 * 设置：价格
	 */
	public void setPrice(Float price) {
		this.price = price;
	}
	/**
	 * 获取：价格
	 */
	public Float getPrice() {
		return price;
	}

}
