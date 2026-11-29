
# apl-source:1
# مثال 9877 — نص: ناخد الحروف قبل m، نطبّق التحويل لصغير، ونطلع الدمج بعد الترتيب العكسي
# apl-source:2
# chars filter early, map lower, reduce sortrev
# apl-source:3
# Demonstrates: معالجة النصوص حرف حرف
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/000/9877-text-early-lower-sortrev.apl
# apl-source:6

# apl-source:7
# نمشي على حروف النص واحد واحد
# apl-source:8
# نختار ونحوّل ونجمع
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
def ف(s):
  # apl-source:19
  r = []
  # apl-source:20
  for ch in s:
    # apl-source:21
    if ch.isalpha() and ch < "m":
      # apl-source:22
      r.append(ch.lower())
  # apl-source:23
  return "".join(sorted(r, reverse=True))
# apl-source:24
تأكد_يساوي(ف(""), "", "حالة 1")
# apl-source:25
تأكد_يساوي(ف("8J6"), "j", "حالة 2")
# apl-source:26
تأكد_يساوي(ف("2xJbMAPIB"), "pmjibba", "حالة 3")
# apl-source:27
تأكد_يساوي(ف("cFkSiBuf"), "skiffcb", "حالة 4")
# apl-source:28
تأكد_يساوي(ف("smbTlYa7pd"), "ytldba", "حالة 5")
# apl-source:29
