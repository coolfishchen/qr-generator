# 终端二维码生成器

一个强大的终端二维码生成工具，支持多种输入方式，可自动将大文本和图片上传到阿里云 OSS。

## 功能特性

- ✅ **多种输入方式**：文本、剪贴板、文件、管道、交互模式
- ✅ **智能处理**：小文本直接生成二维码，大文本自动上传到 OSS
- ✅ **剪贴板支持**：自动识别剪贴板中的文本或图片
- ✅ **文件上传**：支持上传任意类型文件到 OSS
- ✅ **签名 URL**：上传的文件生成带签名的访问 URL（有效期 7 天）
- ✅ **交互模式**：实时输入文本生成二维码

## 安装

### 1. 安装依赖

```bash
pip3 install qrcode[pil] pyperclip oss2
```

### 2. 安装脚本

```bash
# 克隆仓库
git clone https://github.com/coolfishchen/qr-generator.git
cd qr-generator

# 安装到系统
./install.sh

# 添加到 PATH（添加到 ~/.zshrc 或 ~/.bashrc）
export PATH="$HOME/.local/bin:$PATH"
```

### 3. 配置 OSS（可选）

创建配置文件 `~/.qrconfig`：

```ini
[oss]
access_key_id = YOUR_ACCESS_KEY_ID
access_key_secret = YOUR_ACCESS_KEY_SECRET
region = oss-cn-beijing
bucket = YOUR_BUCKET_NAME
```

如果不配置 OSS，大文本和文件上传功能将不可用，但基本二维码生成功能仍可正常使用。

## 使用方法

### 基本用法

```bash
# 为文本生成二维码
qr "https://example.com"

# 从剪贴板读取内容
qr -c
qr --clipboard

# 上传文件并生成二维码
qr -f /path/to/file
qr --file /path/to/file

# 从管道读取内容
echo "文本内容" | qr

# 交互模式（连续输入）
qr
```

### 智能处理规则

- **文本 ≤ 2KB**：直接生成二维码
- **文本 > 2KB**：自动上传到 OSS，生成 URL 的二维码
- **剪贴板图片**：自动上传到 OSS，生成 URL 的二维码
- **剪贴板文本**：根据大小智能处理
- **文件上传**：始终上传到 OSS，生成 URL 的二维码

### 命令选项

```
用法:
  qr <文本>              为指定文本生成二维码
  qr -c, --clipboard     从剪贴板读取内容生成二维码
  qr -f, --file <文件>   上传文件到 OSS 并生成二维码
  echo '文本' | qr       从管道读取内容生成二维码
  qr                     交互模式
```

## 示例

### 1. 生成网站链接二维码

```bash
qr "https://github.com/coolfishchen"
```

### 2. 从剪贴板生成二维码

```bash
# 复制文本后
qr -c

# 截图后（自动识别图片）
qr -c
```

### 3. 上传文件

```bash
# 上传图片
qr -f image.png

# 上传文档
qr -f document.pdf

# 上传任意文件
qr -f data.bin
```

### 4. 交互模式

```bash
qr
# 输入文本，按 Ctrl+C 退出
```

## 配置说明

### OSS 配置

配置文件位置：`~/.qrconfig`

支持的 OSS 参数：
- `access_key_id`：阿里云 AccessKey ID
- `access_key_secret`：阿里云 AccessKey Secret
- `region`：OSS 地域（如 `oss-cn-beijing`）
- `bucket`：OSS Bucket 名称

### 文件存储路径

上传的文件保存在 OSS 的路径结构：
```
qr/YYYYMMDD/UUID.扩展名
```

例如：
- 文本文件：`qr/20260329/a1b2c3d4.txt`
- 图片文件：`qr/20260329/e5f6g7h8.png`
- 其他文件：`qr/20260329/i9j0k1l2.pdf`

## 技术栈

- **Python 3**：核心语言
- **qrcode**：二维码生成库
- **pyperclip**：剪贴板操作库
- **oss2**：阿里云 OSS SDK
- **AppleScript**：macOS 剪贴板图片提取

## 系统要求

- macOS（剪贴板图片功能需要 AppleScript）
- Python 3.6+
- 终端支持 ASCII 字符显示

## 故障排除

### 1. 剪贴板图片无法识别

确保使用 macOS 的截图功能（如 `Cmd+Shift+4`），某些第三方截图工具可能不兼容。

### 2. OSS 上传失败

检查配置文件 `~/.qrconfig` 是否正确，确保 AccessKey 有效且有足够的权限。

### 3. 二维码无法扫描

如果二维码太密集，可能是内容过长。建议使用 OSS 功能上传大文本或文件。

## 许可证

MIT License

## 作者

coolfishchen

## 贡献

欢迎提交 Issue 和 Pull Request！