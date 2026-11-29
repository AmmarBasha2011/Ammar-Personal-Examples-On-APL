# مثال 715865 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715865-words-long-rev-cat.apl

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
    لو طول(w) > 5:
      r.أضف(w[::-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer jumps rocket"), "remmustekcor", "حالة 2")
تأكد_يساوي(ف("item market banana fox"), "tekramananab", "حالة 3")
تأكد_يساوي(ف("tree data summer yellow kayak eye data moon"), "remmuswolley", "حالة 4")
تأكد_يساوي(ف("banana forest level bridge fox garden"), "ananabtserofegdirbnedrag", "حالة 5")
