//! Синтаксическое дерево KOR.

use crate::types::Type;

/// Программа — объявления структур, функций, импорты и директива кодировки.
#[derive(Debug, Clone)]
pub struct Program {
    pub functions: Vec<FuncDecl>,
    /// Объявления `struct Имя { тип:поле ... }` верхнего уровня.
    pub structs: Vec<StructDecl>,
    pub imports: Vec<Import>,
    /// Объявления `enum Имя { Вариант ... }`.
    pub enums: Vec<EnumDecl>,
    /// `set_encoding := utf-8` — сейчас поддерживается только UTF-8.
    pub encoding: Option<String>,
    /// `level_mem := auto | manual` — обязательная директива первого файла.
    /// `auto` — строки и контейнеры освобождаются счётчиком ссылок,
    /// `manual` — автоматическое освобождение выключено, память живёт до конца.
    pub mem_level: Option<String>,
}

/// Объявление перечисления: `enum Color { Red Green Blue }`.
#[derive(Debug, Clone)]
pub struct EnumDecl {
    pub name: String,
    /// Варианты в порядке объявления; значение варианта — его индекс.
    pub variants: Vec<String>,
    pub line: usize,
}

/// Объявление структуры: `struct Point { num:x num:y }`.
#[derive(Debug, Clone)]
pub struct StructDecl {
    pub name: String,
    /// Поля в порядке объявления: `(имя, тип)`.
    pub fields: Vec<(String, Type)>,
    pub line: usize,
}

/// `add: "файл.kor"` — подключить другой файл программы.
#[derive(Debug, Clone)]
pub struct Import {
    /// Путь из `add:`: либо строка, либо имя (тогда добавляется `.kor`).
    pub path: String,
    pub line: usize,
}

/// Объявление функции.
#[derive(Debug, Clone)]
pub struct FuncDecl {
    pub name: String,
    pub params: Vec<Param>,
    pub return_type: Type,
    pub body: Block,
    pub line: usize,
}

/// Параметр функции с обязательным типом.
#[derive(Debug, Clone)]
pub struct Param {
    pub name: String,
    pub ty: Type,
    pub line: usize,
}

/// Блок утверждений.
#[derive(Debug, Clone)]
pub struct Block {
    pub statements: Vec<Stmt>,
    pub line: usize,
}

/// Утверждение.
#[derive(Debug, Clone)]
pub enum Stmt {
    /// `num:age = 18` или `const num:age = 18`
    VarDecl {
        ty: Type,
        name: String,
        value: Expr,
        /// `const` — значение нельзя менять после объявления.
        constant: bool,
        line: usize,
    },
    /// `age = 19`
    Assign {
        name: String,
        value: Expr,
        line: usize,
    },
    /// `data[0] = 25`
    IndexAssign {
        name: String,
        index: Expr,
        value: Expr,
        line: usize,
    },
    /// `p.x = 25` — запись поля структуры.
    FieldAssign {
        name: String,
        field: String,
        value: Expr,
        line: usize,
    },
    /// `if ... { } elif ... { } else { }`
    If {
        branches: Vec<(Expr, Block)>,
        else_block: Option<Block>,
        line: usize,
    },
    /// `while ... { }`, возможно с меткой: `outer: while ... { }`
    While {
        condition: Expr,
        body: Block,
        label: Option<String>,
        line: usize,
    },
    /// `for item in items { }`
    For {
        var: String,
        iterable: Box<Expr>,
        body: Block,
        label: Option<String>,
        line: usize,
    },
    /// `for i in 0..n { }` / `for i in 0..n step k { }`
    ForRange {
        var: String,
        start: Box<Expr>,
        end: Box<Expr>,
        /// `step k`: шаг цикла, по умолчанию 1.
        step: Option<Box<Expr>>,
        body: Block,
        label: Option<String>,
        line: usize,
    },
    /// `break` — выйти из ближайшего цикла; `break метка` — из цикла с меткой.
    Break {
        label: Option<String>,
        line: usize,
    },
    /// `continue` — к следующей итерации; `continue метка` — для цикла с меткой.
    Continue {
        label: Option<String>,
        line: usize,
    },
    /// `return значение`
    Return {
        value: Option<Expr>,
        line: usize,
    },
    /// `print(...)`
    Print {
        args: Vec<Expr>,
        line: usize,
    },
    /// `try { } except { }` / `except (e) { }`
    Try {
        body: Block,
        except_body: Block,
        /// `except (e)` — переменная с текстом пойманной ошибки.
        except_name: Option<String>,
        line: usize,
    },
    /// `do { } while условие`
    DoWhile {
        body: Block,
        condition: Expr,
        label: Option<String>,
        line: usize,
    },
    /// `switch x { case 1 { } default { } }` — без провалов.
    Switch {
        value: Expr,
        cases: Vec<(Expr, Block)>,
        default: Option<Block>,
        line: usize,
    },
    /// `free data`
    Free {
        name: String,
        line: usize,
    },
    /// Выражение, результат которого не используется.
    ExprStmt {
        expr: Expr,
        line: usize,
    },
}

impl Stmt {
    pub fn line(&self) -> usize {
        match self {
            Stmt::VarDecl { line, .. }
            | Stmt::Assign { line, .. }
            | Stmt::IndexAssign { line, .. }
            | Stmt::FieldAssign { line, .. }
            | Stmt::If { line, .. }
            | Stmt::While { line, .. }
            | Stmt::For { line, .. }
            | Stmt::ForRange { line, .. }
            | Stmt::Break { line, .. }
            | Stmt::Continue { line, .. }
            | Stmt::Return { line, .. }
            | Stmt::Print { line, .. }
            | Stmt::Try { line, .. }
            | Stmt::DoWhile { line, .. }
            | Stmt::Switch { line, .. }
            | Stmt::Free { line, .. }
            | Stmt::ExprStmt { line, .. } => *line,
        }
    }
}

/// Выражение.
#[derive(Debug, Clone)]
pub enum Expr {
    Num {
        value: i64,
        /// Единица измерения, если число записано как `4KB`.
        unit: Option<String>,
        line: usize,
    },
    Float {
        value: f64,
        line: usize,
    },
    Str {
        value: String,
        line: usize,
    },
    Bool {
        value: bool,
        line: usize,
    },
    NoneLit {
        line: usize,
    },
    Var {
        name: String,
        line: usize,
    },
    Binary {
        op: BinOp,
        left: Box<Expr>,
        right: Box<Expr>,
        line: usize,
    },
    Unary {
        op: UnOp,
        operand: Box<Expr>,
        line: usize,
    },
    /// Вызов пользовательской функции.
    Call {
        name: String,
        args: Vec<Expr>,
        line: usize,
    },
    /// `alloc(128)` — блок байтов, `alloc<num>(1024)` — массив чисел.
    Alloc {
        size: Box<Expr>,
        unit: Option<String>,
        /// Тип элемента: `None` — байтовый блок `ptr`, `Some(T)` — `ptr<T>`.
        element: Option<Type>,
        line: usize,
    },
    /// `data[0]` — чтение байта по указателю.
    Index {
        name: String,
        index: Box<Expr>,
        line: usize,
    },
    /// `in` — ввод значения с клавиатуры.
    Input {
        line: usize,
    },
    /// `list<num>()` — пустой список, `list<num>(64)` — с запасом памяти.
    ListNew {
        element: Box<Type>,
        /// Сколько элементов памяти выделить сразу (необязательно).
        capacity: Option<Box<Expr>>,
        line: usize,
    },
    /// `dict(num)` — пустой словарь со значениями типа num.
    DictNew {
        value: Box<Type>,
        line: usize,
    },
    /// `items.append(1)` — вызов метода контейнера.
    MethodCall {
        receiver: Box<Expr>,
        method: String,
        args: Vec<Expr>,
        line: usize,
    },
    /// `p.x` — чтение поля структуры.
    Field {
        object: Box<Expr>,
        field: String,
        line: usize,
    },
    /// `Point(1, 2)` — конструктор структуры.
    StructNew {
        name: String,
        args: Vec<Expr>,
        line: usize,
    },
    /// `lambda(num:x) -> num { ... }` — функция без захвата.
    Lambda {
        params: Vec<Param>,
        return_type: Type,
        body: Block,
        line: usize,
    },
    /// `условие ? так : иначе`
    Ternary {
        condition: Box<Expr>,
        then_branch: Box<Expr>,
        else_branch: Box<Expr>,
        line: usize,
    },
}

impl Expr {
    pub fn line(&self) -> usize {
        match self {
            Expr::Num { line, .. }
            | Expr::Float { line, .. }
            | Expr::Str { line, .. }
            | Expr::Bool { line, .. }
            | Expr::NoneLit { line }
            | Expr::Var { line, .. }
            | Expr::Binary { line, .. }
            | Expr::Unary { line, .. }
            | Expr::Call { line, .. }
            | Expr::Alloc { line, .. }
            | Expr::Index { line, .. }
            | Expr::ListNew { line, .. }
            | Expr::DictNew { line, .. }
            | Expr::MethodCall { line, .. }
            | Expr::Field { line, .. }
            | Expr::StructNew { line, .. }
            | Expr::Lambda { line, .. }
            | Expr::Ternary { line, .. }
            | Expr::Input { line } => *line,
        }
    }
}

/// Бинарные операторы.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum BinOp {
    Add,
    Sub,
    Mul,
    Div,
    IDiv,
    Mod,
    /// `<<` — сдвиг влево.
    Shl,
    /// `>>` — сдвиг вправо со знаком (старшие биты копируют знак).
    Shr,
    /// `>>>` — сдвиг вправо без знака (старшие биты нули).
    UShr,
    /// `&` — побитовое И.
    BitAnd,
    /// `|` — побитовое ИЛИ.
    BitOr,
    /// `^` — побитовое исключающее ИЛИ.
    BitXor,
    Eq,
    Ne,
    Lt,
    Le,
    Gt,
    Ge,
    And,
    Or,
}

/// Унарные операторы.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum UnOp {
    Neg,
    Pos,
    Not,
    /// `~` — побитовое отрицание.
    BitNot,
}
