using System.Collections.Generic;
using System.Linq;
using System.Web.Mvc;
using Web_Ban_Tra_Sua.Models;

namespace WebBanTraSua.Controllers
{
    public class TraSuaController : Controller
    {
        public static List<TraSua> GetDanhSachTraSua()
        {
            using (var db = new Entities1())
            {
                return db.TraSuas.ToList();
            }
        }

        public ActionResult Index()
        {
            return View(GetDanhSachTraSua());
        }

        public ActionResult ChiTiet(int? id)
        {
            if (id == null)
            {
                return RedirectToAction("Index");
            }

            using (var db = new Entities1())
            {
                var sanPham = db.TraSuas.FirstOrDefault(x => x.Id == id);
                if (sanPham == null)
                {
                    return RedirectToAction("Index");
                }
                return View(sanPham);
            }
        }
    }
}