
# apl-source:1
# مثال 702695 — قائمة: نفلتر غير الصفرية، نحوّل بـتقييد من فوق عند 5، ونطلع عدد الزوجي (نسخة بقيم مختلفة)
# apl-source:2
# filter nonzero, map capk, reduce evens
# apl-source:3
# Demonstrates: تصفية وتحويل وتجميع القوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/070/702695-list-nonzero-capk-evens.apl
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
    if x != 0:
      # apl-source:22
      r.append(min(x, 5))
  # apl-source:23
  return len([y for y in r if y % 2 == 0])
# apl-source:24
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:25
تأكد_يساوي(ف([24, -5, 29]), 0, "حالة 2")
# apl-source:26
تأكد_يساوي(ف([4, 7, -7, 14, 28, 29, 4]), 2, "حالة 3")
# apl-source:27
تأكد_يساوي(ف([27, 9, 6, 4, 0]), 1, "حالة 4")
# apl-source:28
تأكد_يساوي(ف([25, 12, -4, 6, 24, 10, 1, 25, 29]), 1, "حالة 5")
# apl-source:29
