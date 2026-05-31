using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace ZooShop31
{
    public class ModelOrder
    {
        public int Id { get; set; }
        public DateTime OrderDate { get; set; }
        public DateTime DeliveryDate { get; set; }

        public int AddressId { get; set; }
        public string Address { get; set; }

        public int UserId { get; set; }
        public string UserFullName { get; set; }

        public int RecieveCode { get; set; }


        public int StatusId { get; set; }
        public string Status { get; set; }
        public string Items { get; set; }

    }
}
