# مثال 980439 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980439-words-uniq-stars-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("light orange orange"), 2, "حالة 2")
تأكد_يساوي(ف("fox data star orange lazy item"), 5, "حالة 3")
تأكد_يساوي(ف("cloud fox market winter lazy forest quick"), 7, "حالة 4")
تأكد_يساوي(ف("lazy dog data tent fox tent summer apple lazy"), 3, "حالة 5")
