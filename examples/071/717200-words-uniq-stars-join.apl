# مثال 717200 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717200-words-uniq-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar"), "", "حالة 2")
تأكد_يساوي(ف("silver market purple over"), "*silver* *market* *over*", "حالة 3")
تأكد_يساوي(ف("night summer kayak list level purple ocean code"), "*night* *list* *ocean* *code*", "حالة 4")
تأكد_يساوي(ف("over banana bridge bridge kayak forest item window pencil"), "*over* *bridge* *bridge* *forest* *item* *pencil*", "حالة 5")
