# 编译目标
TARGET = hello
# 源文件
SRC = hello.c
# 编译器
CC = gcc
# 编译选项
CFLAGS = -Wall -g

# 默认目标
all: $(TARGET)

# 编译规则
$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC)

# 清理目标
clean:
	rm -f $(TARGET)

# 重新编译
rebuild: clean all

# 显示帮助信息
help:
	@echo "可用目标:"
	@echo "  all     - 编译程序 (默认)"
	@echo "  clean   - 清理编译产物"
	@echo "  rebuild - 重新编译"
	@echo "  help    - 显示此帮助信息"

.PHONY: all clean rebuild help