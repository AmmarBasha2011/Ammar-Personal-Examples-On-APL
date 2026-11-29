# مثال 978795 — نص: ناخد غير الأرقام، نطبّق تكرار الحرف مرتين، ونطلع الدمج بعد الترتيب العكسي (نسخة بقيم مختلفة)
# chars filter notdigit, map twice, reduce sortrev
# Demonstrates: معالجة النصوص حرف حرف
#
# Run:  python apl.py examples/097/978795-text-notdigit-twice-sortrev.apl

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
    لو not ch.هل_رقمي():
      r.أضف(ch + ch)
  ارجع "".ضم(sorted(r, reverse=صواب))
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fSu"), "uuffSS", "حالة 2")
تأكد_يساوي(ف("Btt1y15 V"), "yyttttVVBB  ", "حالة 3")
تأكد_يساوي(ف("udX F8B FMfH"), "uuffddXXMMHHFFFFBB    ", "حالة 4")
تأكد_يساوي(ف("zCgQC5StUSArL"), "zzttrrggUUSSSSQQLLCCCCAA", "حالة 5")
