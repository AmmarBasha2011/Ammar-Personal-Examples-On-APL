# مثال 454000 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454000-words-uniq-cap-shortest.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0].علوي() + w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge garden silver"), "Bridge", "حالة 2")
تأكد_يساوي(ف("noon silver rocket rocket"), "Silver", "حالة 3")
تأكد_يساوي(ف("eye tent brown garden list ocean summer rocket"), "List", "حالة 4")
تأكد_يساوي(ف("bridge lazy data pencil purple pencil quick"), "Lazy", "حالة 5")
