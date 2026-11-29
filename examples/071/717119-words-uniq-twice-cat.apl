# مثال 717119 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717119-words-uniq-twice-cat.apl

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
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river"), "", "حالة 2")
تأكد_يساوي(ف("dog loop orange radar eye ocean"), "dogdogorangeorangeoceanocean", "حالة 3")
تأكد_يساوي(ف("fox purple fox kayak the window forest"), "foxfoxfoxfoxthetheforestforest", "حالة 4")
تأكد_يساوي(ف("level forest yellow light tent winter fox planet"), "forestforestlightlightwinterwinterfoxfoxplanetplanet", "حالة 5")
