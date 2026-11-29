# مثال 717287 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق تكرار الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717287-words-exact-twice-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("purple banana forest"), "", "حالة 2")
تأكد_يساوي(ف("noon winter radar ocean over ocean"), "radarradar", "حالة 3")
تأكد_يساوي(ف("summer pencil radar kayak ocean"), "radarradar", "حالة 4")
تأكد_يساوي(ف("fox jumps kayak the planet apple rocket garden"), "jumpsjumps", "حالة 5")
