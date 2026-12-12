using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace Miracle_shoe.Models;

public partial class MiracleShoeContext : DbContext
{
    public MiracleShoeContext()
    {
    }

    public MiracleShoeContext(DbContextOptions<MiracleShoeContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Category> Categories { get; set; }

    public virtual DbSet<OrderImport> OrderImports { get; set; }

    public virtual DbSet<Prodaction> Prodactions { get; set; }

    public virtual DbSet<ProductImport> ProductImports { get; set; }

    public virtual DbSet<ProdutsInOrder> ProdutsInOrders { get; set; }

    public virtual DbSet<RuleUser> RuleUsers { get; set; }

    public virtual DbSet<SizeImport> SizeImports { get; set; }

    public virtual DbSet<StockItemsImport> StockItemsImports { get; set; }

    public virtual DbSet<UnderCategory> UnderCategories { get; set; }

    public virtual DbSet<User> Users { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
#warning To protect potentially sensitive information in your connection string, you should move it out of source code. You can avoid scaffolding the connection string by using the Name= syntax to read it from configuration - see https://go.microsoft.com/fwlink/?linkid=2131148. For more guidance on storing connection strings, see https://go.microsoft.com/fwlink/?LinkId=723263.
        => optionsBuilder.UseNpgsql("Host = localhost; Database = Miracle_shoe; Username = postgres; Password = postgres");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Category>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("Category_pkey");

            entity.ToTable("Category");

            entity.Property(e => e.Id)
                .UseIdentityAlwaysColumn()
                .HasColumnName("id");
            entity.Property(e => e.Name)
                .HasMaxLength(150)
                .HasColumnName("name");
        });

        modelBuilder.Entity<OrderImport>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("Order_import_pkey");

            entity.ToTable("Order_import");

            entity.HasIndex(e => e.UserId, "fki_fk_user_order");

            entity.Property(e => e.Id)
                .UseIdentityAlwaysColumn()
                .HasColumnName("id");
            entity.Property(e => e.Data).HasColumnName("data");
            entity.Property(e => e.UserId).HasColumnName("user_id");

            entity.HasOne(d => d.User).WithMany(p => p.OrderImports)
                .HasForeignKey(d => d.UserId)
                .OnDelete(DeleteBehavior.Cascade)
                .HasConstraintName("fk_user_order");
        });

        modelBuilder.Entity<Prodaction>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("Prodaction_pkey");

            entity.ToTable("Prodaction");

            entity.Property(e => e.Id)
                .UseIdentityAlwaysColumn()
                .HasColumnName("id");
            entity.Property(e => e.Name)
                .HasMaxLength(150)
                .HasColumnName("name");
        });

        modelBuilder.Entity<ProductImport>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("Priduct_import_pkey");

            entity.ToTable("Product_import");

            entity.HasIndex(e => e.ProdactionId, "fki_fk_production_product");

            entity.HasIndex(e => e.UnderCategoryId, "fki_fk_under_category_product");

            entity.Property(e => e.Id)
                .UseIdentityAlwaysColumn()
                .HasColumnName("id");
            entity.Property(e => e.Discription).HasColumnName("discription");
            entity.Property(e => e.Image)
                .HasMaxLength(150)
                .HasColumnName("image");
            entity.Property(e => e.Name)
                .HasMaxLength(150)
                .HasColumnName("name");
            entity.Property(e => e.Price)
                .HasPrecision(10, 2)
                .HasColumnName("price");
            entity.Property(e => e.ProdactionId).HasColumnName("prodaction_id");
            entity.Property(e => e.Sostav).HasColumnName("sostav");
            entity.Property(e => e.UnderCategoryId).HasColumnName("under_category_id");

            entity.HasOne(d => d.Prodaction).WithMany(p => p.ProductImports)
                .HasForeignKey(d => d.ProdactionId)
                .HasConstraintName("fk_production_product");

            entity.HasOne(d => d.UnderCategory).WithMany(p => p.ProductImports)
                .HasForeignKey(d => d.UnderCategoryId)
                .HasConstraintName("fk_under_category_product");
        });

        modelBuilder.Entity<ProdutsInOrder>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("Produts_in_order_pkey");

            entity.ToTable("Produts_in_order");

            entity.HasIndex(e => e.OrderId, "fki_fk_order_in_product");

            entity.HasIndex(e => e.ProductId, "fki_fk_product_in_order_products");

            entity.HasIndex(e => e.SizeId, "fki_fk_size_prod_in_ord");

            entity.Property(e => e.Id)
                .UseIdentityAlwaysColumn()
                .HasColumnName("id");
            entity.Property(e => e.Count).HasColumnName("count");
            entity.Property(e => e.OrderId).HasColumnName("order_id");
            entity.Property(e => e.Price)
                .HasPrecision(10, 2)
                .HasColumnName("price");
            entity.Property(e => e.ProductId).HasColumnName("product_id");
            entity.Property(e => e.SizeId)
                .HasPrecision(3, 1)
                .HasColumnName("size_id");

            entity.HasOne(d => d.Order).WithMany(p => p.ProdutsInOrders)
                .HasForeignKey(d => d.OrderId)
                .OnDelete(DeleteBehavior.Cascade)
                .HasConstraintName("fk_order_in_product");

            entity.HasOne(d => d.Product).WithMany(p => p.ProdutsInOrders)
                .HasForeignKey(d => d.ProductId)
                .OnDelete(DeleteBehavior.Cascade)
                .HasConstraintName("fk_product_in_order_products");

            entity.HasOne(d => d.Size).WithMany(p => p.ProdutsInOrders)
                .HasForeignKey(d => d.SizeId)
                .OnDelete(DeleteBehavior.Cascade)
                .HasConstraintName("fk_size_prod_in_ord");
        });

        modelBuilder.Entity<RuleUser>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("Rule_user_pkey");

            entity.ToTable("Rule_user");

            entity.Property(e => e.Id)
                .UseIdentityAlwaysColumn()
                .HasColumnName("id");
            entity.Property(e => e.Name)
                .HasMaxLength(150)
                .HasColumnName("name");
        });

        modelBuilder.Entity<SizeImport>(entity =>
        {
            entity.HasKey(e => e.SizeName).HasName("Size_import_pkey");

            entity.ToTable("Size_import");

            entity.Property(e => e.SizeName)
                .HasPrecision(3, 1)
                .HasColumnName("size_name");
        });

        modelBuilder.Entity<StockItemsImport>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("Stock_items_import_pkey");

            entity.ToTable("Stock_items_import");

            entity.HasIndex(e => e.ProductId, "fki_fk_product_stock");

            entity.HasIndex(e => e.SizeId, "fki_fk_size_stock");

            entity.Property(e => e.Id)
                .UseIdentityAlwaysColumn()
                .HasColumnName("id");
            entity.Property(e => e.Count).HasColumnName("count");
            entity.Property(e => e.ProductId).HasColumnName("product_id");
            entity.Property(e => e.SizeId)
                .HasPrecision(3, 1)
                .HasColumnName("size_id");

            entity.HasOne(d => d.Product).WithMany(p => p.StockItemsImports)
                .HasForeignKey(d => d.ProductId)
                .OnDelete(DeleteBehavior.Cascade)
                .HasConstraintName("fk_product_stock");

            entity.HasOne(d => d.Size).WithMany(p => p.StockItemsImports)
                .HasForeignKey(d => d.SizeId)
                .OnDelete(DeleteBehavior.Cascade)
                .HasConstraintName("fk_size_stock");
        });

        modelBuilder.Entity<UnderCategory>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("under_category_pkey");

            entity.ToTable("Under_category");

            entity.HasIndex(e => e.CategoryId, "fki_k");

            entity.Property(e => e.Id)
                .UseIdentityAlwaysColumn()
                .HasColumnName("id");
            entity.Property(e => e.CategoryId).HasColumnName("category_id");
            entity.Property(e => e.Name)
                .HasMaxLength(150)
                .HasColumnName("name");

            entity.HasOne(d => d.Category).WithMany(p => p.UnderCategories)
                .HasForeignKey(d => d.CategoryId)
                .OnDelete(DeleteBehavior.Cascade)
                .HasConstraintName("fk_category_under");
        });

        modelBuilder.Entity<User>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("User_pkey");

            entity.ToTable("User");

            entity.HasIndex(e => e.RuleId, "fki_fk_user_rule");

            entity.Property(e => e.Id)
                .UseIdentityAlwaysColumn()
                .HasColumnName("id");
            entity.Property(e => e.Family)
                .HasMaxLength(150)
                .HasColumnName("family");
            entity.Property(e => e.Father)
                .HasMaxLength(150)
                .HasColumnName("father");
            entity.Property(e => e.Login)
                .HasMaxLength(150)
                .HasColumnName("login");
            entity.Property(e => e.Name)
                .HasMaxLength(150)
                .HasColumnName("name");
            entity.Property(e => e.RuleId).HasColumnName("rule_id");

            entity.HasOne(d => d.Rule).WithMany(p => p.Users)
                .HasForeignKey(d => d.RuleId)
                .OnDelete(DeleteBehavior.Cascade)
                .HasConstraintName("fk_user_rule");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
