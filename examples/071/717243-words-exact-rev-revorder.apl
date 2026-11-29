# مثال 717243 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق عكس الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map rev, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717243-words-exact-rev-revorder.apl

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
      r.أضف(w[::-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent fox river"), ["revir"], "حالة 2")
تأكد_يساوي(ف("over tree tent kayak forest"), ["kayak"], "حالة 3")
تأكد_يساوي(ف("level tree stone pencil silver jumps summer"), ["spmuj", "enots", "level"], "حالة 4")
تأكد_يساوي(ف("market quick purple loop winter tent quick"), ["kciuq", "kciuq"], "حالة 5")
