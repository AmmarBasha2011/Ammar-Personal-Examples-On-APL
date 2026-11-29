# مثال 717279 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق تكرار الكلمة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717279-words-exact-twice-count.apl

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
    لو طول(w) == 5:
      r.أضف(w + w)
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("level planet river"), 2, "حالة 2")
تأكد_يساوي(ف("orange planet data silver purple jumps"), 1, "حالة 3")
تأكد_يساوي(ف("summer ocean list river rocket quick"), 3, "حالة 4")
تأكد_يساوي(ف("silver purple lazy radar banana code"), 1, "حالة 5")
