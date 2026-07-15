# Login Product CRUD

Project JSP/Servlet Maven chay voi MySQL va Tomcat 9.

## 1. Import database

1. Mo MySQL Workbench.
2. Chon `File > Open SQL Script`.
3. Mo file `database/logincrud.sql`.
4. Bam nut chay script de tao database `logincrud`, bang `users`, bang `product` va du lieu mau.

Tai khoan admin mau:

- Username: `admin`
- Password: `admin123`

## 2. Cau hinh DBConnection.java

Mo file:

`src/main/java/com/example/util/DBConnection.java`

Kiem tra va sua thong tin ket noi MySQL cho dung may cua ban:

```java
private static final String URL =
        "jdbc:mysql://localhost:3306/logincrud?useSSL=false&serverTimezone=UTC";

private static final String USER = "root";

private static final String PASSWORD = "mat_khau_mysql_cua_ban";
```

## 3. Build project bang Maven

Tai thu muc goc project, chay:

```bash
mvn clean package
```

Sau khi build thanh cong, file WAR nam tai:

`target/demo.war`

## 4. Deploy len Tomcat 9

1. Copy file `target/demo.war`.
2. Dan vao thu muc `webapps` cua Tomcat 9.
3. Khoi dong Tomcat 9.

## 5. Truy cap ung dung

Mo trinh duyet va truy cap:

`http://localhost:8080/demo/login.jsp`
