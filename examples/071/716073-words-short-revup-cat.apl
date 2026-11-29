# مثال 716073 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716073-words-short-revup-cat.apl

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
    لو طول(w) < 6:
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market banana over"), "REVO", "حالة 2")
تأكد_يساوي(ف("stone bridge list banana list"), "ENOTSTSILTSIL", "حالة 3")
تأكد_يساوي(ف("bridge tent brown list list"), "TNETNWORBTSILTSIL", "حالة 4")
تأكد_يساوي(ف("star list apple over ocean brown radar"), "RATSTSILELPPAREVONAECONWORBRADAR", "حالة 5")
