# مثال 980312 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980312-words-uniq-first-join.apl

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
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple winter the"), "w t", "حالة 2")
تأكد_يساوي(ف("bridge fox market level purple"), "b f m", "حالة 3")
تأكد_يساوي(ف("star pencil stone winter purple tree code over"), "s p s w c o", "حالة 4")
تأكد_يساوي(ف("planet planet winter noon eye cloud pencil winter"), "p p w c p w", "حالة 5")
