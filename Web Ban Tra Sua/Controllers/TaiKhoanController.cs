using System;
using System.Data.Entity;
using System.Linq;
using System.Web.Mvc;
using Web_Ban_Tra_Sua.Models;

namespace WebBanTraSua.Controllers
{
    public class TaiKhoanController : Controller
    {
        private DbContext GetDbContext()
        {
            var dbType = typeof(TaiKhoan).Assembly.GetTypes()
                .FirstOrDefault(t => typeof(DbContext).IsAssignableFrom(t) && !t.IsAbstract);
            return (DbContext)Activator.CreateInstance(dbType);
        }

        [HttpGet]
        public ActionResult DangNhap()
        {
            if (Session["AdminUser"] != null)
            {
                return RedirectToAction("Index", "TraSua");
            }
            return View();
        }

        [HttpPost]
        public ActionResult DangNhap(string tenDangNhap, string matKhau)
        {
            using (var db = GetDbContext())
            {
                var taiKhoan = db.Set<TaiKhoan>()
                    .FirstOrDefault(x => x.TenDangNhap == tenDangNhap && x.MatKhau == matKhau);

                if (taiKhoan != null)
                {
                    Session["AdminUser"] = taiKhoan.TenDangNhap;
                    return RedirectToAction("Index", "TraSua");
                }
            }

            ViewBag.ThongBao = "Tên đăng nhập hoặc mật khẩu không chính xác!";
            return View();
        }

        public ActionResult DangXuat()
        {
            Session.Remove("AdminUser");
            return RedirectToAction("Index", "TraSua");
        }
    }
}