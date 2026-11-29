# مثال 454428 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454428-words-nothe-tail-cat.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w != "the":
      r.أضف(w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog"), "og", "حالة 2")
تأكد_يساوي(ف("light radar river yellow pencil"), "ightadariverellowencil", "حالة 3")
تأكد_يساوي(ف("over stone item market code purple item tent"), "vertonetemarketodeurpletement", "حالة 4")
تأكد_يساوي(ف("river tent over garden item bridge radar lazy over"), "iverentverardentemridgeadarazyver", "حالة 5")
