//! Кодировка консоли Windows.
//!
//! Компилятор и программы KOR печатают по-русски, то есть в UTF-8. Но консоль
//! Windows по умолчанию работает в однобайтовой кодировке (866 или 1251), и
//! русский текст в ней превращается в мусор.
//!
//! Модуль переключает кодовую страницу консоли на UTF-8 (65001) на время работы
//! программы и возвращает прежнюю, когда та завершается. Никаких зависимостей:
//! нужные функции объявлены напрямую, они живут в `kernel32.dll`.

#[cfg(windows)]
mod imp {
    extern "system" {
        fn GetConsoleOutputCP() -> u32;
        fn GetConsoleCP() -> u32;
        fn SetConsoleOutputCP(code_page: u32) -> i32;
        fn SetConsoleCP(code_page: u32) -> i32;
    }

    /// Кодовая страница Unicode в Windows.
    const UTF8: u32 = 65001;

    /// Переключает консоль на UTF-8; при выходе возвращает исходную кодировку.
    pub struct ConsoleUtf8 {
        output_cp: u32,
        input_cp: u32,
    }

    impl ConsoleUtf8 {
        pub fn enable() -> ConsoleUtf8 {
            unsafe {
                let output_cp = GetConsoleOutputCP();
                let input_cp = GetConsoleCP();
                if output_cp != UTF8 {
                    SetConsoleOutputCP(UTF8);
                }
                if input_cp != UTF8 {
                    SetConsoleCP(UTF8);
                }
                ConsoleUtf8 {
                    output_cp,
                    input_cp,
                }
            }
        }
    }

    impl Drop for ConsoleUtf8 {
        fn drop(&mut self) {
            unsafe {
                // Ноль означает «консоли нет» (вывод перенаправлен) — тогда
                // восстанавливать нечего.
                if self.output_cp != 0 && self.output_cp != UTF8 {
                    SetConsoleOutputCP(self.output_cp);
                }
                if self.input_cp != 0 && self.input_cp != UTF8 {
                    SetConsoleCP(self.input_cp);
                }
            }
        }
    }
}

#[cfg(not(windows))]
mod imp {
    /// В Linux кодировка консоли не трогается: терминал сам разбирает UTF-8.
    pub struct ConsoleUtf8;

    impl ConsoleUtf8 {
        pub fn enable() -> ConsoleUtf8 {
            ConsoleUtf8
        }
    }
}

pub use imp::ConsoleUtf8;
