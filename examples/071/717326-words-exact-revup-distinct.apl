# مثال 717326 — جملة: ناخد الكلمات اللي طولها 3 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717326-words-exact-revup-distinct.apl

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
    لو طول(w) == 3:
      r.أضف(w[::-1].علوي())
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("pencil winter"), 0, "حالة 2")
تأكد_يساوي(ف("data summer summer the level"), 1, "حالة 3")
تأكد_يساوي(ف("the forest banana level eye forest orange"), 2, "حالة 4")
تأكد_يساوي(ف("light silver light stone dog purple orange code tent"), 1, "حالة 5")
