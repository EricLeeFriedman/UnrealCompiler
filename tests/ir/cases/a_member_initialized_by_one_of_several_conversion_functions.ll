target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?InvalidKey@@3UFKey@@B" = comdat any

@"?InvalidKey@@3UFKey@@B" = linkonce_odr dso_local constant [2 x i8] c"\FF\FF", comdat, align 2

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v32 = alloca [8 x i8], align 4
  %v33 = alloca i32, align 4
  %t0 = call ptr @"??0Sel@@QEAA@XZ"(ptr %v32)
  %t1 = call i32 @"??BFKey@@QEBAHXZ"(ptr @"?InvalidKey@@3UFKey@@B")
  store i32 %t1, ptr %v33, align 4
  call void @"?Reset@Sel@@QEAAXXZ"(ptr %v32)
  %t2 = load i32, ptr %v32, align 4
  %t3 = load i32, ptr %v33, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0Sel@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"??BFKey@@QEBAHXZ"(ptr @"?InvalidKey@@3UFKey@@B")
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = zext i1 false to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Sel@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BFKey@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = zext i16 %t1 to i32
  ret i32 %t2
}

$"??BFKey@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?Reset@Sel@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"??BFKey@@QEBAHXZ"(ptr @"?InvalidKey@@3UFKey@@B")
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?Reset@Sel@@QEAAXXZ" = comdat any

