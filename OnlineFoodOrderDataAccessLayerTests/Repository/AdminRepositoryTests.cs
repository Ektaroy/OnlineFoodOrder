using Microsoft.EntityFrameworkCore;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using Moq;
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
    public class AdminRepositoryTests
    {
        static OnlineFoodOrderDBContext _dbContext = new OnlineFoodOrderDBContext();
        static AdminRepository repository = new AdminRepository(_dbContext);

        // Test for AddItem method using Moq

        [TestMethod()]
        public void AddItem_WhenSaveSucceeds_ReturnsTrue()
        {
            // Arrange
            var mockSet = new Mock<DbSet<Item>>();
            var mockContext = new Mock<OnlineFoodOrderDBContext>();

            mockContext.Setup(c => c.Items).Returns(mockSet.Object);
            mockContext.Setup(c => c.SaveChanges()).Returns(1);

            var repo = new AdminRepository(mockContext.Object);

            var item = new Item
            {
                ItemId = "PBR",
                ItemName = "Plain Burger",
                Price = 25,
                CategoryId = 2
            };

            // Act
            var result = repo.AddItem(item);

            // Assert
            Assert.IsTrue(result);
            mockSet.Verify(s => s.Add(It.Is<Item>(i => i.ItemId == "PBR")), Times.Once);
            mockContext.Verify(c => c.SaveChanges(), Times.Once);
        }

        // Test for AddItem method

        [TestMethod()]
        public void AddItemTestOne()
        {
            Item item = new Item()
            {
                ItemId = "PBR",
                ItemName = "Plain Burger",
                Price = 25,
                CategoryId = 2
            };
            bool status = repository.AddItem(item);
            Assert.IsFalse(status);
        }
        [TestMethod()]
        public void AddItemTestTwo()
        {
            Item item = new Item()
            {
                ItemId = "MAR",
                ItemName = "Margherita",
                CategoryId = 1,
                Price = 120
            };
            bool status = repository.AddItem(item);
            Assert.IsFalse(status);
        }


        // Test for UpdateItem method

        [TestMethod()]
        public void UpdateItemTestOne()
        {
            bool status = repository.UpdateItem("CBR", 150); 
            Assert.IsTrue(status);
        }
        [TestMethod()]
        public void UpdateItemTestTwo()
        {
            bool status = repository.UpdateItem("CCB", 150); 
            Assert.IsFalse(status);
        }

        // Test for DeleteOrder method

        [TestMethod()]
        public void DeleteItemTestOne()
        {
            bool status = repository.DeleteOrder(14);
            Assert.IsTrue(status);
        }
        [TestMethod()]
        public void DeleteItemTestTwo()
        {
            bool status = repository.DeleteOrder(101);
            Assert.IsFalse(status);
        }
    }
}