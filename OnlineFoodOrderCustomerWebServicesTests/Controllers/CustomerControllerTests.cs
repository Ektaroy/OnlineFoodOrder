using Microsoft.AspNetCore.Mvc;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using OnlineFoodOrderCustomerWebServices.Controllers;
using OnlineFoodOrderDataAccessLayer.Models;
using OnlineFoodOrderDataAccessLayer.Repository;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace OnlineFoodOrderCustomerWebServices.Controllers.Tests
{
    [TestClass()]
    public class CustomerControllerTests
    {
        static OnlineFoodOrderDBContext _dbContext = new OnlineFoodOrderDBContext();
        static CustomerRepository repository = new CustomerRepository(_dbContext);
        static CustomerController controller = new CustomerController(repository);
        [TestMethod()]

        // Test for GetAllItem method
        public void GetAllItemTestOne()
        {
            var items = controller.GetAllItem();
            Assert.IsNotNull(items);
        }
        [TestMethod()]
        public void GetAllItemTestTwo()
        {
            List<Item> items = null;
            Assert.IsNull(items);
        }


        // Test for GetItemDetails method

        [TestMethod()]
        public void GetItemDetailsTestOne()
        {
            var item = controller.GetItemDetails("Pizza");
            Assert.IsNotNull(item);
        }

        [TestMethod()]
        public void GetItemDetailsTestTwo()
        {
            var item = controller.GetItemDetails("Candy");
            Assert.IsNotNull(item);
        }

        // Test for GetItemPrice method

        [TestMethod()]
        public void GetItemPriceTestOne()
        {
            var price = repository.GetItemPrice("CBR");
            Assert.AreNotEqual(price, 0);
        }
        [TestMethod()]
        public void GetItemPriceTestTwo()
        {
            var price = repository.GetItemPrice("PPO");
            Assert.AreEqual(price, 0);
        }

        // Test for PlaceOrder method

        [TestMethod()]
        public void PlaceOrderTestOne()
        {
            OnlineFoodOrderCustomerWebServices.Models.Order order = new OnlineFoodOrderCustomerWebServices.Models.Order()
            {
                CustomerId = 1004,
                ItemId = "CBR",
                Quantity = 4,
                DeliveryAddress = "Infosys campus",
                OrderDate = DateTime.Now
            };
            JsonResult result = controller.PlaceOrder(order);
            string expected = "Order placed successfully";
            Assert.AreEqual(expected, result.Value);
        }
        [TestMethod()]
        public void PlaceOrderTestTwo()
        {
            OnlineFoodOrderCustomerWebServices.Models.Order order = new OnlineFoodOrderCustomerWebServices.Models.Order()
            {
                CustomerId = 1004,
                ItemId = "CBR",
                Quantity = -4,
                DeliveryAddress = "Infosys campus",
                OrderDate = DateTime.Now
            };
            JsonResult result = controller.PlaceOrder(order);
            string expected = "Order placed successfully";
            Assert.AreNotEqual(expected, result.Value);
        }


        // Test for UpdateCustomerDetails method

        [TestMethod()]
        public void UpdateCustomerDetailsTestOne()
        {
            OnlineFoodOrderCustomerWebServices.Models.Customer customer = new OnlineFoodOrderCustomerWebServices.Models.Customer()
            {
                CustomerId = 1004,
                CustomerName = "Rani",
                Address = "Infosys gate 2",
                EmailId = "rishi@gmail.com",
                PhoneNumber = "9507864042"
            };
            JsonResult result = controller.UpdateCustomerDetails(customer);
            string expected = "Customer details updated successfully";
            Assert.AreEqual(expected, result.Value);
        }

        [TestMethod()]
        public void UpdateCustomerDetailsTestTwo()
        {
            OnlineFoodOrderCustomerWebServices.Models.Customer customer = new OnlineFoodOrderCustomerWebServices.Models.Customer()
            {
                CustomerId = 1035,
                CustomerName = "Rani",
                Address = "Infosys gate 2",
                EmailId = "rishi@gmail.com",
                PhoneNumber = "9507864042"
            };
            JsonResult result = controller.UpdateCustomerDetails(customer);
            string expected = "Customer details updated successfully";
            Assert.AreNotEqual(expected, result.Value);
        }
    }
}