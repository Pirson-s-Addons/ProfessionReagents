local _, addon = ...
addon = addon or ProfessionReagents -- clientes < 3.0 no pasan argumentos

-- ==========================================
-- TIẾNG VIỆT (viVN)
-- ==========================================
local locale = GetLocale()
if locale ~= "viVN" then return end
local L = addon.L

L["OPTIONS_TITLE"] = "Tùy chọn Profession Reagents"
L["GENERAL"] = "Chung"
L["TOOLTIP_HEADER"] = "Chú giải vật phẩm"
L["TOOLTIP_TITLE"] = "Nghề nghiệp"
L["ENABLE"] = "Hiện nghề trong chú giải nguyên liệu"
L["TT_ENABLE"] = "Thêm vào chú giải của mỗi nguyên liệu nghề các nghề sử dụng nó."
L["SHOW_RANGE"] = "Hiện khoảng cấp độ"
L["TT_SHOW_RANGE"] = "Bên cạnh mỗi nghề là các cấp kỹ năng mà công thức của nghề đó dùng nguyên liệu: từ công thức đầu tiên bạn có thể học đến công thức cuối cùng vẫn còn cho điểm."
L["DEFAULTS"] = "Giá trị mặc định"
L["TT_DEFAULTS"] = "Đặt lại mọi thiết lập về giá trị mặc định."
L["VERSION"] = "Phiên bản:"
L["AUTHOR"] = "Tác giả:"
L["LINKS"] = "Liên kết"
L["COMMANDS"] = "Lệnh"
L["SELECT"] = "Chọn"
L["TT_SELECT"] = "Chọn toàn bộ liên kết để bạn có thể sao chép bằng Ctrl+C. WoW không cho phép addon ghi vào bộ nhớ tạm, nên bước cuối là của bạn."
L["ABOUT_DESC"] = "Hiện trong chú giải của mỗi nguyên liệu nghề những nghề nào dùng nó và ở cấp nào. Thiết lập nằm trong Chung."
L["CMD_OPEN"] = "Mở cài đặt."

-- Desencantar y recoleccion (Core/Extras.lua)
L["EXTRAS_HEADER"] = "Phân giải và thu thập"
L["DE_ENABLE"] = "Hiện kết quả phân giải"
L["DE_ALWAYS"] = "Kể cả khi không phải thợ phù phép"
L["DE_PRICE"] = "Hiện giá trị trung bình (Auctionator)"
L["DE_SOURCES"] = "Hiện nguồn nguyên liệu phù phép"
L["GATHER_ENABLE"] = "Hiện đồ rơi từ mạch khoáng và thảo dược"
L["DE_TITLE"] = "Phân giải"
L["DE_VALUE"] = "Giá trị trung bình"
L["DE_FROM"] = "Phân giải từ"
L["GATHER_TITLE"] = "Có thể cho"
L["PROSPECT_TITLE"] = "Thăm dò cho"
L["MILL_TITLE"] = "Nghiền cho"
L["ILVL"] = "cấp"
L["QUALITY_2"] = "Uncommon"
L["QUALITY_3"] = "Rare"
L["QUALITY_4"] = "Epic"
L["ARMOR"] = "giáp"
L["WEAPONS"] = "vũ khí"
L["TT_DE_ENABLE"] = "Trên vũ khí và giáp xanh lá, xanh dương và tím: nguyên liệu nhận được khi phân giải, kèm tỉ lệ và số lượng."
L["TT_DE_ALWAYS"] = "Mặc định kết quả chỉ hiện trên nhân vật biết Enchanting."
L["TT_DE_PRICE"] = "Khi có Auctionator: giá trị đấu giá trung bình của thứ nhận được khi phân giải."
L["TT_DE_SOURCES"] = "Trên bụi, tinh chất và mảnh vỡ: phẩm chất và cấp vật phẩm cho ra chúng khi phân giải."
L["TT_GATHER_ENABLE"] = "Khi rê chuột lên mạch quặng hoặc thảo dược: những gì có thể nhận và tỉ lệ của từng vật phẩm. Có GatherRadar thì chạy mọi ngôn ngữ; không có thì chỉ tiếng Anh."

-- Barra de lanzamiento (Core/CastBar.lua)
L["CASTBAR_HEADER"] = "Thanh thi triển"
L["CAST_TIME"] = "Hiện thời gian chế tạo trên thanh thi triển"
L["TT_CAST_TIME"] = "Khi chế tạo: phía trên thanh thi triển là thời gian còn lại của vật phẩm hiện tại và thời gian chế tạo, và với Create All là tổng thời gian còn lại."
L["CAST_TOTAL"] = "Tổng: %s (còn %d)"
L["SECONDS"] = "%s giây"
