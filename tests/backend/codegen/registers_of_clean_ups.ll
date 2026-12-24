; not interpreted: it throws
; What a clean-up reads in one block and uses in the next stays in a register that calls change: no register has to be
; saved for it, and it needs no place in the frame. (`mov rax, [rbp + n]; mov [rbp + m], rax`.)
; bytes 2: 4885c97405e8
; bytes 0: 4885c07408
target triple = "x86_64-pc-windows-msvc19.33.0"

%rtti.TypeDescriptor2 = type { ptr, ptr, [3 x i8] }
%eh.CatchableType = type { i32, i32, i32, i32, i32, i32, i32 }
%eh.CatchableTypeArray.1 = type { i32, [1 x i32] }
%eh.ThrowInfo = type { i32, i32, i32, i32 }
$"??_R0H@8" = comdat any
$"_CT??_R0H@84" = comdat any
$_CTA1H = comdat any
$_TI1H = comdat any

@"??_7type_info@@6B@" = external constant ptr
@"??_R0H@8" = linkonce_odr global %rtti.TypeDescriptor2 { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat($"??_R0H@8")
@__ImageBase = external dso_local constant i8
@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant %eh.CatchableType { i32 1, i32 trunc (i64 sub (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 4294967295, i32 0, i32 4, i32 0 }, section ".xdata", comdat($"_CT??_R0H@84")
@_CTA1H = linkonce_odr unnamed_addr constant %eh.CatchableTypeArray.1 { i32 1, [1 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat($_CTA1H)
@_TI1H = linkonce_odr unnamed_addr constant %eh.ThrowInfo { i32 0, i32 0, i32 0, i32 trunc (i64 sub (i64 ptrtoint (ptr @_CTA1H to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat($_TI1H)
@freed = global i32 0

define void @stop(i32 %n) noinline {
  %x = alloca i32, align 4
  store i32 %n, ptr %x, align 4
  call void @_CxxThrowException(ptr %x, ptr @_TI1H) noreturn
  unreachable
}
define void @give_back(ptr %p) noinline {
  %n = load i32, ptr %p, align 4
  %was = load i32, ptr @freed, align 4
  %by = mul i32 %was, 10
  %is = add i32 %by, %n
  store i32 %is, ptr @freed, align 4
  ret void
}
define void @take(ptr %to, ptr %what) noinline {
  store ptr %what, ptr %to, align 8
  ret void
}
define void @owners(ptr %one, ptr %two, i32 %n) noinline personality ptr @__CxxFrameHandler3 {
  %s = alloca ptr, align 8
  %t = alloca ptr, align 8
  call void @take(ptr %s, ptr %one)
  call void @take(ptr %t, ptr %two)
  invoke void @stop(i32 %n) to label %ok unwind label %pad_t
ok:
  ret void
pad_t:
  %q = cleanuppad within none []
  %u = load ptr, ptr %t, align 8
  %d = icmp eq ptr %u, null
  br i1 %d, label %z2, label %y2
y2:
  call void @give_back(ptr %u) nounwind [ "funclet"(token %q) ]
  br label %z2
z2:
  cleanupret from %q unwind label %pad_s
pad_s:
  %p = cleanuppad within none []
  %v = load ptr, ptr %s, align 8
  %c = icmp eq ptr %v, null
  br i1 %c, label %z, label %y
y:
  call void @give_back(ptr %v) nounwind [ "funclet"(token %p) ]
  br label %z
z:
  cleanupret from %p unwind to caller
}
define i32 @caught(ptr %one, ptr %two, i32 %n) noinline personality ptr @__CxxFrameHandler3 {
  %e = alloca i32, align 4
  invoke void @owners(ptr %one, ptr %two, i32 %n) to label %out unwind label %switch
switch:
  %w = catchswitch within none [label %catch] unwind to caller
catch:
  %h = catchpad within %w [ptr @"??_R0H@8", i32 0, ptr %e]
  %x = load i32, ptr %e, align 4
  %c = icmp slt i32 %x, 5
  br i1 %c, label %low, label %high
low:
  %y = add i32 %x, 100
  br label %back
high:
  %y2 = mul i32 %x, 3
  br label %back
back:
  %r = phi i32 [ %y, %low ], [ %y2, %high ]
  catchret from %h to label %out
out:
  %is = phi i32 [ 0, %0 ], [ %r, %back ]
  ret i32 %is
}
define i32 @main() {
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  store i32 3, ptr %a, align 4
  store i32 4, ptr %b, align 4
  %r1 = call i32 @caught(ptr %a, ptr %b, i32 2)
  %f1 = load i32, ptr @freed, align 4
  %r2 = call i32 @caught(ptr null, ptr %a, i32 7)
  %f2 = load i32, ptr @freed, align 4
  %d1 = xor i32 %r1, 102
  %d2 = xor i32 %f1, 43
  %d3 = xor i32 %r2, 21
  %d4 = xor i32 %f2, 433
  %o1 = or i32 %d1, %d2
  %o2 = or i32 %d3, %d4
  %o = or i32 %o1, %o2
  %z = icmp ne i32 %o, 0
  %r = zext i1 %z to i32
  ret i32 %r
}
declare void @_CxxThrowException(ptr, ptr)
declare i32 @__CxxFrameHandler3(...)
