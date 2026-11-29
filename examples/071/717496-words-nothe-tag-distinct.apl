# مثال 717496 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717496-words-nothe-tag-distinct.apl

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
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("winter"), 1, "حالة 2")
تأكد_يساوي(ف("dog winter forest brown kayak item"), 6, "حالة 3")
تأكد_يساوي(ف("forest data brown jumps winter quick"), 6, "حالة 4")
تأكد_يساوي(ف("kayak list loop apple apple dog noon banana tree"), 7, "حالة 5")
