# مثال 979237 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979237-words-short-rev-cat.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown river dog"), "nworbrevirgod", "حالة 2")
تأكد_يساوي(ف("dog planet brown garden yellow eye"), "godnworbeye", "حالة 3")
تأكد_يساوي(ف("market over tree eye tent"), "revoeerteyetnet", "حالة 4")
تأكد_يساوي(ف("orange kayak forest night jumps noon winter eye"), "kayakthginspmujnooneye", "حالة 5")
