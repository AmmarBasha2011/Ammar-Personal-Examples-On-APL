
# apl-source:1
# مثال 772073 — قائمة: نفلتر السالبة، نحوّل بـزائد 3، نفلتر الناتج اللي باقي قسمتها على 7 أقل من 3، ونطلع مجموع المربعات (نسخة بقيم مختلفة)
# apl-source:2
# filter neg, map plusk, filter result mod7, reduce sumsq
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/077/772073-list2-neg-plusk-mod7-sumsq.apl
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
    if x < 0:
      # apl-source:22
      y = x + 3
      # apl-source:23
      if y % 7 < 3:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sum([y * y for y in r])
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([28]), 0, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([24, -4, 26, 30, 27, -6, -2, -2]), 2, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([4, 17, 24, 29, -6, 12, -2]), 1, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([8, -3, 4, -2, 22]), 1, "حالة 5")
# apl-source:31
