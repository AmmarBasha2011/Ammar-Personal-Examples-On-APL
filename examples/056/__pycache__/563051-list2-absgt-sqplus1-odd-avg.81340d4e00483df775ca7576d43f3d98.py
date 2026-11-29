
# apl-source:1
# مثال 563051 — قائمة: نفلتر اللي قيمتها المطلقة أكبر من 4، نحوّل بـمربع زائد واحد، نفلتر الناتج الفردية، ونطلع المتوسط (قسمة صحيحة) (نسخة بقيم مختلفة)
# apl-source:2
# filter absgt, map sqplus1, filter result odd, reduce avg
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/056/563051-list2-absgt-sqplus1-odd-avg.apl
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
    if abs(x) > 4:
      # apl-source:22
      y = x * x + 1
      # apl-source:23
      if y % 2 == 1:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return sum(r) // len(r)
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([16, 20, 24]), 411, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([7, 7, 29, 10, 19, 8]), 83, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([-9, 12, 23, -3, 20]), 273, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([8, 1, 27, 1, -4, 18]), 195, "حالة 5")
# apl-source:33
