# مثال 980282 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980282-words-uniq-cap-last.apl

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
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil purple"), "Pencil", "حالة 2")
تأكد_يساوي(ف("forest light item light noon list"), "List", "حالة 3")
تأكد_يساوي(ف("moon bridge yellow planet the purple orange night"), "Night", "حالة 4")
تأكد_يساوي(ف("noon bridge rocket garden yellow apple summer ocean"), "Ocean", "حالة 5")
