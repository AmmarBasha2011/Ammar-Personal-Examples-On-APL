# مثال 981272 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981272-words-manyv-stars-join.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple star"), "*apple*", "حالة 2")
تأكد_يساوي(ف("summer window garden silver eye"), "*summer* *window* *garden* *silver* *eye*", "حالة 3")
تأكد_يساوي(ف("planet loop orange noon tree over"), "*planet* *loop* *orange* *noon* *tree* *over*", "حالة 4")
تأكد_يساوي(ف("item orange data noon night code"), "*item* *orange* *data* *noon* *code*", "حالة 5")
