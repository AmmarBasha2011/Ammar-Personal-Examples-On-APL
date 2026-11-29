
# apl-source:1
# مثال 638184 — قائمة: نفلتر اللي مش من مضاعفات 4، نحوّل بـالعدد زائد مربعه، نفلتر الناتج اللي باقي قسمتها على 7 أقل من 3، ونطلع أكبر قيمة (صفر لو فاضية) (نسخة بقيم مختلفة)
# apl-source:2
# filter notmult, map sqsum, filter result mod7, reduce max
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/063/638184-list2-notmult-sqsum-mod7-max.apl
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
    if x % 4 != 0:
      # apl-source:22
      y = x + x * x
      # apl-source:23
      if y % 7 < 3:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return max(r)
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([7, 12, 29]), 870, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([-4, -3, 15, 24, 6, 19, 7]), 380, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([18, 22, 9, 0, 11, -6]), 506, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([7, 18, 15, 14, 13, 30, -6, 21, 2]), 462, "حالة 5")
# apl-source:33
