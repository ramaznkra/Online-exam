# Online exam system

A PHP and MySQL application for preparing exams, managing student records and reviewing exam activity. The interface is in Turkish.

## My contribution

I worked on the dashboard, student detail views, exam details and logs, question management, database changes and registration checks. [@yusufgcoskun](https://github.com/yusufgcoskun) contributed to the exam interface, instructions, categories and student exam views on the [Yusuf branch](https://github.com/ramaznkra/Online-exam/tree/Yusuf). This guide covers `main`.

## Explore the code

| Workflow | Entry points |
| --- | --- |
| Prepare papers and questions | [Papers](exam/papers.php) · [Questions](exam/questions.php) |
| Review participation | [Exam details](exam/components/examDetay.php) · [Activity logs](exam/components/examDetayLog.php) |
| Follow the student flow | [Student dashboard](exam/Student/dashboard.php) · [Exam page](exam/Student/examPage.php) |

## Local review

Use an isolated PHP environment with MySQL, the MySQLi extension and a new database. The current [schema](exam/exam2.sql) defines five empty tables. It creates no accounts.

1. Create an empty database and a dedicated local database user. Import the schema from the repository root, substituting your own database and user names.

   ```sh
   mysql -u exam_user -p exam_local < exam/exam2.sql
   ```

2. Set `DB_SERVER`, `DB_NAME`, `DB_USERNAME` and `DB_PASSWORD` in the PHP server environment. [connect.php](exam/connect.php) reads them with `getenv()`. Keep credentials outside the web root.
3. For a first look at the login screen, run `php -S 127.0.0.1:8000 -t exam` and open [localhost](http://127.0.0.1:8000/). The built-in server ignores Apache's `.htaccess` rules for PHP in HTML files.

## Data and deployment limits

Registration uses PHP SOAP and an external identity service. For a local walkthrough, use a test double and synthetic fixtures. Do not submit real identity details or capture real student images. The current checkout excludes uploaded photos and camera logs. Historical commits have not been sanitized.

Treat this as a legacy project for local review. Before any deployment, review database queries, authentication, upload permissions and data retention.
