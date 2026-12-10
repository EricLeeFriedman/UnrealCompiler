target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [12 x i8], align 4
  %t0 = call ptr @"??0P@@QEAA@H@Z"(ptr %v31, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v31, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v31, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??0P@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v28, align 4
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  call void @"??$Zero@U<unnamed-type-Video>@<unnamed-type-$S1>@P@@@@YAXAEAU<unnamed-type-Video>@<unnamed-type-$S1>@P@@@Z"(ptr %t7)
  br label %L3
L2:
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  call void @"??$Zero@U<unnamed-type-Audio>@<unnamed-type-$S1>@P@@@@YAXAEAU<unnamed-type-Audio>@<unnamed-type-$S1>@P@@@Z"(ptr %t9)
  br label %L3
L3:
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0P@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??$Zero@U<unnamed-type-Video>@<unnamed-type-$S1>@P@@@@YAXAEAU<unnamed-type-Video>@<unnamed-type-$S1>@P@@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  store ptr %t0, ptr %v15, align 8
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v16, align 4
  %t2 = zext i32 %t1 to i64
  %t3 = icmp ult i64 %t2, 8
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v15, align 8
  %t5 = load i32, ptr %v16, align 4
  %t6 = zext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = trunc i32 0 to i8
  store i8 %t8, ptr %t7, align 1
  br label %L3
L3:
  %t9 = load i32, ptr %v16, align 4
  %t10 = add i32 %t9, 1
  store i32 %t10, ptr %v16, align 4
  br label %L1
L4:
  ret void
}

$"??$Zero@U<unnamed-type-Video>@<unnamed-type-$S1>@P@@@@YAXAEAU<unnamed-type-Video>@<unnamed-type-$S1>@P@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Zero@U<unnamed-type-Audio>@<unnamed-type-$S1>@P@@@@YAXAEAU<unnamed-type-Audio>@<unnamed-type-$S1>@P@@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  store ptr %t0, ptr %v15, align 8
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v16, align 4
  %t2 = zext i32 %t1 to i64
  %t3 = icmp ult i64 %t2, 4
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %v15, align 8
  %t5 = load i32, ptr %v16, align 4
  %t6 = zext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = trunc i32 0 to i8
  store i8 %t8, ptr %t7, align 1
  br label %L3
L3:
  %t9 = load i32, ptr %v16, align 4
  %t10 = add i32 %t9, 1
  store i32 %t10, ptr %v16, align 4
  br label %L1
L4:
  ret void
}

$"??$Zero@U<unnamed-type-Audio>@<unnamed-type-$S1>@P@@@@YAXAEAU<unnamed-type-Audio>@<unnamed-type-$S1>@P@@@Z" = comdat any

