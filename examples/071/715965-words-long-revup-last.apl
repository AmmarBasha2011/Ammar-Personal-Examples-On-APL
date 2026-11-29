# مثال 715965 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق العكس بحروف كبيرة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter long, map revup, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715965-words-long-revup-last.apl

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
    لو طول(w) > 5:
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana yellow"), "WOLLEY", "حالة 2")
تأكد_يساوي(ف("over purple pencil light banana kayak"), "ANANAB", "حالة 3")
تأكد_يساوي(ف("pencil rocket planet tree quick moon rocket dog"), "TEKCOR", "حالة 4")
تأكد_يساوي(ف("night window winter winter bridge fox lazy data"), "EGDIRB", "حالة 5")
