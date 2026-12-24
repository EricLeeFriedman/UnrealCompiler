; An address that is taken for a number is another name for its register, so the register is not free before the number has been used:
; not in b5, where %v38 is made between the two and had it, so that the question whether the two stores are far from each other was wrong.
; (What the optimizer made of a loop that stores each element in two places.)
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@from = global [24 x i16] [i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8, i16 9, i16 10, i16 11, i16 12, i16 13, i16 14, i16 15, i16 16, i16 17, i16 18, i16 19, i16 20, i16 21, i16 22, i16 23, i16 24]
@to = global [64 x i16] zeroinitializer

define i64 @twice(ptr %v1, ptr %v2, i32 %v3, i32 %v4) noinline {
b0:
  %v6 = icmp slt i32 %v4, %v3
  br i1 %v6, label %b3, label %b2
b1:
  %v8 = phi i32 [ %v4, %b7 ], [ %v15, %b1 ], [ %v70, %b10 ]
  %v9 = sext i32 %v8 to i64
  %v10 = getelementptr i16, ptr %v2, i64 %v9
  %v11 = load i16, ptr %v10, align 2
  %v12 = getelementptr i16, ptr %v1, i64 %v9
  store i16 %v11, ptr %v12, align 2
  %v14 = load i16, ptr %v10, align 2
  %v15 = add i32 %v8, 1
  %v16 = sext i32 %v15 to i64
  %v17 = getelementptr i16, ptr %v1, i64 %v16
  store i16 %v14, ptr %v17, align 2
  store i16 5, ptr %v10, align 2
  %v20 = icmp slt i32 %v15, %v3
  br i1 %v20, label %b1, label %b2
b2:
  ret i64 0
b3:
  %v23 = sub i32 %v3, %v4
  %v24 = zext i32 %v23 to i64
  %v25 = icmp uge i64 %v24, 8
  br i1 %v25, label %b4, label %b7
b4:
  %v27 = sext i32 %v4 to i64
  %v28 = getelementptr i16, ptr %v1, i64 %v27
  %v29 = ptrtoint ptr %v28 to i64
  %v30 = getelementptr i16, ptr %v2, i64 %v27
  %v31 = ptrtoint ptr %v30 to i64
  %v32 = sub i64 %v29, %v31
  %v33 = add i64 %v32, 15
  %v34 = icmp ugt i64 %v33, 30
  br i1 %v34, label %b5, label %b7
b5:
  %v36 = ptrtoint ptr %v28 to i64
  %v37 = add i32 %v4, 1
  %v38 = sext i32 %v37 to i64
  %v39 = getelementptr i16, ptr %v1, i64 %v38
  %v40 = ptrtoint ptr %v39 to i64
  %v41 = sub i64 %v36, %v40
  %v42 = add i64 %v41, 15
  %v43 = icmp ugt i64 %v42, 30
  br i1 %v43, label %b6, label %b7
b6:
  %v45 = ptrtoint ptr %v39 to i64
  %v46 = ptrtoint ptr %v30 to i64
  %v47 = sub i64 %v45, %v46
  %v48 = add i64 %v47, 15
  %v49 = icmp ugt i64 %v48, 30
  br i1 %v49, label %b8, label %b7
b7:
  br label %b1
b8:
  %v52 = and i64 %v24, -8
  %v53 = add i64 %v38, %v52
  br label %b9
b9:
  %v55 = phi i64 [ %v27, %b8 ], [ %v65, %b9 ]
  %v56 = phi i64 [ %v38, %b8 ], [ %v66, %b9 ]
  %v57 = getelementptr i16, ptr %v2, i64 %v55
  %v58 = load <8 x i16>, ptr %v57, align 2
  %v59 = getelementptr i16, ptr %v1, i64 %v55
  store <8 x i16> %v58, ptr %v59, align 2
  %v61 = load <8 x i16>, ptr %v57, align 2
  %v62 = getelementptr i16, ptr %v1, i64 %v56
  store <8 x i16> %v61, ptr %v62, align 2
  store <8 x i16> <i16 5, i16 5, i16 5, i16 5, i16 5, i16 5, i16 5, i16 5>, ptr %v57, align 2
  %v65 = add i64 %v55, 8
  %v66 = add i64 %v56, 8
  %v67 = icmp ne i64 %v66, %v53
  br i1 %v67, label %b9, label %b10
b10:
  %v69 = trunc i64 %v52 to i32
  %v70 = add i32 %v4, %v69
  %v71 = icmp eq i64 %v52, %v24
  br i1 %v71, label %b11, label %b1
b11:
  br label %b2
}

define i32 @main() {
  %r = call i64 @twice(ptr @to, ptr @from, i32 20, i32 0)
  %fifth = load i16, ptr getelementptr ([64 x i16], ptr @to, i64 0, i64 4)
  %last = load i16, ptr getelementptr ([64 x i16], ptr @to, i64 0, i64 20)
  %fifth.ok = icmp eq i16 %fifth, 5
  %last.ok = icmp eq i16 %last, 20
  %ok = and i1 %fifth.ok, %last.ok
  %code = select i1 %ok, i32 0, i32 1
  ret i32 %code
}
