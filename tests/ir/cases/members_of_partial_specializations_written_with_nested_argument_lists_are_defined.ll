target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca [2 x i8], align 2
  %v52 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$Handle@FX@Storage@@QEAA@XZ"(ptr %v51)
  %t1 = call ptr @"??0?$Handle@HX@Storage@@QEAA@XZ"(ptr %v52)
  %t2 = call zeroext i1 @"?IsValid@?$Handle@FX@Storage@@QEBA_NXZ"(ptr %v51)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call i16 @"?Get@?$Handle@FX@Storage@@QEBAFXZ"(ptr %v51)
  %t4 = sext i16 %t3 to i32
  %t5 = icmp eq i32 %t4, 3
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = call i32 @"?Get@?$Handle@HX@Storage@@QEBAHXZ"(ptr %v52)
  %t8 = icmp eq i32 %t7, 3
  br label %L4
L4:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L3 ]
  br i1 %t9, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t10 = phi i32 [ 0, %L5 ], [ 1, %L6 ]
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$Handle@FX@Storage@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i32 3 to i16
  store i16 %t2, ptr %t1, align 2
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Handle@FX@Storage@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$Handle@HX@Storage@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Handle@HX@Storage@@QEAA@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsValid@?$Handle@FX@Storage@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  ret i1 %t3
}

$"?IsValid@?$Handle@FX@Storage@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i16 @"?Get@?$Handle@FX@Storage@@QEBAFXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  ret i16 %t1
}

$"?Get@?$Handle@FX@Storage@@QEBAFXZ" = comdat any

define weak_odr dso_local dllexport i32 @"?Get@?$Handle@HX@Storage@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Get@?$Handle@HX@Storage@@QEBAHXZ" = comdat any

define weak_odr dso_local dllexport zeroext i1 @"?IsValid@?$Handle@HX@Storage@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, 0
  ret i1 %t2
}

$"?IsValid@?$Handle@HX@Storage@@QEBA_NXZ" = comdat any

define weak_odr dso_local dllexport zeroext i1 @"?IsValid@?$Handle@NX@Storage@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = sitofp i32 0 to double
  %t3 = fcmp une double %t1, %t2
  ret i1 %t3
}

$"?IsValid@?$Handle@NX@Storage@@QEBA_NXZ" = comdat any

