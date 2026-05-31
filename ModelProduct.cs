using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace ZooShop31
{
    public class ModelProduct
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public string PhotoPath { get; set; }
     
        public int CategoryId { get; set; }
        public string Category { get; set; }

        public int ManufacturerId { get; set; }
        public string Manufacturer { get; set; }

        public int SupplierId { get; set; }
        public string Supplier { get; set; }

        public decimal Price { get; set; }

        public int UnitId { get; set; }
        public string Unit { get; set; }

        public int InStock { get; set; }
        public int Discount { get; set; }


        public Image GetImage()
        {
            var photoPath = Path.Combine(Application.StartupPath, PhotoPath);
            var ms = new MemoryStream(File.ReadAllBytes(photoPath));
            var image = Image.FromStream(ms);
            return image;
        }

        public decimal GetNewPrice()
        {
            var newPrice = Math.Round(Price - (Price * Discount / 100), 2);
            return newPrice;
        }

    }
}
