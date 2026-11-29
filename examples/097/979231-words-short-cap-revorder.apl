# مثال 979231 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979231-words-short-cap-revorder.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the pencil"), ["The"], "حالة 2")
تأكد_يساوي(ف("the river night pencil purple"), ["Night", "River", "The"], "حالة 3")
تأكد_يساوي(ف("window level window over night market"), ["Night", "Over", "Level"], "حالة 4")
تأكد_يساوي(ف("dog orange stone moon forest pencil planet rocket summer"), ["Moon", "Stone", "Dog"], "حالة 5")
