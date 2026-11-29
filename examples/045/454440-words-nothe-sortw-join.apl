# مثال 454440 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454440-words-nothe-sortw-join.apl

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
    لو w != "the":
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox"), "fox", "حالة 2")
تأكد_يساوي(ف("dog planet brown noon"), "dgo aelnpt bnorw nnoo", "حالة 3")
تأكد_يساوي(ف("loop winter star rocket light rocket forest item"), "loop einrtw arst cekort ghilt cekort eforst eimt", "حالة 4")
تأكد_يساوي(ف("kayak tree tree cloud yellow bridge radar bridge"), "aakky eert eert cdlou ellowy bdegir aadrr bdegir", "حالة 5")
