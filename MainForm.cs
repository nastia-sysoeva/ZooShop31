using Npgsql;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using ZooShop31.Properties;

namespace ZooShop31
{
    public partial class MainForm : Form
    {

        private string CurRole;
        private string CurSearch = "";
        private string CurSort = "ASC";
        private int CurFilterId = 0;

        public MainForm(string role, string fullName)
        {
            InitializeComponent();

            CurRole = role;

            labelFullName.Text = $"{fullName} ({role})";

            // Разграничение прав
            if (CurRole == "Менеджер")
            {
                panelLists.Visible = true;
                panelView.Visible = true;
            }
            if (CurRole == "Администратор")
            {
                panelLists.Visible = true;
                panelView.Visible = true;
                panelAdd.Visible = true;
            }

            LoadCB();
            LoadProducts();
        }


        // Заполнение комбо-боксов
        private void LoadCB()
        {
            var suppliers = GetReferences("suppliers");
            suppliers.Add(new ModelReference { Id = 0, Name = "Все поставщики" });

            comboBoxFilter.DataSource = suppliers;
            comboBoxFilter.ValueMember = "Id";
            comboBoxFilter.DisplayMember = "Name";

            comboBoxFilter.Text = "Все поставщики";
            comboBoxSort.Text = "По возрастанию";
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


        // Загрузка товаров
        private void LoadProducts()
        {
            try
            {

                flowLayoutPanel1.Visible = true;
                dataGridView1.Visible = false;

                flowLayoutPanel1.Controls.Clear();
                labelTitle.Text = "Список товаров";

                var conn = new NpgsqlConnection(Resources.ConnString);
                conn.Open();

                var filterSql = "";
                if (CurFilterId != 0)
                {
                    filterSql = $" AND supplier_id = {CurFilterId} ";
                }

                var sql = $@" SELECT products.id, products.name, 
unit_id, units.name,
price, 
supplier_id, suppliers.name,
manufacturer_id, manufacturers.name,
category_id, categories.name,
discount, in_stock, description, picture_path
	FROM products
	JOIN suppliers ON supplier_id = suppliers.id
	JOIN manufacturers ON manufacturer_id = manufacturers.id
	JOIN categories ON category_id = categories.id
	JOIN units ON unit_id = units.id
	
	WHERE ( products.name ILIKE @search OR description ILIKE @search OR 
		   suppliers.name ILIKE @search OR manufacturers.name ILIKE @search)
		   
		   {filterSql}
		   
		  ORDER BY in_stock {CurSort} ";

                var cmd = new NpgsqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("search", $"%{CurSearch}%");

                var reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    var item = new ModelProduct
                    {
                        Id = reader.GetInt32(0),
                        Name = reader.GetString(1),
                       
                        UnitId = reader.GetInt32(2),
                        Unit = reader.GetString(3),

                        Price = reader.GetDecimal(4),

                        SupplierId = reader.GetInt32(5),
                        Supplier = reader.GetString(6),

                        ManufacturerId = reader.GetInt32(7),
                        Manufacturer = reader.GetString(8),

                        CategoryId = reader.GetInt32(9),
                        Category = reader.GetString(10),

                        Discount = reader.GetInt32(11),
                        InStock = reader.GetInt32(12),
                        Description = reader.GetString(13),
                        PhotoPath = reader.GetString(14)

                    };


                    var control = new ProductUserControl(CurRole, item);
                    flowLayoutPanel1.Controls.Add(control);

                    if (CurRole == "Администратор")
                    {
                        control.ItemEdited += Control_ItemEdited;
                    }

                }

            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка: " + ex, "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        private void Control_ItemEdited(object sender, EventArgs e)
        {
            LoadProducts();
        }


        // Кнопка назад
        private void buttonBack_Click(object sender, EventArgs e)
        {

            var form = new LoginForm();
            this.Hide();
            form.ShowDialog();
            this.Close();
        }

        private void textBoxSearch_TextChanged(object sender, EventArgs e)
        {
            CurSearch = textBoxSearch.Text;
            LoadProducts();
        }

        private void comboBoxFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            CurFilterId = (int)comboBoxFilter.SelectedValue;
            LoadProducts();
        }

        private void comboBoxSort_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (comboBoxSort.Text == "По возрастанию")
            {
                CurSort = "ASC";
            }
            else
            {
                CurSort = "DESC";
            }
            LoadProducts();
        }

        // Кнопка добавить товар
        private void buttonAddProduct_Click(object sender, EventArgs e)
        {

            var form = new AddEditProductForm();
            form.ShowDialog();
            LoadProducts();
        }

        private void buttonOrder_Click(object sender, EventArgs e)
        {
            LoadOrders();
        }


        // Загрузка заказов
        private void LoadOrders()
        {
            try
            {
                flowLayoutPanel1.Visible = false;
                dataGridView1.Visible = true;

                dataGridView1.Controls.Clear();
                labelTitle.Text = "Список заказов";

                var items = new List<ModelOrder>();

                var conn = new NpgsqlConnection(Resources.ConnString);
                conn.Open();


                var sql = $@" SELECT orders.id, order_date, delivery_date, 
pickup_point_id, pickup_points.name,
user_id, CONCAT(users.surname, ' ', users.name, ' ', users.patronymic),
recieve_code, 
status_id, statuses.name,
(
SELECT string_agg( products.article || ', ' || count, ', ' )
	FROM public.order_items
	JOIN products ON products.id = order_items.product_id
	WHERE order_id = orders.id
)
	FROM public.orders
	JOIN pickup_points ON pickup_point_id = pickup_points.id
	JOIN users ON user_id= users.id
	JOIN statuses ON status_id = statuses.id ";

                var cmd = new NpgsqlCommand(sql, conn);

                var reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    var item = new ModelOrder
                    {
                        Id = reader.GetInt32(0),
                        OrderDate = reader.GetDateTime(1),

                        DeliveryDate = reader.GetDateTime(2),
                        AddressId = reader.GetInt32(3),
                        Address = reader.GetString(4),

                        UserId = reader.GetInt32(5),
                        UserFullName = reader.GetString(6),

                        RecieveCode = reader.GetInt32(7),

                        StatusId = reader.GetInt32(8),
                        Status = reader.GetString(9),

                        Items = reader.GetString(10)

                    };

                    items.Add(item);

                }

                dataGridView1.AutoGenerateColumns = false;
                dataGridView1.DataSource = items;

            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка: " + ex, "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        private void buttonProducts_Click(object sender, EventArgs e)
        {
            LoadProducts();
        }

        // Кнопка добавить заказ
        private void buttonAddOrder_Click(object sender, EventArgs e)
        {
            var form = new AddEdirOrderForm();
            form.ShowDialog();
            LoadOrders();
        }

        private void dataGridView1_CellMouseDoubleClick(object sender, DataGridViewCellMouseEventArgs e)
        {
            if (CurRole == "Администратор")
            {

                var curOrder = (ModelOrder)dataGridView1.Rows[e.RowIndex].DataBoundItem;

                var form = new AddEdirOrderForm(curOrder);
                form.ShowDialog();
                LoadOrders();
            }
        }
    }
}
