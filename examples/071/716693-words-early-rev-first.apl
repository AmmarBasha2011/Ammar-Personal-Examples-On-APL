# مثال 716693 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map rev, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716693-words-early-rev-first.apl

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
    لو w[0] < "m":
      r.أضف(w[::-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil rocket"), "", "حالة 2")
تأكد_يساوي(ف("item tent yellow stone"), "meti", "حالة 3")
تأكد_يساوي(ف("loop over night pencil jumps star market"), "pool", "حالة 4")
تأكد_يساوي(ف("brown winter moon river noon orange item radar"), "nworb", "حالة 5")
