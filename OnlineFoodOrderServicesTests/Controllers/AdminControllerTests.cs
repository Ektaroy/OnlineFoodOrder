using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using Moq;
using OnlineFoodOrderDataAccessLayer.Models;
using OnlineFoodOrderDataAccessLayer.Repository;
using OnlineFoodOrderWebService.Controllers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace OnlineFoodOrderWebService.Controllers.Tests
{
    [TestClass()]
    public class AdminControllerTests
    {
        static OnlineFoodOrderDBContext dBContext = new OnlineFoodOrderDBContext();
        static AdminRepository repository = new AdminRepository(dBContext);
        static AdminController controller = new AdminController(repository);

        // Test for AddItem method using Moq

       // [TestMethod()]
        public void AddItem_WhenSaveSucceeds_ReturnsFalse()
        {
            // Arrange
            var mockSet = new Mock<DbSet<Item>>();
            var mockContext = new Mock<OnlineFoodOrderDBContext>();

            mockContext.Setup(c => c.Items).Returns(mockSet.Object);
            mockContext.Setup(c => c.SaveChanges()).Returns(1);

            var repo = new AdminRepository(mockContext.Object);
            var controller = new AdminController(repo);

            var item = new OnlineFoodOrderServices.Models.Item
            {
                ItemId = "PRR",
                ItemName = "Plain Burger",
                Price = 25,
                CategoryId = 2
            };

           // Act
           var result = controller.addItem(item);

            // Assert
            Assert.IsTrue((bool)result.Value);
            mockSet.Verify(s => s.Add(It.Is<Item>(i => i.ItemId == "PBR")), Times.Once);
            mockContext.Verify(c => c.SaveChanges(), Times.Once);
        }

        // Test for addItem method

        [TestMethod()]
        public void addItemTestOne()
        {
            OnlineFoodOrderServices.Models.Item item = new OnlineFoodOrderServices.Models.Item()
            {
                ItemId = "CHI",
                ItemName = "Chicken ",
                CategoryId = 2,
                Price = 120
            };
            JsonResult result = controller.addItem(item);
            string expected = "Item Added Successfully";
            Assert.AreEqual(expected, result.Value);
        }
        [TestMethod()]
        public void addItemTestTwo()
        {
            OnlineFoodOrderServices.Models.Item item = new OnlineFoodOrderServices.Models.Item()
            {
                ItemId = "CKB",
                ItemName = "Chicken Burger",
                CategoryId = 2,
                Price = 120
            };
            JsonResult result = controller.addItem(item);
            string expected = "Item Added Successfully";
            Assert.AreNotEqual(expected, result.Value);
        }

        // Test for updateItem method

        [TestMethod()]
        public void updateItemTestOne()
        {
            string itemId = "CBR";
            decimal newPrice = 150;
            JsonResult result = controller.updateItem(itemId, newPrice);
            string expected = "Item Updated Successfully";
            Assert.AreEqual(expected, result.Value);
        }
        [TestMethod()]
        public void updateItemTestTwo()
        {
            string itemId = "CCC";
            decimal newPrice = 150;
            JsonResult result = controller.updateItem(itemId, newPrice);
            string expected = "Item Updated Successfully";
            Assert.AreNotEqual(expected, result.Value);
        }

        // Test for deleteOrder method

        [TestMethod()]
        public void deleteItemTestOne()
        {
            int orderId = 9;
            JsonResult result = controller.deleteOrder(orderId);
            string expected = "Order Deleted Successfully";
            Assert.AreNotEqual(expected, result.Value);
        }
        [TestMethod()]
        public void deleteItemTestTwo()
        {
            int orderId = 9;
            JsonResult result = controller.deleteOrder(orderId);
            string expected = "Order Deleted Successfully";
            Assert.AreNotEqual(expected, result.Value);
        }
    }
}