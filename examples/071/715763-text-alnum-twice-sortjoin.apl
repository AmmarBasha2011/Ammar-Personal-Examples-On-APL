# مثال 715763 — نص: ناخد الحروف والأرقام، نطبّق تكرار الحرف مرتين، ونطلع الدمج بعد الترتيب (نسخة بقيم مختلفة)
# chars filter alnum, map twice, reduce sortjoin
# Demonstrates: معالجة النصوص حرف حرف
#
# Run:  python apl.py examples/071/715763-text-alnum-twice-sortjoin.apl

# نمشي على حروف النص واحد واحد
# نختار ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل ch في s:
    لو ch.هل_حرفي_رقمي():
      r.أضف(ch + ch)
  ارجع "".ضم(sorted(r))
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ENS"), "EENNSS", "حالة 2")
تأكد_يساوي(ف("aJf84Fv0Sm"), "004488FFJJSSaaffmmvv", "حالة 3")
تأكد_يساوي(ف("JIioGfGuCUgd"), "CCGGGGIIJJUUddffggiioouu", "حالة 4")
تأكد_يساوي(ف("UXAJYhsBHTAV5o"), "55AAAABBHHJJTTUUVVXXYYhhooss", "حالة 5")
