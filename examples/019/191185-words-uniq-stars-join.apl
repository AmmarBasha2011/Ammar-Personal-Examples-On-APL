# مثال 191185 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191185-words-uniq-stars-join.apl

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
تأكد_يساوي(ف("stone garden"), "*stone* *garden*", "حالة 2")
تأكد_يساوي(ف("the river orange lazy"), "*the* *orange* *lazy*", "حالة 3")
تأكد_يساوي(ف("cloud kayak stone item level jumps rocket star"), "*cloud* *stone* *item* *jumps* *rocket* *star*", "حالة 4")
تأكد_يساوي(ف("orange winter eye over rocket quick brown loop summer"), "*orange* *winter* *over* *rocket* *quick* *brown*", "حالة 5")
