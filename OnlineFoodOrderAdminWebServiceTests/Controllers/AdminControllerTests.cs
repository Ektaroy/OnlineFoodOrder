using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Moq;
using OnlineFoodOrderDataAccessLayer.Models;
using OnlineFoodOrderDataAccessLayer.Repository;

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
        public void AddItem_WhenSaveSucceeds_ReturnsTrue()
        {
            // Arrange
            var mockSet = new Mock<DbSet<Item>>();
            var mockContext = new Mock<OnlineFoodOrderDBContext>();

            mockContext.Setup(c => c.Items).Returns(mockSet.Object);
            mockContext.Setup(c => c.SaveChanges()).Returns(1);

            var repo = new AdminRepository(mockContext.Object);
            var controller = new AdminController(repo);

            var item = new OnlineFoodOrderAdminWebService.Models.Item
            {
                ItemId = "PBB",
                ItemName = "Plain Burger",
                Price = 25,
                CategoryId = 2
            };

            // Act
            var result = controller.addItem(item);

            // Assert
            Assert.IsTrue((bool)result.Value);
            mockSet.Verify(s => s.Add(It.Is<Item>(i => i.ItemId == "PBB")), Times.Once);
            mockContext.Verify(c => c.SaveChanges(), Times.Once);
        }

        // Test for addItem method

        [TestMethod()]
        public void addItemTestOne()
        {
            OnlineFoodOrderAdminWebService.Models.Item item = new OnlineFoodOrderAdminWebService.Models.Item()
            {
                ItemId = "SSB",
                ItemName = "naan",
                CategoryId = 2,
                Price = 220
            };
            JsonResult result = controller.addItem(item);
            string expected = "Item Added Successfully";

            Assert.AreEqual(expected, result.Value);
        }


        [TestMethod()]
        public void addItemTestTwo()
        {
            OnlineFoodOrderAdminWebService.Models.Item item = new OnlineFoodOrderAdminWebService.Models.Item()
            {
                ItemId = "RIS",
                ItemName = "Pizza Burger",
                CategoryId = 2,
                Price = 220
            };
            JsonResult result = controller.addItem(item);
            string expected = "Item Added Successfully";
            Assert.AreNotEqual(expected, result.Value);
        }

        // Test for updateItem method 

        [TestMethod()]
        public void updateItemTestOne()
        {
            string itemId = "RIS";
            decimal newPrice = 150;
            JsonResult result = controller.updateItem(itemId, newPrice);
            string expected = "Item Updated Successfully";
            Assert.AreEqual(expected, result.Value);
        }
        [TestMethod()]
        public void updateItemTestTwo()
        {
            string itemId = "RIS";
            decimal newPrice = 150;
            JsonResult result = controller.updateItem(itemId, newPrice);
            string expected = "Item Updated Successfully";
            Assert.AreNotEqual(expected, result.Value);
        }

        // Test for deleteOrder method

        [TestMethod()]
        public void deleteOrderTestOne()
        {
            int orderId = 20;
            JsonResult result = controller.deleteOrder(orderId);
            string expected = "Order Deleted Successfully";
            Assert.AreEqual(expected, result.Value);
        }
        [TestMethod()]
        public void deleteOrderTestTwo()
        {
            int orderId = 99;
            JsonResult result = controller.deleteOrder(orderId);
            string expected = "Order Deleted Successfully";
            Assert.AreNotEqual(expected, result.Value);
        }
    }
}