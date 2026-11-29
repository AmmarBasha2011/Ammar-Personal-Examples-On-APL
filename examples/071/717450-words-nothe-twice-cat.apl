# مثال 717450 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717450-words-nothe-twice-cat.apl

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
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown radar eye"), "brownbrownradarradareyeeye", "حالة 2")
تأكد_يساوي(ف("yellow kayak winter forest"), "yellowyellowkayakkayakwinterwinterforestforest", "حالة 3")
تأكد_يساوي(ف("yellow bridge bridge banana loop"), "yellowyellowbridgebridgebridgebridgebananabananalooploop", "حالة 4")
تأكد_يساوي(ف("tent dog stone stone item light apple"), "tenttentdogdogstonestonestonestoneitemitemlightlightappleapple", "حالة 5")
