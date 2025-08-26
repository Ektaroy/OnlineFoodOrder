using Microsoft.AspNetCore.Mvc;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using OnlineFoodOrderCustomerWebServices.Controllers;
using OnlineFoodOrderDataAccessLayer.Models;
using OnlineFoodOrderDataAccessLayer.Repository;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.Json.Nodes;
using System.Threading.Tasks;

namespace OnlineFoodOrderCustomerWebServices.Controllers.Tests
{
    [TestClass()]
    public class CustomerControllerTests
    {
        static OnlineFoodOrderDBContext _dbContext = new OnlineFoodOrderDBContext();
        static CustomerRepository repository = new CustomerRepository(_dbContext);
        static CustomerController controller = new CustomerController(repository);

        // Test for GetAllItem method

        [TestMethod()]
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
            var price = repository.GetItemPrice("WER");
            Assert.AreEqual(price, 0);
        }


        // Test for PlaceOrder method

        [TestMethod()]
        public void PlaceOrderTestOne()
        {
            OnlineFoodOrderServices.Models.Order order = new OnlineFoodOrderServices.Models.Order()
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
            OnlineFoodOrderServices.Models.Order order = new OnlineFoodOrderServices.Models.Order()
            {
                CustomerId = 2345,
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
            OnlineFoodOrderServices.Models.Customer customer = new OnlineFoodOrderServices.Models.Customer()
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
            OnlineFoodOrderServices.Models.Customer customer = new OnlineFoodOrderServices.Models.Customer()
            {
                CustomerId = 1023,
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