target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?constant@@YAXXZ"() {
L0:
  call void asm sideeffect "", "*m,~{dirflag},~{fpsr},~{flags}"(ptr elementtype([4 x i8]) @"?D@@3HB")
  ret void
}

define dso_local void @"?alternatives@@YAXAEAUS@@@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  call void asm sideeffect "", "=*m,*m,~{memory},~{dirflag},~{fpsr},~{flags}"(ptr elementtype([4 x i8]) %t0, ptr elementtype([4 x i8]) %t0)
  ret void
}

define dso_local void @"?of_a_class@@YAXXZ"() {
L0:
  %v21 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr %v21)
  call void asm sideeffect "", "=*m,*m,~{dirflag},~{fpsr},~{flags}"(ptr elementtype([4 x i8]) %v21, ptr elementtype([4 x i8]) %v21)
  call void @"??1S@@QEAA@XZ"(ptr %v21)
  ret void
}

define dso_local void @"?offsettable@@YAXAEAH@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  call void asm sideeffect "", "r,i,~{dirflag},~{fpsr},~{flags}"(ptr %t0, i64 4)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca [4 x i8], align 4
  store i32 3, ptr %v25, align 4
  %t0 = call ptr @"??0S@@QEAA@XZ"(ptr %v26)
  call void @"?constant@@YAXXZ"()
  call void @"?alternatives@@YAXAEAUS@@@Z"(ptr %v26)
  call void @"?of_a_class@@YAXXZ"()
  call void @"?offsettable@@YAXAEAH@Z"(ptr %v25)
  %t1 = load i32, ptr %v25, align 4
  %t2 = load i32, ptr %v26, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = add nsw i32 %t3, 513
  call void @"??1S@@QEAA@XZ"(ptr %v26)
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

@"?D@@3HB" = internal constant [4 x i8] c"\01\02\00\00", align 4

