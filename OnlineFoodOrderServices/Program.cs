
using OnlineFoodOrderDataAccessLayer.Models;
using OnlineFoodOrderDataAccessLayer.Repository;

namespace OnlineFoodOrderServices
{
    public class Program
    {
        public static void Main(string[] args)
        {
            var builder = WebApplication.CreateBuilder(args);

            // Add services to the container.

            builder.Services.AddControllers();
            // Learn more about configuring Swagger/OpenAPI at https://aka.ms/aspnetcore/swashbuckle
            builder.Services.AddEndpointsApiExplorer();
            builder.Services.AddSwaggerGen();


            builder.Services.AddTransient<OnlineFoodOrderDBContext>();
            builder.Services.AddTransient<CustomerRepository>(c => new CustomerRepository(c.GetRequiredService<OnlineFoodOrderDBContext>()));
            builder.Services.AddTransient<AdminRepository>(c => new AdminRepository(c.GetRequiredService<OnlineFoodOrderDBContext>()));

            var app = builder.Build();

            // Configure the HTTP request pipeline.
            if (app.Environment.IsDevelopment())
            {
                app.UseSwagger();
                app.UseSwaggerUI();
            }

            app.UseHttpsRedirection();

            app.UseAuthorization();


            app.MapControllers();

            app.Run();
        }
    }
}
