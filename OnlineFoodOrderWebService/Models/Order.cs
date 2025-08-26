using System.ComponentModel.DataAnnotations;

namespace OnlineFoodOrderCustomerWebServices.Models
{
    public class Order
    {
        public int OrderId { get; set; }
        [Required]
        public int CustomerId { get; set; }
        [Required]
        public string ItemId { get; set; }
        [Required]
        public int Quantity { get; set; }
        [Required]
        public decimal TotalPrice { get; set; }
        [Required]
        public string DeliveryAddress { get; set; }
        [Required]
        public DateTime OrderDate { get; set; }
        public string DeliveryStatus { get; set; }
    }
}
