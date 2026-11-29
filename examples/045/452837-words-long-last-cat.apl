# مثال 452837 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق آخر حرف، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map last, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452837-words-long-last-cat.apl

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
    لو طول(w) > 4:
      r.أضف(w[-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data eye kayak"), "k", "حالة 2")
تأكد_يساوي(ف("purple yellow winter bridge"), "ewre", "حالة 3")
تأكد_يساوي(ف("tree bridge tent star loop forest yellow pencil"), "etwl", "حالة 4")
تأكد_يساوي(ف("dog level banana radar eye code kayak yellow garden"), "larkwn", "حالة 5")
