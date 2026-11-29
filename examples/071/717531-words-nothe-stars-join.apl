# مثال 717531 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717531-words-nothe-stars-join.apl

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
      r.أضف("*" + w + "*")
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item market"), "*item* *market*", "حالة 2")
تأكد_يساوي(ف("fox star item yellow night summer"), "*fox* *star* *item* *yellow* *night* *summer*", "حالة 3")
تأكد_يساوي(ف("purple summer purple rocket loop river radar quick"), "*purple* *summer* *purple* *rocket* *loop* *river* *radar* *quick*", "حالة 4")
تأكد_يساوي(ف("code night light noon cloud eye fox apple forest"), "*code* *night* *light* *noon* *cloud* *eye* *fox* *apple* *forest*", "حالة 5")
