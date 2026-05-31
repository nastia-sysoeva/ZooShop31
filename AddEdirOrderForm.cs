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
    public partial class AddEdirOrderForm : Form
    {

        private bool IsAdd;

        private ModelOrder CurItem;


        // Конструктор добавления
        public AddEdirOrderForm()
        {
            InitializeComponent();

            IsAdd = true;
            labelTitle.Text = "Добавление заказа";

            LoadCB();
 
        }



        // Конструктор редактирования
        public AddEdirOrderForm(ModelOrder item)
        {
            InitializeComponent();


            IsAdd = false;
            labelTitle.Text = "Редактирование заказа";

            CurItem = item;

            labelId.Visible = true;
            labelId.Text = $"ID: {CurItem.Id}";
            buttonDelete.Visible = true;

            LoadCB();

            comboBoxAddress.Text = CurItem.Address;
            dateTimePickerOrder.Value = CurItem.OrderDate;
            dateTimePickerDelivery.Value = CurItem.DeliveryDate;
            comboBoxClient.Text = CurItem.UserFullName;
            textBoxCode.Text = $"{CurItem.RecieveCode}";
            comboBoxStatus.Text = CurItem.Status;


            listBox1.Items.Add(CurItem.Items);

            dateTimePickerOrder.Enabled = true;



        }


        // Заполнение комбо-боксов
        private void LoadCB()
        {
            var articles = GetArticles();
            comboBoxArticles.DataSource = articles;
            comboBoxArticles.ValueMember = "Id";
            comboBoxArticles.DisplayMember = "Name";

            var pickupPoints = GetReferences("pickup_points");
            comboBoxAddress.DataSource = pickupPoints;
            comboBoxAddress.ValueMember = "Id";
            comboBoxAddress.DisplayMember = "Name";

            var clients = GetClients();
            comboBoxClient.DataSource = clients;
            comboBoxClient.ValueMember = "Id";
            comboBoxClient.DisplayMember = "Name";


            var statuses = GetReferences("statuses");
            comboBoxStatus.DataSource = statuses;
            comboBoxStatus.ValueMember = "Id";
            comboBoxStatus.DisplayMember = "Name";

            textBoxCode.Text = $"{GetCode()}";

            dateTimePickerOrder.Value = DateTime.Now;
            dateTimePickerDelivery.Value = DateTime.Now.AddDays(1);
            comboBoxStatus.Text = "Новый";
        }


        // Получение кода получения
        private int GetCode()
        {
            try
            {

                var conn = new NpgsqlConnection(Resources.ConnString);
                conn.Open();
                var sql = $@" SELECT MAX(recieve_code) FROM orders ";

                var cmd = new NpgsqlCommand(sql, conn);

                var result = (int)cmd.ExecuteScalar() + 1;

                return result;
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка: " + ex, "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
                return 0;
            }
        }


        // Получение клиентов
        private List<ModelReference> GetClients()
        {
            try
            {

                var items = new List<ModelReference>();

                var conn = new NpgsqlConnection(Resources.ConnString);
                conn.Open();
                var sql = $@" SELECT id, CONCAT(users.surname, ' ', users.name, ' ', users.patronymic) FROM users WHERE role_id = 3 ";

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

        // Получение артикулов товаров
        private List<ModelReference> GetArticles()
        {
            try
            {

                var items = new List<ModelReference>();

                var conn = new NpgsqlConnection(Resources.ConnString);
                conn.Open();
                var sql = $@" SELECT id, article FROM products ";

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

        private void buttonAddArticle_Click(object sender, EventArgs e)
        {
            if (numericUpDownCount.Value == 0)
            {
                MessageBox.Show("Введите количество товара.", "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
                return;
            }

            listBox1.Items.Add(comboBoxArticles.Text + " " + numericUpDownCount.Value);
        }

        private void buttonDeleteArticles_Click(object sender, EventArgs e)
        {
            listBox1.Items.Clear();
        }

        private void buttonSave_Click(object sender, EventArgs e)
        {
            if (listBox1.Items.Count == 0)
            {
                MessageBox.Show("Добавьте хотя бы один товар.", "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
                return;
            }

            if (dateTimePickerOrder.Value > dateTimePickerDelivery.Value)
            {
                MessageBox.Show("Дата доставки не может быть раньше даты заказа.", "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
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

                var sql = $@" INSERT INTO public.orders(
	order_date, delivery_date, pickup_point_id, user_id, status_id)
	VALUES (@order_date, @delivery_date, @pickup_point_id, @user_id, @status_id) returning orders.id ";

                var cmd = new NpgsqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("order_date", dateTimePickerOrder.Value);
                cmd.Parameters.AddWithValue("delivery_date", dateTimePickerDelivery.Value);
                cmd.Parameters.AddWithValue("pickup_point_id", (int)comboBoxAddress.SelectedValue);
                cmd.Parameters.AddWithValue("user_id", (int)comboBoxClient.SelectedValue);
                cmd.Parameters.AddWithValue("status_id", (int)comboBoxStatus.SelectedValue);

                var resultId = (int)cmd.ExecuteScalar();

                var sql2 = $@" INSERT INTO public.order_items(
	order_id, product_id, count)
	VALUES (@order_id, (SELECT products.id FROM products WHERE products.article = @article), @count); ";

                foreach (var item in listBox1.Items)
                {
                    var cmd2 = new NpgsqlCommand(sql2, conn);
                    cmd2.Parameters.AddWithValue("order_id", resultId);
                    cmd2.Parameters.AddWithValue("article", item.ToString().Split(' ')[0] );
                    cmd2.Parameters.AddWithValue("count", Convert.ToInt32(item.ToString().Split(' ')[1]));

                    cmd2.ExecuteNonQuery();
                }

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

                var sql = $@" UPDATE public.orders
	SET order_date=@order_date, delivery_date=@delivery_date, pickup_point_id=@pickup_point_id, 
	user_id=@user_id, status_id=@status_id
	WHERE id=@id ";

                var cmd = new NpgsqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("order_date", dateTimePickerOrder.Value);
                cmd.Parameters.AddWithValue("delivery_date", dateTimePickerDelivery.Value);
                cmd.Parameters.AddWithValue("pickup_point_id", (int)comboBoxAddress.SelectedValue);
                cmd.Parameters.AddWithValue("user_id", (int)comboBoxClient.SelectedValue);
                cmd.Parameters.AddWithValue("status_id", (int)comboBoxStatus.SelectedValue);
                cmd.Parameters.AddWithValue("id", CurItem.Id);

                cmd.ExecuteNonQuery();

                MessageBox.Show("Успешное редактирование.", "Успех", MessageBoxButtons.OK, MessageBoxIcon.Information);
                this.Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка: " + ex, "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        // Удаление
        private void buttonDelete_Click(object sender, EventArgs e)
        {
            try
            {

                var conn = new NpgsqlConnection(Resources.ConnString);
                conn.Open();

                DialogResult desicion = MessageBox.Show("Вы точно хотите произвести удаление?", "Подтверждение", MessageBoxButtons.YesNo, MessageBoxIcon.Question);

                if (desicion == DialogResult.Yes)
                {

                    var sql = $@" DELETE FROM public.orders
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
    }
}
