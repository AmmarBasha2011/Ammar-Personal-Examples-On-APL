# مثال 191378 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map len, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191378-words-nothe-len-distinct.apl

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
      r.أضف(str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("purple"), 1, "حالة 2")
تأكد_يساوي(ف("lazy market purple night"), 3, "حالة 3")
تأكد_يساوي(ف("list eye stone night fox apple market silver"), 4, "حالة 4")
تأكد_يساوي(ف("code stone loop data moon dog banana winter"), 4, "حالة 5")
