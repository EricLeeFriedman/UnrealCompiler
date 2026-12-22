; Variables in sections that `#pragma clang section` chose. (objects_test.py checks which sections.)
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@zero = global i32 0, align 4 #0
@data = global i32 30, align 4 #0
@constant = constant i32 12, align 4 #0
@address = constant ptr @data, align 8 #0

define i32 @main() {
  store volatile i32 -42, ptr @zero
  %p = load volatile ptr, ptr @address
  %a = load i32, ptr %p
  %b = load volatile i32, ptr @constant
  %c = load volatile i32, ptr @zero
  %d = add i32 %a, %b
  %e = add i32 %d, %c
  ret i32 %e
}

attributes #0 = { "bss-section"="chosen.b" "data-section"="chosen.d" "relro-section"="chosen.q" "rodata-section"="chosen.r" }
