# مثال 190035 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190035-words-short-sortw-cat.apl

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
    لو طول(w) < 5:
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon"), "mnoo", "حالة 2")
تأكد_يساوي(ف("apple quick summer window river"), "", "حالة 3")
تأكد_يساوي(ف("noon light winter code banana bridge"), "nnoocdeo", "حالة 4")
تأكد_يساوي(ف("planet ocean planet winter star night winter brown"), "arst", "حالة 5")
