
# apl-source:1
# مثال 779119 — قائمة: نفلتر غير الصفرية، نحوّل بـباقي القسمة على 2، نفلتر الناتج اللي قيمتها المطلقة أقل من 2، ونطلع أول عنصر (-1 لو فاضية) (نسخة بقيم مختلفة)
# apl-source:2
# filter nonzero, map modk, filter result abslt, reduce first
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/077/779119-list2-nonzero-modk-abslt-first.apl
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
    if x != 0:
      # apl-source:22
      y = x % 2
      # apl-source:23
      if abs(y) < 2:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return -1
  # apl-source:27
  return r[0]
# apl-source:28
تأكد_يساوي(ف([]), -1, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([24, 30, 21]), 0, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([-1, 9, 2, 1, 24, 7, 12]), 1, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([14, 22, 15, 30, 6, 22]), 0, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([9, 22, 23, 2, -6]), 1, "حالة 5")
# apl-source:33
