target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?G0@@YAHXZ"() {
L0:
  %v119 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$FlatTuple@II@@QEAA@II@Z"(ptr %v119, i32 1, i32 2)
  %t1 = call ptr @"??$Get@$00@?$FlatTuple@II@@QEAAAEAIXZ"(ptr %v119)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?G1@@YAHXZ"() {
L0:
  %v121 = alloca [8 x i8], align 4
  call void @"??$Values@II@@YA?AV?$ValueArray@II@@II@Z"(ptr sret([8 x i8]) align 4 %v121, i32 1, i32 2)
  %t0 = call i32 @"?sum@?$ValueArray@II@@QEBAHXZ"(ptr %v121)
  ret i32 %t0
}

define dso_local i32 @"?K1@@YAHXZ"() {
L0:
  %v155 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v155, i8 0, i64 12, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v155, i64 4
  %t1 = trunc i64 12 to i32
  ret i32 %t1
}

define dso_local i32 @"?K2@@YAHXZ"() {
L0:
  %v157 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v157, i8 0, i64 12, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v157, i64 4
  %t1 = trunc i64 12 to i32
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?G0@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 1000
  %t2 = call i32 @"?G1@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?K1@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?K2@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0?$FlatTuple@II@@QEAA@II@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v160 = alloca i32, align 4
  %v161 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v160, align 4
  store i32 %a1, ptr %v161, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$move@I@std@@YA$$QEAIAEAI@Z"(ptr %v160)
  %t2 = load i32, ptr %t1, align 4
  %t3 = call ptr @"??$move@I@std@@YA$$QEAIAEAI@Z"(ptr %v161)
  %t4 = load i32, ptr %t3, align 4
  %t5 = call ptr @"??0?$FlatTupleBase@V?$FlatTuple@II@@U?$IndexSequence@$0A@$00@@@@QEAA@II@Z"(ptr %t0, i32 %t2, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$FlatTuple@II@@QEAA@II@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$00@?$FlatTuple@II@@QEAAAEAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = select i1 %t1, ptr null, ptr %t2
  ret ptr %t3
}

$"??$Get@$00@?$FlatTuple@II@@QEAAAEAIXZ" = comdat any

define linkonce_odr dso_local void @"??$Values@II@@YA?AV?$ValueArray@II@@II@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0, i32 %a1) comdat {
L0:
  %v160 = alloca i32, align 4
  %v161 = alloca i32, align 4
  store i32 %a0, ptr %v160, align 4
  store i32 %a1, ptr %v161, align 4
  %t0 = call ptr @"??$move@I@std@@YA$$QEAIAEAI@Z"(ptr %v160)
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??$move@I@std@@YA$$QEAIAEAI@Z"(ptr %v161)
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??0?$ValueArray@II@@QEAA@II@Z"(ptr %ret, i32 %t1, i32 %t3)
  ret void
}

$"??$Values@II@@YA?AV?$ValueArray@II@@II@Z" = comdat any

define linkonce_odr dso_local i32 @"?sum@?$ValueArray@II@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$Get@$0A@@?$FlatTuple@II@@QEBAAEBIXZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = call ptr @"??$Get@$00@?$FlatTuple@II@@QEBAAEBIXZ"(ptr %t3)
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?sum@?$ValueArray@II@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$move@I@std@@YA$$QEAIAEAI@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  ret ptr %t0
}

$"??$move@I@std@@YA$$QEAIAEAI@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$FlatTupleBase@V?$FlatTuple@II@@U?$IndexSequence@$0A@$00@@@@QEAA@II@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v160 = alloca i32, align 4
  %v161 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v160, align 4
  store i32 %a1, ptr %v161, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??$move@I@std@@YA$$QEAIAEAI@Z"(ptr %v160)
  %t2 = load i32, ptr %t1, align 4
  %t3 = call ptr @"??0?$FlatTupleElemBase@V?$FlatTuple@II@@$0A@@@QEAA@I@Z"(ptr %t0, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %t0, i64 4
  %t5 = call ptr @"??$move@I@std@@YA$$QEAIAEAI@Z"(ptr %v161)
  %t6 = load i32, ptr %t5, align 4
  %t7 = call ptr @"??0?$FlatTupleElemBase@V?$FlatTuple@II@@$00@@QEAA@I@Z"(ptr %t4, i32 %t6)
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0?$FlatTupleBase@V?$FlatTuple@II@@U?$IndexSequence@$0A@$00@@@@QEAA@II@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$ValueArray@II@@QEAA@II@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v160 = alloca i32, align 4
  %v161 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v160, align 4
  store i32 %a1, ptr %v161, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??$move@I@std@@YA$$QEAIAEAI@Z"(ptr %v160)
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??$move@I@std@@YA$$QEAIAEAI@Z"(ptr %v161)
  %t5 = load i32, ptr %t4, align 4
  %t6 = call ptr @"??0?$FlatTuple@II@@QEAA@II@Z"(ptr %t1, i32 %t3, i32 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$ValueArray@II@@QEAA@II@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$0A@@?$FlatTuple@II@@QEBAAEBIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??$Get@$0A@@?$FlatTuple@II@@QEBAAEBIXZ" = comdat any

define linkonce_odr dso_local ptr @"??$Get@$00@?$FlatTuple@II@@QEBAAEBIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = select i1 %t1, ptr null, ptr %t2
  ret ptr %t3
}

$"??$Get@$00@?$FlatTuple@II@@QEBAAEBIXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$FlatTupleElemBase@V?$FlatTuple@II@@$0A@@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??$move@I@std@@YA$$QEAIAEAI@Z"(ptr %v77)
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$FlatTupleElemBase@V?$FlatTuple@II@@$0A@@@QEAA@I@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$FlatTupleElemBase@V?$FlatTuple@II@@$00@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v77, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??$move@I@std@@YA$$QEAIAEAI@Z"(ptr %v77)
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$FlatTupleElemBase@V?$FlatTuple@II@@$00@@QEAA@I@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

