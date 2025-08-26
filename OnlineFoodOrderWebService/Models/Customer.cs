using OnlineFoodOrderDataAccessLayer.Models;
using System.ComponentModel.DataAnnotations;

namespace OnlineFoodOrderCustomerWebServices.Models
{
    public class Customer
    {
        public int CustomerId { get; set; }
        public string CustomerName { get; set; }
        public string Address { get; set; }
        //EmailId should be of valid format
        [EmailAddress]
        public string EmailId { get; set; }
        public string PhoneNumber { get; set; }
    }
}
