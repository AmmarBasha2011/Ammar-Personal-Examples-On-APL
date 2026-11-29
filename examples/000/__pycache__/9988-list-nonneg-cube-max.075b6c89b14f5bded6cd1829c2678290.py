
# apl-source:1
# مثال 9988 — قائمة: نفلتر غير السالبة، نحوّل بـالتكعيب، ونطلع أكبر قيمة (صفر لو فاضية)
# apl-source:2
# filter nonneg, map cube, reduce max
# apl-source:3
# Demonstrates: تصفية وتحويل وتجميع القوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/000/9988-list-nonneg-cube-max.apl
# apl-source:6

# apl-source:7
# نمرر كل عنصر على شرط الفلترة
# apl-source:8
# نحوّل اللي نجح ونجمع النتيجة
# apl-source:9

# apl-source:10
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:11
  if فعلي != متوقع:
    # apl-source:12
    print("فشل:", اسم)
    # apl-source:13
    print("  متوقع:", متوقع)
    # apl-source:14
    print("  فعلي:", فعلي)
    # apl-source:15
    قياسي_نظام_اخرج(1)
  # apl-source:16
  print("ناجح:", اسم)
# apl-source:17

# apl-source:18
def ف(a):
  # apl-source:19
  r = []
  # apl-source:20
  for x in a:
    # apl-source:21
    if x >= 0:
      # apl-source:22
      r.append(x * x * x)
  # apl-source:23
  if len(r) == 0:
    # apl-source:24
    return 0
  # apl-source:25
  return max(r)
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([23, 22, 17]), 12167, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([2, 10, 12, 13, -8, 27]), 19683, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-7, 21, 16, -2, 26, 23]), 17576, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([24, 11, -9, 23, 10, 17]), 13824, "حالة 5")
# apl-source:31
