using System.ComponentModel.DataAnnotations;

namespace OnlineFoodOrderClient.Models
{
    public class Customer
    {
        public int CustomerId { get; set; }
        public string CustomerName { get; set; }
        public string Address { get; set; }
        [EmailAddress]
        public string EmailId { get; set; }
        public string PhoneNumber { get; set; }
    }
}
