# GitHub Copilot Hackathon Lab: SQL for Data Engineers

## 🎯 **Objective**
Explore and master GitHub Copilot's capabilities for SQL development, data engineering tasks, and database operations through hands-on challenges.

## 🏗️ **Lab Overview**
This hackathon lab is designed for Data Engineers to discover how GitHub Copilot can accelerate SQL development, complex query writing, and data pipeline creation. You'll work through progressive challenges that showcase Copilot's AI-powered assistance.

## 📋 **Prerequisites**
- GitHub Copilot enabled in VS Code
- Basic SQL knowledge
- Access to a SQL environment (PostgreSQL, MySQL, or SQL Server)
- Sample datasets (provided in this lab - see `sample_data.sql`)

## 🚀 **Lab Setup**
1. **Database Setup**: Load the sample dataset by running `sample_data.sql` in your SQL environment
2. **Verify Installation**: Ensure GitHub Copilot is active in VS Code
3. **Create Workspace**: Create a new folder for your SQL challenge files
4. **Test Connection**: Verify you can connect to your database with the sample data

---

## 🚀 **Challenge 1: Database Schema Creation**
**Time: 15 minutes**

### **Objective**: Use Copilot to create a comprehensive e-commerce database schema

### **Tasks**:
1. Create a new file: `ecommerce_schema.sql`
2. Type the comment: `-- Create an e-commerce database with customers, products, orders, and order_items tables`
3. Let Copilot suggest the complete schema
4. Refine the suggestions to include:
   - Primary keys, foreign keys
   - Appropriate data types
   - Indexes for performance
   - Check constraints

### **Expected Copilot Features to Explore**:
- ✅ Schema generation from comments
- ✅ Auto-completion of column definitions
- ✅ Constraint suggestions

---

## 🎯 **Challenge 2: Complex Query Generation**
**Time: 20 minutes**

### **Objective**: Generate advanced SQL queries using natural language comments

### **Tasks**:
Create a new file: `analytics_queries.sql` and use comments to generate:

1. **Customer Analysis**:
   ```sql
   -- Find the top 10 customers by total order value in the last 6 months
   ```

2. **Product Performance**:
   ```sql
   -- Calculate monthly revenue trends for each product category
   ```

3. **Advanced Analytics**:
   ```sql
   -- Create a cohort analysis showing customer retention by month
   ```

4. **Window Functions**:
   ```sql
   -- Rank products by sales within each category and calculate running totals
   ```

### **Expected Copilot Features to Explore**:
- ✅ Natural language to SQL conversion
- ✅ Complex JOIN suggestions
- ✅ Window function completions
- ✅ CTE (Common Table Expression) generation

---

## 📊 **Challenge 3: Data Quality and ETL Scripts**
**Time: 25 minutes**

### **Objective**: Build data validation and ETL processes with Copilot assistance

### **Tasks**:
Create `data_quality.sql` and implement:

1. **Data Validation Functions**:
   ```sql
   -- Create a function to validate email addresses using regex
   -- Create a function to check for duplicate records
   -- Create a function to identify outliers in numeric columns
   ```

2. **ETL Procedures**:
   ```sql
   -- Create a stored procedure to transform raw order data
   -- Include data cleansing, validation, and error handling
   -- Add logging and audit trail functionality
   ```

3. **Performance Monitoring**:
   ```sql
   -- Create queries to monitor table sizes, index usage, and query performance
   ```

### **Expected Copilot Features to Explore**:
- ✅ Function/procedure generation
- ✅ Error handling patterns
- ✅ Performance optimization suggestions

---

## 🔄 **Challenge 4: Database Migration Scripts**
**Time: 20 minutes**

### **Objective**: Generate database migration and versioning scripts

### **Tasks**:
Create `migrations.sql` with:

1. **Schema Evolution**:
   ```sql
   -- Add new columns to existing tables with proper constraints
   -- Create migration script to add audit columns (created_at, updated_at, created_by)
   -- Generate rollback scripts for each migration
   ```

2. **Data Migration**:
   ```sql
   -- Migrate data from old customer format to new normalized structure
   -- Handle data type conversions and null value management
   ```

### **Expected Copilot Features to Explore**:
- ✅ ALTER TABLE suggestions
- ✅ Data migration patterns
- ✅ Rollback script generation

---

## 📈 **Challenge 5: Advanced Analytics and Reporting**
**Time: 30 minutes**

### **Objective**: Create sophisticated analytical queries and reports

### **Tasks**:
Create `advanced_analytics.sql` and implement:

1. **Time Series Analysis**:
   ```sql
   -- Calculate year-over-year growth rates
   -- Create moving averages for sales trends
   -- Identify seasonal patterns in customer behavior
   ```

2. **Statistical Analysis**:
   ```sql
   -- Calculate correlation between product categories
   -- Perform RFM analysis (Recency, Frequency, Monetary) for customer segmentation
   -- Create percentile-based customer scoring
   ```

3. **Predictive Queries**:
   ```sql
   -- Identify customers likely to churn based on purchase patterns
   -- Forecast next month's revenue based on historical trends
   ```

### **Expected Copilot Features to Explore**:
- ✅ Statistical function suggestions
- ✅ Complex mathematical calculations
- ✅ Advanced analytical patterns

---

## 🛠️ **Challenge 6: Database Administration Scripts**
**Time: 20 minutes**

### **Objective**: Generate DBA maintenance and monitoring scripts

### **Tasks**:
Create `dba_scripts.sql` with:

1. **Maintenance Scripts**:
   ```sql
   -- Create scripts for index maintenance and statistics updates
   -- Generate backup and restore procedures
   -- Create database health check queries
   ```

2. **Security and Permissions**:
   ```sql
   -- Create role-based access control scripts
   -- Generate user management procedures
   -- Create audit logging functionality
   ```

### **Expected Copilot Features to Explore**:
- ✅ Administrative script patterns
- ✅ Security best practices
- ✅ Monitoring query suggestions

---

## 🏆 **Bonus Challenge: Real-time Data Pipeline**
**Time: 25 minutes**

### **Objective**: Design a real-time data processing pipeline

### **Tasks**:
Create `realtime_pipeline.sql` with:

1. **Streaming Data Handling**:
   ```sql
   -- Create tables for real-time event logging
   -- Design aggregation tables for real-time metrics
   -- Implement change data capture patterns
   ```

2. **Real-time Analytics**:
   ```sql
   -- Create views for real-time dashboards
   -- Implement sliding window calculations
   -- Design alerting mechanisms for data anomalies
   ```

---

## 📝 **Lab Evaluation Criteria**

### **Copilot Usage Effectiveness** (40%)
- How well did you leverage Copilot's suggestions?
- Did you effectively use natural language comments?
- How much time did Copilot save in your development?

### **SQL Code Quality** (30%)
- Query performance and optimization
- Proper use of indexes and constraints
- Code readability and documentation

### **Data Engineering Best Practices** (20%)
- Error handling and data validation
- Scalability considerations
- Security and compliance aspects

### **Innovation and Problem-Solving** (10%)
- Creative use of Copilot features
- Unique solutions to challenges
- Advanced SQL techniques

---

## 💡 **Pro Tips for Using Copilot with SQL**

### **1. Effective Comment Writing**:
```sql
-- ✅ Good: "Calculate the average order value for customers who made more than 5 purchases"
-- ❌ Poor: "Get avg order value"
```

### **2. Leverage Context**:
- Keep related queries in the same file for better context
- Use meaningful table and column names
- Include sample data in comments when needed

### **3. Iterative Refinement**:
- Start with basic queries and let Copilot suggest improvements
- Use Tab to accept, Ctrl+Enter to see alternatives
- Refine suggestions by adding more specific comments

### **4. Testing and Validation**:
- Always test Copilot-generated queries with sample data
- Use EXPLAIN PLAN to validate performance
- Add appropriate error handling

---

## 📚 **Resources and References**

### **Sample Datasets**:
- **Included**: `sample_data.sql` - Complete e-commerce database with realistic data
- **External**: PostgreSQL Sakila database for advanced scenarios
- **Generated**: Use the provided sample data for all challenges

### **Database Schema Reference**:
The sample database includes:
- **customers** (10 sample records)
- **categories** (8 main categories + subcategories)
- **products** (10 sample products)
- **orders** (15 sample orders across 12 months)
- **order_items** (detailed order line items)
- **customer_analytics** (pre-calculated metrics)

### **Documentation Links**:
- [GitHub Copilot SQL Best Practices](https://docs.github.com/copilot)
- [SQL Performance Tuning Guide](https://dev.mysql.com/doc/refman/8.0/en/optimization.html)
- [Data Engineering Patterns](https://www.databricks.com/glossary/data-engineering)

---

## 🎉 **Wrap-up and Sharing**

### **Deliverables**:
1. Complete SQL files for each challenge
2. Documentation of Copilot usage insights
3. Performance benchmarks (before/after Copilot)
4. Reflection on productivity improvements

### **Sharing Session**:
- Demo your most impressive Copilot-generated query
- Share productivity insights and time savings
- Discuss challenges and limitations encountered
- Present innovative use cases discovered

---

## 🏅 **Hackathon Scoring**

| Category | Points | Description |
|----------|--------|-------------|
| **Completion** | 0-25 | Number of challenges completed |
| **Quality** | 0-25 | Code quality and best practices |
| **Innovation** | 0-25 | Creative use of Copilot features |
| **Presentation** | 0-25 | Demo and knowledge sharing |

**Total: 100 points**

---

## 📞 **Support and Help**

- **Slack Channel**: #copilot-hackathon-sql
- **Mentors Available**: Data Engineering team leads
- **Documentation**: GitHub repository wiki
- **Q&A Sessions**: Every hour on the hour

---

## 📁 **Lab Files Structure**
```
sql-lab/
├── README.md              # This instruction file
├── sample_data.sql        # Complete sample database
├── solutions/             # Example solutions (optional)
└── participant-work/      # Your challenge files go here
    ├── ecommerce_schema.sql
    ├── analytics_queries.sql
    ├── data_quality.sql
    ├── migrations.sql
    ├── advanced_analytics.sql
    ├── dba_scripts.sql
    └── realtime_pipeline.sql
```

---

**Happy Coding with GitHub Copilot! 🚀**

*Remember: The goal is not just to complete the challenges, but to discover how AI can transform your data engineering workflow.*
