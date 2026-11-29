
# apl-source:1
# مثال 707909 — قائمة: نفلتر اللي خارج المدى من -6 إلى 6، نحوّل بـالضعف، ونطلع عدد الموجب (نسخة بقيم مختلفة)
# apl-source:2
# filter outside, map double, reduce countpos
# apl-source:3
# Demonstrates: تصفية وتحويل وتجميع القوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/070/707909-list-outside-double-countpos.apl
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
    if x > 6 or x < -6:
      # apl-source:22
      r.append(x * 2)
  # apl-source:23
  return len([y for y in r if y > 0])
# apl-source:24
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:25
تأكد_يساوي(ف([-2, 14]), 1, "حالة 2")
# apl-source:26
تأكد_يساوي(ف([19, 8, -8, 23]), 3, "حالة 3")
# apl-source:27
تأكد_يساوي(ف([-5, -3, 7, 5, 7]), 2, "حالة 4")
# apl-source:28
تأكد_يساوي(ف([5, 2, -1, -3, -8, 4, 3, 2]), 0, "حالة 5")
# apl-source:29
