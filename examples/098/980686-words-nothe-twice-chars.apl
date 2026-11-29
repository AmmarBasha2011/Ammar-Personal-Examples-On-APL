# مثال 980686 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980686-words-nothe-twice-chars.apl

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
      r.أضف(w + w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer moon radar"), 30, "حالة 2")
تأكد_يساوي(ف("star dog cloud over noon"), 40, "حالة 3")
تأكد_يساوي(ف("pencil brown dog night cloud garden"), 60, "حالة 4")
تأكد_يساوي(ف("over yellow loop pencil cloud winter yellow bridge"), 86, "حالة 5")
