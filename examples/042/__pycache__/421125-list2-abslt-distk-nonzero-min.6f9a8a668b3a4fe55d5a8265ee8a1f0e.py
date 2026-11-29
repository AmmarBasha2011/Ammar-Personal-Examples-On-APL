
# apl-source:1
# مثال 421125 — قائمة: نفلتر اللي قيمتها المطلقة أقل من 9، نحوّل بـالبعد عن 9، نفلتر الناتج غير الصفرية، ونطلع أصغر قيمة (صفر لو فاضية) (نسخة بقيم مختلفة)
# apl-source:2
# filter abslt, map distk, filter result nonzero, reduce min
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/042/421125-list2-abslt-distk-nonzero-min.apl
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
    if abs(x) < 9:
      # apl-source:22
      y = abs(x - 9)
      # apl-source:23
      if y != 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return min(r)
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([19, 17]), 0, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([-4, -5, 28, 22, 26, -2, 12, 12]), 11, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([-3, 10, -6, 22, -9, 26]), 12, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([18, 24, 15, -9, 4, 26, 3, -6, -5]), 5, "حالة 5")
# apl-source:33
