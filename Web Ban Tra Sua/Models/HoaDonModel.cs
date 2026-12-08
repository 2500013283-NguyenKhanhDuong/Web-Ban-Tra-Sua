using System;
using System.Collections.Generic;

namespace WebBanTraSua.Models
{
    public class HoaDonModel
    {
        public string MaHoaDon { get; set; }
        public string HoTen { get; set; }
        public string SoDienThoai { get; set; }
        public string DiaChi { get; set; }
        public DateTime NgayDat { get; set; }
        public decimal TongTien { get; set; }
        public List<CartItem> ChiTiet { get; set; }
    }
}