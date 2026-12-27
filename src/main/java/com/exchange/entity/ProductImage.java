package com.exchange.entity;

public class ProductImage {
    private Long imageId;
    private Long productId;
    private String url;
    private Integer sort;

    public Long getImageId() { return imageId; }
    public void setImageId(Long imageId) { this.imageId = imageId; }
    public Long getProductId() { return productId; }
    public void setProductId(Long productId) { this.productId = productId; }
    public String getUrl() { return url; }
    public void setUrl(String url) { this.url = url; }
    public Integer getSort() { return sort; }
    public void setSort(Integer sort) { this.sort = sort; }
}