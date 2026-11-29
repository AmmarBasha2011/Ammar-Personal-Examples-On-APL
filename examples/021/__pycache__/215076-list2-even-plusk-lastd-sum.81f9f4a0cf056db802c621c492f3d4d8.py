
# apl-source:1
# مثال 215076 — قائمة: نفلتر الزوجية، نحوّل بـزائد 4، نفلتر الناتج اللي آخر رقمها 4، ونطلع المجموع (نسخة بقيم مختلفة)
# apl-source:2
# filter even, map plusk, filter result lastd, reduce sum
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/021/215076-list2-even-plusk-lastd-sum.apl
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
    if x % 2 == 0:
      # apl-source:22
      y = x + 4
      # apl-source:23
      if abs(y) % 10 == 4:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sum(r)
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([27, -7]), 0, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([-6, 29, -9, -8, 8, 24]), -4, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([18, 20, 21, 14, 13]), 24, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([21, 11, 6, 30, 27]), 34, "حالة 5")
# apl-source:31
