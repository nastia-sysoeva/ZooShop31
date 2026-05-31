using Npgsql;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Reflection.Emit;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using System.Windows.Forms.VisualStyles;
using ZooShop31.Properties;
using static System.Windows.Forms.VisualStyles.VisualStyleElement.Menu;

namespace ZooShop31
{
    public partial class AddEditProductForm : Form
    {

        private bool IsAdd;
        private string CurPicturePath;
        private ModelProduct CurItem;

        // Конструктор добавления
        public AddEditProductForm()
        {
            InitializeComponent();

            IsAdd = true;
            labelTitle.Text = "Добавление товара";

            LoadCB();
            SetDefaultPicture();
        }

        // Конструктор редактирования
        public AddEditProductForm(ModelProduct item)
        {
            InitializeComponent();

            IsAdd = false;
            labelTitle.Text = "Редактирование товара";

            CurItem = item;

            labelId.Visible = true;
            labelId.Text = $"ID: {CurItem.Id}";
            buttonDelete.Visible = true;

            LoadCB();

            pictureBox2.Image = CurItem.GetImage();
            textBoxName.Text = CurItem.Name;
            comboBoxCategory.Text = CurItem.Category;
            textBoxDescription.Text = CurItem.Description;
            comboBoxManufacturer.Text = CurItem.Manufacturer;
            comboBoxSupplier.Text = CurItem.Supplier;
            numericUpDownPrice.Value = CurItem.Price;
            comboBoxUnit.Text = CurItem.Unit;
            numericUpDownInStock.Value = CurItem.InStock;
            numericUpDownDiscount.Value = CurItem.Discount;

        }

        // Дефолтная картинка
        private void SetDefaultPicture()
        {
            var photoPath = Path.Combine(Application.StartupPath, "Pictures/picture.jpg");
            var ms = new MemoryStream(File.ReadAllBytes(photoPath));
            var image = Image.FromStream(ms);
            pictureBox2.Image = image;

            CurPicturePath = "Pictures/picture.jpg";
        }

        // Заполнение комбо-боксов
        private void LoadCB()
        {
            var categories = GetReferences("categories");
            comboBoxCategory.DataSource = categories;
            comboBoxCategory.ValueMember = "Id";
            comboBoxCategory.DisplayMember = "Name";

            var manufacturers = GetReferences("manufacturers");
            comboBoxManufacturer.DataSource = manufacturers;
            comboBoxManufacturer.ValueMember = "Id";
            comboBoxManufacturer.DisplayMember = "Name";

            var suppliers = GetReferences("suppliers");
            comboBoxSupplier.DataSource = suppliers;
            comboBoxSupplier.ValueMember = "Id";
            comboBoxSupplier.DisplayMember = "Name";


            var units = GetReferences("units");
            comboBoxUnit.DataSource = units;
            comboBoxUnit.ValueMember = "Id";
            comboBoxUnit.DisplayMember = "Name";
        }

        // Получение объектов справочных таблиц
        private List<ModelReference> GetReferences(string tableName)
        {
            try
            {

                var items = new List<ModelReference>();

                var conn = new NpgsqlConnection(Resources.ConnString);
                conn.Open();
                var sql = $@" SELECT id, name FROM {tableName} ";

                var cmd = new NpgsqlCommand(sql, conn);

                var reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    var item = new ModelReference
                    {
                        Id = reader.GetInt32(0),
                        Name = reader.GetString(1)
                    };
                    items.Add(item);
                }
                return items;
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка: " + ex, "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
                var items = new List<ModelReference>();
                return items;
            }
        }

        private void buttonSave_Click(object sender, EventArgs e)
        {
            if ( String.IsNullOrWhiteSpace(textBoxName.Text) || String.IsNullOrWhiteSpace(textBoxDescription.Text))
            {
                MessageBox.Show("Заполните все поля.", "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
                return;
            }

            if (IsAdd)
            {
                SaveNewItem();
            }
            else
            {
                EditItem();
            }
        }

        // Добавление
        private void SaveNewItem()
        {
            try
            {

                var conn = new NpgsqlConnection(Resources.ConnString);
                conn.Open();

                var sql = $@" INSERT INTO public.products(
	name, unit_id, price, supplier_id, manufacturer_id, 
	category_id, discount, in_stock, description, picture_path)
	VALUES (@name, @unit_id, @price, @supplier_id, @manufacturer_id, 
	@category_id, @discount, @in_stock, @description, @picture_path); ";

                var cmd = new NpgsqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("name", textBoxName.Text);
                cmd.Parameters.AddWithValue("unit_id", comboBoxUnit.SelectedValue);
                cmd.Parameters.AddWithValue("price", numericUpDownPrice.Value);
                cmd.Parameters.AddWithValue("supplier_id", comboBoxSupplier.SelectedValue);
                cmd.Parameters.AddWithValue("manufacturer_id", comboBoxManufacturer.SelectedValue);
                cmd.Parameters.AddWithValue("category_id", comboBoxCategory.SelectedValue);
                cmd.Parameters.AddWithValue("discount", numericUpDownDiscount.Value);
                cmd.Parameters.AddWithValue("in_stock", numericUpDownInStock.Value);
                cmd.Parameters.AddWithValue("description", textBoxDescription.Text);
                cmd.Parameters.AddWithValue("picture_path", CurPicturePath);


                var reader = cmd.ExecuteNonQuery();
                MessageBox.Show("Успешное добавление.", "Успех", MessageBoxButtons.OK, MessageBoxIcon.Information);
                this.Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка: " + ex, "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }


        // Редактирование
        private void EditItem()
        {
            try
            {

                var conn = new NpgsqlConnection(Resources.ConnString);
                conn.Open();

                var sql = $@" UPDATE public.products
	SET name=@name, unit_id=@unit_id, price=@price, supplier_id=@supplier_id, manufacturer_id=@manufacturer_id, 
	category_id=@category_id, 
	discount=@discount, in_stock=@in_stock, description=@description, picture_path=@picture_path
	WHERE id = @id ";

                var cmd = new NpgsqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("name", textBoxName.Text);
                cmd.Parameters.AddWithValue("unit_id", comboBoxUnit.SelectedValue);
                cmd.Parameters.AddWithValue("price", numericUpDownPrice.Value);
                cmd.Parameters.AddWithValue("supplier_id", comboBoxSupplier.SelectedValue);
                cmd.Parameters.AddWithValue("manufacturer_id", comboBoxManufacturer.SelectedValue);
                cmd.Parameters.AddWithValue("category_id", comboBoxCategory.SelectedValue);
                cmd.Parameters.AddWithValue("discount", numericUpDownDiscount.Value);
                cmd.Parameters.AddWithValue("in_stock", numericUpDownInStock.Value);
                cmd.Parameters.AddWithValue("description", textBoxDescription.Text);
                cmd.Parameters.AddWithValue("picture_path", CurPicturePath);
                cmd.Parameters.AddWithValue("id", CurItem.Id);


                var reader = cmd.ExecuteNonQuery();
                MessageBox.Show("Успешное редактирование.", "Успех", MessageBoxButtons.OK, MessageBoxIcon.Information);
                this.Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка: " + ex, "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        private void buttonDelete_Click(object sender, EventArgs e)
        {
            try
            {

                var conn = new NpgsqlConnection(Resources.ConnString);
                conn.Open();

               var sqlCheck = $@" SELECT COUNT(*)
	FROM public.order_items
	WHERE product_id = @id ";

                var cmdCheck = new NpgsqlCommand(sqlCheck, conn);
                cmdCheck.Parameters.AddWithValue("id", CurItem.Id);

                var result = cmdCheck.ExecuteNonQuery();

                if (result > 0 )
                {
                    MessageBox.Show("Нельзя удалить товар, который есть в заказе.", "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
                    return;
                }

                DialogResult desicion = MessageBox.Show("Вы точно хотите произвести удаление?", "Подтверждение", MessageBoxButtons.YesNo, MessageBoxIcon.Question);

                if (desicion == DialogResult.Yes)
                {

                    var sql = $@" DELETE FROM public.products
	WHERE id = @id ";

                    var cmd = new NpgsqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("id", CurItem.Id);


                    var reader = cmd.ExecuteNonQuery();
                    MessageBox.Show("Успешное удаление.", "Успех", MessageBoxButtons.OK, MessageBoxIcon.Information);
                    this.Close();
                }

            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка: " + ex, "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        private void buttonAddPicture_Click(object sender, EventArgs e)
        {
            var fileDialog = new OpenFileDialog();
            fileDialog.Multiselect = false;
            fileDialog.Filter = "Изображения | *.jpg; *.jpeg; *.png";
            if (fileDialog.ShowDialog() == DialogResult.OK)
            {
                var fileName = Path.GetFileName(fileDialog.FileName);
                var destPath = Path.Combine(Application.StartupPath, "Pictures", fileName);
                File.Copy(fileDialog.FileName, destPath, true);

                var ms = new MemoryStream(File.ReadAllBytes(destPath));
                var image = Image.FromStream(ms);
                pictureBox2.Image = image;

                CurPicturePath = destPath;
            }
        }

        private void buttonDeletePicture_Click(object sender, EventArgs e)
        {
            SetDefaultPicture();
        }
    }
}
