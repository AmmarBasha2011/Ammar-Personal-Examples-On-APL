# مثال 717145 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717145-words-uniq-sortw-join.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code cloud"), "cdeo cdlou", "حالة 2")
تأكد_يساوي(ف("list ocean star cloud fox eye"), "ilst aceno arst cdlou fox", "حالة 3")
تأكد_يساوي(ف("item market planet item purple night"), "eimt aekmrt aelnpt eimt ghint", "حالة 4")
تأكد_يساوي(ف("pencil fox apple list light summer apple orange"), "ceilnp fox ilst ghilt aegnor", "حالة 5")
