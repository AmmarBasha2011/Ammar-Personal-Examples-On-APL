# مثال 716037 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716037-words-short-twice-cat.apl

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
    لو طول(w) < 5:
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog cloud"), "dogdog", "حالة 2")
تأكد_يساوي(ف("dog fox dog bridge fox"), "dogdogfoxfoxdogdogfoxfox", "حالة 3")
تأكد_يساوي(ف("forest garden item garden the eye pencil forest"), "itemitemthetheeyeeye", "حالة 4")
تأكد_يساوي(ف("bridge window moon apple level loop"), "moonmoonlooploop", "حالة 5")
