
# apl-source:1
# مثال 281806 — قائمة: نفلتر الأصغر من 7، نحوّل بـمربع باقي 7، نفلتر الناتج الزوجية الأصغر من 7، ونطلع أكبر ثلاثة (نسخة بقيم مختلفة)
# apl-source:2
# filter ltk, map sqmod7, filter result evlt, reduce top3
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/028/281806-list2-ltk-sqmod7-evlt-top3.apl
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
    if x < 7:
      # apl-source:22
      y = x * x % 7
      # apl-source:23
      if y % 2 == 0 and y < 7:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r, reverse=True)[:3]
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([22, 29, 20]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([-1, -7, -8, -6, 17, -6, -4, 26]), [2, 0], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([15, 25, 27, 22, 8, -2, 28, 11]), [4], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([26, 5, 13, 25, 15, 2]), [4, 4], "حالة 5")
# apl-source:31
