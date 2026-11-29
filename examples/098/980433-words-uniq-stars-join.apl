# مثال 980433 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980433-words-uniq-stars-join.apl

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
تأكد_يساوي(ف("garden ocean"), "*garden* *ocean*", "حالة 2")
تأكد_يساوي(ف("eye cloud night banana list"), "*cloud* *night* *list*", "حالة 3")
تأكد_يساوي(ف("kayak silver orange silver rocket kayak banana market"), "*silver* *orange* *silver* *rocket* *market*", "حالة 4")
تأكد_يساوي(ف("moon night apple garden radar fox"), "*night* *garden* *fox*", "حالة 5")
