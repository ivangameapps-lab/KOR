//! Типы данных языка KOR.
//!
//! Базовые типы не параметризованы, а контейнеры — да:
//!
//! - `list<T>` — список элементов одного типа;
//! - `dict<str, T>` — словарь: ключи всегда строки, значения одного типа.

/// Базовые типы KOR.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Type {
    /// Целое число (64 бита).
    Num,
    /// Беззнаковое 64-битное: деление, остаток и сравнения — беззнаковые.
    U64,
    /// Перечисление: `enum Color { Red Green Blue }`, значение — индекс.
    Enum(String),
    /// Функция: параметры и возвращаемый тип. Значение — указатель на код.
    Func(Vec<Type>, Box<Type>),
    /// `fn` в объявлении переменной: сигнатура выводится из значения.
    FuncAny,
    /// Беззнаковое 8-битное: байт.
    U8,
    /// Знаковое 8-битное.
    I8,
    /// Беззнаковое 16-битное.
    U16,
    /// Беззнаковое 32-битное.
    U32,
    /// Знаковое 32-битное.
    I32,
    /// Размер слова платформы (64 бита, беззнаковый).
    Usize,
    /// Дробное число.
    Float,
    /// Строка.
    Str,
    /// Логическое значение.
    Bool,
    /// Отсутствие значения.
    None,
    /// Указатель на блок памяти (байтовый).
    Ptr,
    /// Указатель на массив элементов: `ptr<num>`.
    PtrOf(Box<Type>),
    /// Отсутствие возвращаемого значения (только у функций).
    Void,
    /// Список элементов одного типа: `list<num>`.
    List(Box<Type>),
    /// Словарь «строка → значение»: `dict<str, num>`.
    Dict(Box<Type>),
    /// Пользовательская структура: `struct Point { num:x num:y }` → `Point`.
    Struct(String),
}

impl Type {
    /// Имя типа в исходном коде KOR.
    pub fn name(&self) -> String {
        match self {
            Type::Num => "num".to_string(),
            Type::Enum(name) => name.clone(),
            Type::Func(params, ret) => {
                let types: Vec<String> = params.iter().map(|ty| ty.name()).collect();
                format!("fn({}) -> {}", types.join(", "), ret.name())
            }
            Type::FuncAny => "fn".to_string(),
            Type::U64 => "u64".to_string(),
            Type::U8 => "u8".to_string(),
            Type::I8 => "i8".to_string(),
            Type::U16 => "u16".to_string(),
            Type::U32 => "u32".to_string(),
            Type::I32 => "i32".to_string(),
            Type::Usize => "usize".to_string(),
            Type::Float => "float".to_string(),
            Type::Str => "str".to_string(),
            Type::Bool => "bool".to_string(),
            Type::None => "none".to_string(),
            Type::Ptr => "ptr".to_string(),
            Type::PtrOf(element) => format!("ptr<{}>", element.name()),
            Type::Void => "void".to_string(),
            Type::List(element) => format!("list<{}>", element.name()),
            Type::Dict(value) => format!("dict<str, {}>", value.name()),
            Type::Struct(name) => name.clone(),
        }
    }

    /// Является ли тип пользовательской структурой.
    pub fn is_struct(&self) -> bool {
        matches!(self, Type::Struct(_))
    }

    /// Имя структуры, если тип — структура.
    pub fn struct_name(&self) -> Option<&str> {
        match self {
            Type::Struct(name) => Some(name.as_str()),
            _ => None,
        }
    }

    /// Числовой ли тип (целые и float).
    pub fn is_numeric(&self) -> bool {
        matches!(
            self,
            Type::Num
                | Type::U64
                | Type::U8
                | Type::I8
                | Type::U16
                | Type::U32
                | Type::I32
                | Type::Usize
                | Type::Float
        )
    }

    /// Дробный ли тип.
    pub fn is_float(&self) -> bool {
        matches!(self, Type::Float)
    }

    /// Целый ли тип (num, u8, u16, i32).
    pub fn is_integer(&self) -> bool {
        matches!(
            self,
            Type::Num
                | Type::U64
                | Type::U8
                | Type::I8
                | Type::U16
                | Type::U32
                | Type::I32
                | Type::Usize
        )
    }

    /// Размер одного элемента в байтах — для ptr<T>.
    pub fn element_size(&self) -> u64 {
        match self {
            Type::U8 | Type::I8 => 1,
            Type::U16 => 2,
            Type::U32 | Type::I32 => 4,
            _ => 8,
        }
    }

    /// Тип, к которому приводится арифметика двух числовых операндов.
    ///
    /// num и float смешиваются: результат всегда float.
    pub fn numeric_result(&self, other: &Type) -> Type {
        if self.is_float() || other.is_float() {
            return Type::Float;
        }
        if self == other {
            return self.clone();
        }
        Type::Num
    }

    /// Можно ли сравнивать значения этих типов.
    pub fn comparable_with(&self, other: &Type) -> bool {
        if self.is_numeric() && other.is_numeric() {
            return true;
        }
        matches!(
            (self, other),
            (Type::Str, Type::Str)
                | (Type::Bool, Type::Bool)
                | (Type::None, Type::None)
                | (Type::Ptr, Type::Ptr)
        ) || matches!((self, other), (Type::Enum(left), Type::Enum(right)) if left == right)
            || matches!(
            (self, other),
            (Type::List(left), Type::List(right)) | (Type::Dict(left), Type::Dict(right))
                if left == right
        )
    }

    /// Можно ли упорядочивать значения этих типов (<, >, <=, >=).
    pub fn ordered_with(&self, other: &Type) -> bool {
        (self.is_numeric() && other.is_numeric()) || (*self == Type::Str && *other == Type::Str)
    }

    /// Тип элемента списка или значение словаря.
    pub fn element(&self) -> Option<&Type> {
        match self {
            Type::List(element) | Type::Dict(element) => Some(element),
            _ => None,
        }
    }

    /// Является ли тип контейнером (списком или словарём).
    pub fn is_container(&self) -> bool {
        matches!(self, Type::List(_) | Type::Dict(_))
    }

    /// Владеет ли значение этого типа памятью (строки, списки, словари).
    pub fn is_reference(&self) -> bool {
        matches!(self, Type::Str | Type::List(_) | Type::Dict(_))
    }

    /// Является ли тип указателем (байтовым или типизированным).
    pub fn is_pointer(&self) -> bool {
        matches!(self, Type::Ptr | Type::PtrOf(_))
    }

    /// Тип элемента типизированного указателя.
    pub fn pointee(&self) -> Option<&Type> {
        match self {
            Type::PtrOf(element) => Some(element),
            _ => None,
        }
    }

    /// Допустим ли этот тип как элемент списка или значение словаря.
    pub fn is_scalar_element(&self) -> bool {
        matches!(
            self,
            Type::Num | Type::U8 | Type::U16 | Type::I32 | Type::Float | Type::Str | Type::Bool | Type::None
        )
    }
}

/// Тип по ключевому слову языка (без контейнеров с параметрами).
pub fn from_keyword(word: &str) -> Option<Type> {
    match word {
        "num" => Some(Type::Num),
        "u64" => Some(Type::U64),
        "u8" => Some(Type::U8),
        "i8" => Some(Type::I8),
        "u16" => Some(Type::U16),
        "u32" => Some(Type::U32),
        "i32" => Some(Type::I32),
        "usize" => Some(Type::Usize),
        "float" => Some(Type::Float),
        "str" => Some(Type::Str),
        "bool" => Some(Type::Bool),
        "none" => Some(Type::None),
        "ptr" => Some(Type::Ptr),
        "void" => Some(Type::Void),
        _ => None,
    }
}

/// Является ли ключевое слово именем типа (без `void`).
pub fn is_type_keyword(word: &str) -> bool {
    matches!(
        word,
        "num" | "u64" | "u8" | "i8" | "u16" | "u32" | "i32" | "usize" | "float" | "str" | "bool" | "none" | "ptr" | "list" | "dict" | "fn"
    )
}

/// Является ли ключевое слово именем контейнера с параметром типа.
pub fn is_container_keyword(word: &str) -> bool {
    matches!(word, "list" | "dict")
}
