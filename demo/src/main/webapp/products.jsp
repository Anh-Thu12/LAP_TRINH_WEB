<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.text.DecimalFormatSymbols" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.dao.ProductDAO" %>
<%@ page import="com.example.model.Product" %>

<%!
    private String html(Object value) {
        if (value == null) {
            return "";
        }

        String text = String.valueOf(value);
        StringBuilder escaped = new StringBuilder();

        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            switch (c) {
                case '&':
                    escaped.append("&amp;");
                    break;
                case '<':
                    escaped.append("&lt;");
                    break;
                case '>':
                    escaped.append("&gt;");
                    break;
                case '"':
                    escaped.append("&quot;");
                    break;
                case '\'':
                    escaped.append("&#39;");
                    break;
                default:
                    escaped.append(c);
            }
        }

        return escaped.toString();
    }

    private String moneyRaw(BigDecimal value) {
        if (value == null) {
            return "";
        }

        return value.stripTrailingZeros().toPlainString();
    }

    private String moneyDisplay(BigDecimal value) {
        if (value == null) {
            return "";
        }

        DecimalFormatSymbols symbols = new DecimalFormatSymbols();
        symbols.setGroupingSeparator('.');
        symbols.setDecimalSeparator(',');

        DecimalFormat formatter = new DecimalFormat("#,##0.##", symbols);
        return formatter.format(value) + " VND";
    }
%>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Product> products =
        (List<Product>) request.getAttribute("products");

    if (products == null) {
        products = new ProductDAO().getAllProducts();
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý sản phẩm lưu niệm</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/product.css">
</head>

<body>

<div class="page">

    <header class="header">
        <div>
            <span class="header-label">Trang quản trị</span>
            <h1>Quản lý sản phẩm</h1>
            <p>Xin chào Admin: <b><%= html(session.getAttribute("admin")) %></b></p>
        </div>

        <a href="${pageContext.request.contextPath}/logout" class="logout-btn">Đăng xuất</a>
    </header>

    <section class="quick-add-card">
        <div>
            <h2>Sản phẩm lưu niệm</h2>
            <p>Thêm sản phẩm mới bằng biểu mẫu trong modal.</p>
        </div>

        <button type="button" class="add-product-card" id="openAddModal">
            <span>+</span>
            Thêm sản phẩm
        </button>
    </section>

    <section class="table-card">
        <div class="section-heading">
            <div>
                <h2>Danh sách sản phẩm</h2>
                <p>Quản lý thông tin, giá nhập, giá bán và số lượng tồn.</p>
            </div>
        </div>

        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Tên sản phẩm</th>
                        <th>Danh mục</th>
                        <th>Chất liệu</th>
                        <th>Giá nhập</th>
                        <th>Giá bán</th>
                        <th>Số lượng</th>
                        <th>Mô tả</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>

                <tbody>
                <%
                    if (products != null && !products.isEmpty()) {
                        int displayIndex = 1;
                        for (Product p : products) {
                %>
                    <tr>
                        <td><%= displayIndex++ %></td>
                        <td class="product-name"><%= html(p.getName()) %></td>
                        <td><%= html(p.getCategory()) %></td>
                        <td><%= html(p.getMaterial()) %></td>
                        <td class="price-cell"><%= html(moneyDisplay(p.getGiaNhap())) %></td>
                        <td class="price-cell"><%= html(moneyDisplay(p.getGiaBan())) %></td>
                        <td><%= p.getQuantity() %></td>
                        <td class="description-cell"><%= html(p.getDescription()) %></td>
                        <td class="action-cell">
                            <button type="button"
                                    class="edit-btn"
                                    data-id="<%= p.getId() %>"
                                    data-name="<%= html(p.getName()) %>"
                                    data-category="<%= html(p.getCategory()) %>"
                                    data-material="<%= html(p.getMaterial()) %>"
                                    data-gianhap="<%= html(moneyRaw(p.getGiaNhap())) %>"
                                    data-giaban="<%= html(moneyRaw(p.getGiaBan())) %>"
                                    data-quantity="<%= p.getQuantity() %>"
                                    data-description="<%= html(p.getDescription()) %>">
                                Sửa
                            </button>

                            <a href="delete-product?id=<%= p.getId() %>"
                               onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này?');"
                               class="delete-btn">
                                Xóa
                            </a>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="9" class="empty-row">Chưa có sản phẩm nào.</td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </section>

</div>

<div class="modal-overlay" id="addModal" aria-hidden="true">
    <div class="modal-card" role="dialog" aria-modal="true" aria-labelledby="addModalTitle">
        <button type="button" class="modal-close" data-close>&times;</button>

        <h2 id="addModalTitle">Thêm sản phẩm</h2>

        <form action="add-product" method="post" class="product-form">
            <div class="form-grid">
                <label>
                    Tên sản phẩm
                    <input type="text" name="name" required>
                </label>

                <label>
                    Danh mục
                    <input type="text" name="category">
                </label>

                <label>
                    Chất liệu
                    <input type="text" name="material">
                </label>

                <label>
                    Giá nhập
                    <span class="money-field">
                        <input type="text"
                               class="money-input"
                               id="addGiaNhapDisplay"
                               inputmode="numeric"
                               autocomplete="off"
                               data-target="addGiaNhap"
                               required>
                        <span class="money-suffix">VND</span>
                    </span>
                    <input type="hidden" name="giaNhap" id="addGiaNhap">
                </label>

                <label>
                    Giá bán
                    <span class="money-field">
                        <input type="text"
                               class="money-input"
                               id="addGiaBanDisplay"
                               inputmode="numeric"
                               autocomplete="off"
                               data-target="addGiaBan"
                               required>
                        <span class="money-suffix">VND</span>
                    </span>
                    <input type="hidden" name="giaBan" id="addGiaBan">
                </label>

                <label>
                    Số lượng
                    <input type="number" name="quantity" min="0" required>
                </label>
            </div>

            <label>
                Mô tả
                <textarea name="description" rows="4"></textarea>
            </label>

            <div class="modal-actions">
                <button type="submit" class="save-btn">Lưu</button>
                <button type="button" class="cancel-btn" data-close>Hủy</button>
            </div>
        </form>
    </div>
</div>

<div class="modal-overlay" id="editModal" aria-hidden="true">
    <div class="modal-card" role="dialog" aria-modal="true" aria-labelledby="editModalTitle">
        <button type="button" class="modal-close" data-close>&times;</button>

        <h2 id="editModalTitle">Sửa sản phẩm</h2>

        <form action="update-product" method="post" class="product-form">
            <input type="hidden" name="id" id="editId">

            <div class="form-grid">
                <label>
                    Tên sản phẩm
                    <input type="text" name="name" id="editName" required>
                </label>

                <label>
                    Danh mục
                    <input type="text" name="category" id="editCategory">
                </label>

                <label>
                    Chất liệu
                    <input type="text" name="material" id="editMaterial">
                </label>

                <label>
                    Giá nhập
                    <span class="money-field">
                        <input type="text"
                               class="money-input"
                               id="editGiaNhapDisplay"
                               inputmode="numeric"
                               autocomplete="off"
                               data-target="editGiaNhap"
                               required>
                        <span class="money-suffix">VND</span>
                    </span>
                    <input type="hidden" name="giaNhap" id="editGiaNhap">
                </label>

                <label>
                    Giá bán
                    <span class="money-field">
                        <input type="text"
                               class="money-input"
                               id="editGiaBanDisplay"
                               inputmode="numeric"
                               autocomplete="off"
                               data-target="editGiaBan"
                               required>
                        <span class="money-suffix">VND</span>
                    </span>
                    <input type="hidden" name="giaBan" id="editGiaBan">
                </label>

                <label>
                    Số lượng
                    <input type="number" name="quantity" id="editQuantity" min="0" required>
                </label>
            </div>

            <label>
                Mô tả
                <textarea name="description" id="editDescription" rows="4"></textarea>
            </label>

            <div class="modal-actions">
                <button type="submit" class="save-btn">Lưu</button>
                <button type="button" class="cancel-btn" data-close>Hủy</button>
            </div>
        </form>
    </div>
</div>

<script>
    const addModal = document.getElementById('addModal');
    const editModal = document.getElementById('editModal');
    const openAddModalButton = document.getElementById('openAddModal');

    function rawMoney(value) {
        return String(value || '').replace(/[^\d]/g, '');
    }

    function formatMoney(value) {
        const raw = rawMoney(value);

        if (!raw) {
            return '';
        }

        return Number(raw).toLocaleString('vi-VN');
    }

    function setMoneyValue(displayInput, value) {
        const raw = rawMoney(value);
        const hiddenInput = document.getElementById(displayInput.dataset.target);

        displayInput.value = raw ? formatMoney(raw) : '';

        if (hiddenInput) {
            hiddenInput.value = raw;
        }
    }

    function syncMoneyInput(displayInput) {
        const cursorAtEnd = displayInput.selectionStart === displayInput.value.length;
        setMoneyValue(displayInput, displayInput.value);

        if (cursorAtEnd) {
            displayInput.setSelectionRange(displayInput.value.length, displayInput.value.length);
        }
    }

    document.querySelectorAll('.money-input').forEach(function (input) {
        input.addEventListener('input', function () {
            syncMoneyInput(input);
        });
    });

    document.querySelectorAll('.product-form').forEach(function (form) {
        form.addEventListener('submit', function () {
            form.querySelectorAll('.money-input').forEach(syncMoneyInput);
        });
    });

    function openModal(modal) {
        modal.classList.add('show');
        modal.setAttribute('aria-hidden', 'false');
        document.body.classList.add('modal-open');
    }

    function closeModal(modal) {
        modal.classList.remove('show');
        modal.setAttribute('aria-hidden', 'true');
        document.body.classList.remove('modal-open');
    }

    function closeAllModals() {
        closeModal(addModal);
        closeModal(editModal);
    }

    openAddModalButton.addEventListener('click', function () {
        addModal.querySelector('form').reset();
        addModal.querySelectorAll('.money-input').forEach(function (input) {
            setMoneyValue(input, '');
        });
        openModal(addModal);
    });

    document.querySelectorAll('.edit-btn').forEach(function (button) {
        button.addEventListener('click', function () {
            document.getElementById('editId').value = button.dataset.id || '';
            document.getElementById('editName').value = button.dataset.name || '';
            document.getElementById('editCategory').value = button.dataset.category || '';
            document.getElementById('editMaterial').value = button.dataset.material || '';
            setMoneyValue(document.getElementById('editGiaNhapDisplay'), button.dataset.gianhap || '');
            setMoneyValue(document.getElementById('editGiaBanDisplay'), button.dataset.giaban || '');
            document.getElementById('editQuantity').value = button.dataset.quantity || '';
            document.getElementById('editDescription').value = button.dataset.description || '';

            openModal(editModal);
        });
    });

    document.querySelectorAll('[data-close]').forEach(function (button) {
        button.addEventListener('click', closeAllModals);
    });

    document.querySelectorAll('.modal-overlay').forEach(function (modal) {
        modal.addEventListener('click', function (event) {
            if (event.target === modal) {
                closeModal(modal);
            }
        });
    });

    document.addEventListener('keydown', function (event) {
        if (event.key === 'Escape') {
            closeAllModals();
        }
    });
</script>

</body>
</html>
