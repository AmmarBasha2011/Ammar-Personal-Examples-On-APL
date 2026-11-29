
# apl-source:1
# مثال 914741 — قائمة: نفلتر من مضاعفات 3 أو 5، نحوّل بـالقيمة المطلقة، نفلتر الناتج الفردية، ونطلع المتوسط (قسمة صحيحة) (نسخة بقيم مختلفة)
# apl-source:2
# filter three5, map abs, filter result odd, reduce avg
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/091/914741-list2-three5-abs-odd-avg.apl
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
    if x % 3 == 0 or x % 5 == 0:
      # apl-source:22
      y = abs(x)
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
تأكد_يساوي(ف([5, -4, 14]), 5, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([26, 28, -9, 11, 17, 18, 22]), 9, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([15, 27, 21, 18, 13]), 21, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([-4, 23, 29, 2, 2, 28, 1, 20, 3]), 3, "حالة 5")
# apl-source:33
