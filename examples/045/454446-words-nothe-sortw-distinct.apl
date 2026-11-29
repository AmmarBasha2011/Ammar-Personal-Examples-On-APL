# مثال 454446 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454446-words-nothe-sortw-distinct.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("jumps"), 1, "حالة 2")
تأكد_يساوي(ف("brown fox night banana radar orange"), 6, "حالة 3")
تأكد_يساوي(ف("noon apple moon ocean silver fox loop noon"), 7, "حالة 4")
تأكد_يساوي(ف("banana apple quick moon forest pencil window"), 7, "حالة 5")
