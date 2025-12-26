-- archive-title.lua
-- 自动检测并显示压缩包（ZIP/RAR等）文件的容器名称，当在 mpv 中浏览压缩包内的图片/视频时，只会在首次进入该压缩包时显示一次容器名。
local mp = require 'mp'
local utils = require 'mp.utils'

-- 记录上次设置的容器路径，用于检测自我触发
local processed_archives = {}

-- 注册文件加载事件的处理函数
mp.register_event("file-loaded", function()
    -- 获取当前播放文件的路径
    local path = mp.get_property("path", "")
    
    -- 检查是否为压缩文件（跟文件后缀无关，跟是不是zip二进制文件有关）
    if path:find("^archive://") then

        local raw_path = mp.get_property("stream-open-filename", "")
        
        if raw_path ~= "" then
            -- 从原始路径中提取容器路径，截取头部"^archive://" 和尾部|/的部分
            local container_path = raw_path:sub(11):match("^([^|]+)")
            
            if container_path then
                
                -- 如果该归档文件尚未被处理过
                if not processed_archives[container_path] then
                    -- 标记该归档文件为已处理
                    processed_archives[container_path] = true
                    -- 分割路径获取目录和文件名
                    local dir, container_name = utils.split_path(container_path)
                    
                    -- 在屏幕上显示容器名称，持续3秒
                    mp.osd_message(container_name, 3)
                    
                end
            end
        end
    end
end)
