
# apl-source:1
# مثال 700805 — قائمة: نفلتر الفردية، نحوّل بـالضرب في 9، ونطلع أول عنصر (-1 لو فاضية) (نسخة بقيم مختلفة)
# apl-source:2
# filter odd, map timesk, reduce first
# apl-source:3
# Demonstrates: تصفية وتحويل وتجميع القوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/070/700805-list-odd-timesk-first.apl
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
    if x % 2 == 1:
      # apl-source:22
      r.append(x * 9)
  # apl-source:23
  if len(r) == 0:
    # apl-source:24
    return -1
  # apl-source:25
  return r[0]
# apl-source:26
تأكد_يساوي(ف([]), -1, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([8, 28, 25]), 225, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([6, -4, 11, 20, 27, 15]), 99, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([26, 6, 19, 29]), 171, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([21, -6, 2, 27, 19, 18, 11, 1]), 189, "حالة 5")
# apl-source:31
