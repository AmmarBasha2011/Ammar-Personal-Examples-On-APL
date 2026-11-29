# مثال 454156 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454156-words-uniq-stars-join.apl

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
تأكد_يساوي(ف("forest noon"), "*forest*", "حالة 2")
تأكد_يساوي(ف("radar code stone ocean pencil"), "*code* *stone* *ocean* *pencil*", "حالة 3")
تأكد_يساوي(ف("tree lazy item planet light ocean bridge"), "*lazy* *item* *planet* *light* *ocean* *bridge*", "حالة 4")
تأكد_يساوي(ف("the jumps window orange dog noon loop"), "*the* *jumps* *orange* *dog*", "حالة 5")
