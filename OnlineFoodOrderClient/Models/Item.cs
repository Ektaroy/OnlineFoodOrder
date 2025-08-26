
using System.ComponentModel.DataAnnotations;

namespace OnlineFoodOrderClient.Models
{
    public class Item
    {

        public string ItemId { get; set; }
        //ItemName should be between 4 to 50 characters
        [StringLength(50, MinimumLength = 4)]
        public string ItemName { get; set; }
        public int CategoryId { get; set; }
        public decimal Price { get; set; }
    }
}
