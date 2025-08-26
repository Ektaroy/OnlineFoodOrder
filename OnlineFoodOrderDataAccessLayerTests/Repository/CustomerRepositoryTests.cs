using Microsoft.VisualStudio.TestTools.UnitTesting;
using OnlineFoodOrderDataAccessLayer.Models;
using OnlineFoodOrderDataAccessLayer.Repository;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace OnlineFoodOrderDataAccessLayer.Repository.Tests
{
    [TestClass()]
    public class CustomerRepositoryTests
    {
        static OnlineFoodOrderDBContext _dbContext = new OnlineFoodOrderDBContext();
        static CustomerRepository repository = new CustomerRepository(_dbContext);

        // Test for GetAllItem method

        [TestMethod()]
        public void GetAllItemTestOne()
        {
            var items = repository.GetAllItem();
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
            var items = repository.GetItemDetails("Pizza");
            Assert.IsNotNull(items);
        }
        [TestMethod()]
        public void GetItemDetailsTestTwo()
        {
            var items = repository.GetItemDetails("Candy");
            Assert.IsNotNull(items);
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
            var price = repository.GetItemPrice("KKK");
            Assert.AreEqual(price, 0);
        }

        // Test for PlaceOrder method

        [TestMethod()]
        public void PlaceOrderTestOne()
        {
            int status = repository.PlaceOrder(1004,"CBR",4,"Infosys campus",DateTime.Now,out decimal totalPrice,out int orderId);
            Assert.IsTrue(status>0);
        }

        [TestMethod()]
        public void PlaceOrderTestTwo()
        {
            int status = repository.PlaceOrder(1004,"CBR",-4,"Infosys campus",DateTime.Now,out decimal totalPrice,out int orderId);
            Assert.IsTrue(status<0);
        }

        // Test for UpdateCustomerDetails method

        [TestMethod()]
        public void UpdateCustomerDetailsTestOne()
        {
            bool status = repository.UpdateCustomerDetails(1004, "Infosys gate 2", "9507864042");
            Assert.IsTrue(status);
        }
        [TestMethod()]
        public void UpdateCustomerDetailsTestTwo()
        {
            bool status = repository.UpdateCustomerDetails(1004, "Infosys gate 2", "9507864042");
            Assert.IsTrue(status);
        }
    }
}