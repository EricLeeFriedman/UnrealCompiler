target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  ret i32 3
}

define linkonce_odr dso_local ptr @"??$?0N@?$Ct@H@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0N@?$Ct@H@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?BD@?$Ct@H@@QEAAPEADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??$?BD@?$Ct@H@@QEAAPEADXZ" = comdat any

; not generated: ?m@?$Ct@H@@QEAA@ZZ: a call with no type
;   at main.cpp(2)

; not generated: ?waits@@YAHXZ: a call of a closure of a lambda written elsewhere
;   at main.cpp(3)

declare dso_local i32 @"?waits@@YAHXZ"()

declare dso_local void @"?m@?$Ct@H@@QEAA@ZZ"(ptr, ptr sret([8 x i8]) align 8, ...)

