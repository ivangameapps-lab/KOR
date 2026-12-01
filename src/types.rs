//! Типы данных языка KOR.
//!
//! Базовые типы не параметризованы, а контейнеры — да:
//!
//! - `list<T>` — список элементов одного типа;
//! - `dict<str, T>` — словарь: ключи всегда строки, значения одного типа.

/// Базовые типы KOR.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum Type {
    /// Целое число.
    Num,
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
}

impl Type {
    /// Имя типа в исходном коде KOR.
    pub fn name(&self) -> String {
        match self {
            Type::Num => "num".to_string(),
            Type::Float => "float".to_string(),
            Type::Str => "str".to_string(),
            Type::Bool => "bool".to_string(),
            Type::None => "none".to_string(),
            Type::Ptr => "ptr".to_string(),
            Type::PtrOf(element) => format!("ptr<{}>", element.name()),
            Type::Void => "void".to_string(),
            Type::List(element) => format!("list<{}>", element.name()),
            Type::Dict(value) => format!("dict<str, {}>", value.name()),
        }
    }

    /// Числовой ли тип (num или float).
    pub fn is_numeric(&self) -> bool {
        matches!(self, Type::Num | Type::Float)
    }

    /// Тип, к которому приводится арифметика двух числовых операндов.
    ///
    /// num и float смешиваются: результат всегда float.
    pub fn numeric_result(&self, other: &Type) -> Type {
        if *self == Type::Num && *other == Type::Num {
            Type::Num
        } else {
            Type::Float
        }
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
        ) || matches!(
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
            Type::Num | Type::Float | Type::Str | Type::Bool | Type::None
        )
    }
}

/// Тип по ключевому слову языка (без контейнеров с параметрами).
pub fn from_keyword(word: &str) -> Option<Type> {
    match word {
        "num" => Some(Type::Num),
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
        "num" | "float" | "str" | "bool" | "none" | "ptr" | "list" | "dict"
    )
}

/// Является ли ключевое слово именем контейнера с параметром типа.
pub fn is_container_keyword(word: &str) -> bool {
    matches!(word, "list" | "dict")
}
