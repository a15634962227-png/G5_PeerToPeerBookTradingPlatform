package com.entity.model;

import com.entity.SecondHandBookEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 二手书籍
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2023-02-23 17:53:12
 */
public class SecondHandBookModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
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
		
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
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
