# مثال 717321 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع العدد (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717321-words-exact-revup-count.apl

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
      r.أضف(w[::-1].علوي())
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("list stone"), 1, "حالة 2")
تأكد_يساوي(ف("stone cloud dog moon summer winter"), 2, "حالة 3")
تأكد_يساوي(ف("yellow brown pencil summer eye garden rocket dog"), 1, "حالة 4")
تأكد_يساوي(ف("code purple orange night item tree tree eye"), 1, "حالة 5")
