using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using Npgsql;
using ZooShop31.Properties;

namespace ZooShop31
{
    public partial class LoginForm : Form
    {
        public LoginForm()
        {
            InitializeComponent();
        }

        private void buttonLogin_Click(object sender, EventArgs e)
        {
            try
            {
                var conn = new NpgsqlConnection(Resources.ConnString);
                conn.Open();
                var sql = $@" SELECT roles.name, surname, users.name, patronymic
	FROM public.users
	JOIN roles ON roles.id = users.role_id
	WHERE login=@login AND password=@password ";

                var cmd = new NpgsqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("login", textBoxLogin.Text);
                cmd.Parameters.AddWithValue("password", textBoxPassword.Text);

                var reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    var role = reader.GetString(0);
                    var fullName = $"{reader.GetString(1)} {reader.GetString(2)} {reader.GetString(3)}";

                    var form = new MainForm(role, fullName);
                    this.Hide();
                    form.ShowDialog();
                    this.Close();
                }
                else
                {
                    MessageBox.Show("Пользователь не найден. Проверьте логин и пароль.", "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
                    return;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка: " + ex, "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
                return;
            }
        }

        private void buttonGuet_Click(object sender, EventArgs e)
        {
            var role = "Гость";
            var fullName = "";

            var form = new MainForm(role, fullName);
            this.Hide();
            form.ShowDialog();
            this.Close();
        }
    }
}
