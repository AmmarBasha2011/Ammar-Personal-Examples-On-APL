# مثال 980555 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980555-words-exact-revup-cat.apl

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
    لو طول(w) == 4:
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("quick noon code"), "NOONEDOC", "حالة 2")
تأكد_يساوي(ف("silver data code forest"), "ATADEDOC", "حالة 3")
تأكد_يساوي(ف("star forest loop star noon"), "RATSPOOLRATSNOON", "حالة 4")
تأكد_يساوي(ف("apple ocean moon level planet tree"), "NOOMEERT", "حالة 5")
