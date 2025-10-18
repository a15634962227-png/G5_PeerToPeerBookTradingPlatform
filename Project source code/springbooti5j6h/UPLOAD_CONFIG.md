# 文件上传配置说明

## 配置文件位置
`src/main/resources/application.yml`

## 上传路径配置

### 开发环境
```yaml
file:
  upload:
    path: ${user.dir}/src/main/resources/static/upload/
    url-prefix: /upload/
```

### 生产环境配置示例

#### Windows 服务器
```yaml
file:
  upload:
    path: D:/deploy/upload/
    url-prefix: /upload/
```

#### Linux 服务器
```yaml
file:
  upload:
    path: /opt/application/upload/
    url-prefix: /upload/
```

#### Docker 容器
```yaml
file:
  upload:
    path: /app/upload/
    url-prefix: /upload/
```

## 部署注意事项

1. **权限设置**: 确保应用程序有读写权限访问上传目录
2. **路径存在**: 确保配置的路径目录存在，如果不存在程序会自动创建
3. **磁盘空间**: 确保上传目录所在磁盘有足够空间
4. **备份策略**: 建议对上传文件进行定期备份
5. **静态资源访问**: 确保Spring Boot配置的静态资源路径包含上传目录

## 配置变更方法

### 方法1: 修改application.yml
直接修改配置文件中的 `file.upload.path` 值

### 方法2: 环境变量
设置环境变量 `FILE_UPLOAD_PATH`：
```bash
export FILE_UPLOAD_PATH=/your/upload/path/
```

### 方法3: 启动参数
```bash
java -jar app.jar --file.upload.path=/your/upload/path/
```

## 前端配置说明

### 前端Base URL配置
前端基础URL配置位置：`vue/admin/src/utils/base.js`

```javascript
const base = {
    get() {
        return {
            url : "http://localhost:8080/springbooti5j6h/",
            name: "springbooti5j6h",
            indexUrl: 'http://localhost:8080/springbooti5j6h/front/dist/index.html'
        };
    }
}
```

### 生产环境前端配置
部署到生产环境时，需要修改前端的base URL：

```javascript
// 生产环境示例
url : "http://your-domain.com/springbooti5j6h/",
indexUrl: 'http://your-domain.com/springbooti5j6h/front/dist/index.html'
```

## 图片访问流程

1. **上传成功**: 返回 `{"code":0,"file":"filename.png"}`
2. **前端构建URL**: `base.url + "upload/" + filename`
3. **最终访问URL**: `http://your-domain:port/springbooti5j6h/upload/filename.png`
4. **后端静态资源映射**: Spring Boot将 `/upload/**` 请求映射到配置的实际文件路径

## 重要改进说明

### ✅ 解决IDEA开发环境问题
- **原问题**: IDEA运行时，文件上传到源码目录，但访问时读取编译目录
- **解决方案**: 添加专门的 `/upload/**` 路径映射，直接访问配置的上传路径

### ✅ 全环境兼容
```java
// InterceptorConfig.java 中的配置
registry.addResourceHandler("/upload/**")
    .addResourceLocations("file:" + uploadPath);
```

这个配置在所有环境下都有效：
- **开发环境**: 直接访问源码目录的上传文件
- **JAR部署**: 访问服务器指定的上传目录
- **Docker部署**: 访问容器内的上传目录

## 完整配置检查清单

### 后端配置
- ✅ `application.yml` 中的 `file.upload.path`
- ✅ `InterceptorConfig.java` 中的静态资源映射
- ✅ `FileController.java` 使用配置化路径

### 前端配置
- ✅ `vue/admin/src/utils/base.js` 中的base URL
- ✅ `vue/front/src/utils/base.js` 中的base URL (如果存在)

## 图片访问URL格式
上传成功后，图片访问URL格式为：
```
http://your-domain:port/springbooti5j6h/upload/filename.ext
```

例如：
```
http://localhost:8080/springbooti5j6h/upload/1672531200000.jpg
```