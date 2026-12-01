
document.addEventListener("DOMContentLoaded", function () {

    document.querySelectorAll(".password-toggle").forEach(function (button) {

        button.addEventListener("click", function () {

            const input = document.getElementById(button.dataset.passwordTarget);

            if (!input) {
                return;
            }

            if (input.type === "password") {
                input.type = "text";
                button.textContent = "Ẩn";
            } else {
                input.type = "password";
                button.textContent = "Hiện";
            }

        });

    });

    const registerForm = document.getElementById("registerForm");

    if (registerForm) {

        const password = document.getElementById("password");
        const confirmPassword = document.getElementById("confirmPassword");

        function checkPassword() {

            if (password.value !== confirmPassword.value) {

                confirmPassword.setCustomValidity(
                    "Mật khẩu xác nhận không khớp."
                );

            } else {

                confirmPassword.setCustomValidity("");

            }

        }

        password.addEventListener("input", checkPassword);
        confirmPassword.addEventListener("input", checkPassword);

        registerForm.addEventListener("submit", function (event) {

            checkPassword();

            if (!registerForm.checkValidity()) {
                event.preventDefault();
                registerForm.reportValidity();
            }

        });

    }

    document.querySelectorAll(".delete-form").forEach(function (form) {

        form.addEventListener("submit", function (event) {

            if (!confirm("Bạn có chắc chắn muốn xóa địa điểm này không?")) {
                event.preventDefault();
            }

        });

    });

    const placeForm = document.getElementById("placeForm");
    const imageInput = document.getElementById("imageUrl");
    const imagePreview = document.getElementById("imagePreview");

    if (placeForm && imageInput && imagePreview) {

        function updateImagePreview() {

            const value = imageInput.value.trim();
            const context = imagePreview.dataset.context;
            const defaultImage = imagePreview.dataset.default;

            let imageSrc = defaultImage;

            imageInput.setCustomValidity("");

            if (value !== "") {

                try {

                    if (value.startsWith("https://")) {

                        const url = new URL(value);

                        if (url.protocol !== "https:" || !url.hostname) {
                            throw new Error();
                        }

                        imageSrc = url.href;

                    } else if (/^\/?assets\/images\/[a-zA-Z0-9._-]+\.(jpg|jpeg|png|webp|gif)$/i.test(value)) {

                        imageSrc = context + "/" + value.replace(/^\/+/, "");

                    } else {

                        throw new Error();

                    }

                } catch (error) {

                    imageInput.setCustomValidity(
                        "Vui lòng nhập URL HTTPS hoặc đường dẫn ảnh hợp lệ."
                    );

                }

            }

            imagePreview.onerror = function () {
                imagePreview.onerror = null;
                imagePreview.src = defaultImage;
            };

            imagePreview.src = imageSrc;

        }

        imageInput.addEventListener("change", updateImagePreview);
        imageInput.addEventListener("input", function () {
            imageInput.setCustomValidity("");
        });

        placeForm.addEventListener("submit", function (event) {

            updateImagePreview();

            if (!placeForm.checkValidity()) {
                event.preventDefault();
                placeForm.reportValidity();
            }

        });

        updateImagePreview();

    }

    document.querySelectorAll("form").forEach(function (form) {

        form.addEventListener("reset", function () {

            window.setTimeout(function () {

                form.querySelectorAll("input, select, textarea").forEach(function (field) {
                    field.setCustomValidity("");
                });

                form.querySelectorAll(".password-toggle").forEach(function (button) {

                    const input = document.getElementById(button.dataset.passwordTarget);

                    if (input) {
                        input.type = "password";
                        button.textContent = "Hiện";
                    }

                });

                if (form === placeForm && imageInput) {
                    imageInput.dispatchEvent(new Event("change"));
                }

            }, 0);

        });

    });

    document.querySelectorAll(
        "input[required][type='text'], textarea[required]"
    ).forEach(function (field) {

        field.addEventListener("input", function () {

            field.setCustomValidity(
                field.value.trim() === ""
                    ? "Vui lòng không để trống trường này."
                    : ""
            );

        });

    });

});
