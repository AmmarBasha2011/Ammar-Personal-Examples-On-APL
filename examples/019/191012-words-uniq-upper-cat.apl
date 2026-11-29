# مثال 191012 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191012-words-uniq-upper-cat.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("night planet"), "NIGHTPLANET", "حالة 2")
تأكد_يساوي(ف("jumps planet yellow summer winter"), "JUMPSPLANETWINTER", "حالة 3")
تأكد_يساوي(ف("quick lazy moon rocket garden radar"), "QUICKLAZYROCKETGARDEN", "حالة 4")
تأكد_يساوي(ف("lazy window market orange apple stone yellow purple garden"), "LAZYMARKETORANGESTONEGARDEN", "حالة 5")
