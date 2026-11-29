
# apl-source:1
# مثال 637964 — قائمة: نفلتر اللي مش من مضاعفات 9، نحوّل بـالعدد زائد مربعه، نفلتر الناتج الأصغر من 9، ونطلع الترتيب التصاعدي (نسخة بقيم مختلفة)
# apl-source:2
# filter notmult, map sqsum, filter result ltk, reduce asc
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/063/637964-list2-notmult-sqsum-ltk-asc.apl
# apl-source:6

# apl-source:7
# نفلتر العنصر ونحوّله
# apl-source:8
# نفلتر الناتج ونجمعه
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
    if x % 9 != 0:
      # apl-source:22
      y = x + x * x
      # apl-source:23
      if y < 9:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r)
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([-1]), [0], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([5, 1, -2, 8, 19, 9]), [2, 2], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-4, 24, 13, 25, -9, 10, -7, 12]), [], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([-4, -6, 4, 1, 24, 5]), [2], "حالة 5")
# apl-source:31
