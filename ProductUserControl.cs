using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace ZooShop31
{
    public partial class ProductUserControl : UserControl
    {

        private string CurRole;
        private ModelProduct CurItem;

        public event EventHandler ItemEdited;

        public ProductUserControl(string role, ModelProduct item)
        {
            InitializeComponent();

            CurItem = item;
            CurRole = role;

            pictureBox1.Image = CurItem.GetImage();
            labelName.Text = "Наименование: " + CurItem.Name;
            labelCategory.Text = "Категория: " + CurItem.Category;
            labelDescription.Text = "Описание: " + CurItem.Description;
            labelManufacturer.Text = "Производитель: " + CurItem.Manufacturer;
            labelSupplier.Text = "Поставщик: " + CurItem.Supplier;
            labelOldPrice.Text = $"{CurItem.Price}" + " руб.";
            labelUnit.Text = "Единица измерения: " + CurItem.Unit;
            labelInStock.Text = "Количество на складе: " + CurItem.InStock;
            labelDiscount.Text = "Скидка: " + CurItem.Discount + "%";

            if (CurItem.Discount > 0)
            {
                labelOldPrice.Font = new Font(labelOldPrice.Font, FontStyle.Strikeout);
                labelOldPrice.ForeColor = Color.Red;

                labelNewPrice.Visible = true;
                labelNewPrice.Text = $"{CurItem.GetNewPrice()}" + " руб.";
            }
            if (CurItem.Discount > 15)
            {
                this.BackColor = ColorTranslator.FromHtml("#67D31D");
            }
            if (CurItem.InStock == 0)
            {
                this.BackColor = ColorTranslator.FromHtml("#ADD8E6");
            }

            if (CurRole == "Администратор")
            {
                buttonEdit.Visible = true;
            }
        }

        private void buttonEdit_Click(object sender, EventArgs e)
        {
            var form = new AddEditProductForm(CurItem);
            form.ShowDialog();
            ItemEdited?.Invoke(this, EventArgs.Empty);

        }
    }
}
