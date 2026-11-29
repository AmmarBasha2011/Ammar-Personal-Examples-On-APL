# مثال 191444 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191444-words-nothe-tail-distinct.apl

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
      r.أضف(w[1:])
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("jumps"), 1, "حالة 2")
تأكد_يساوي(ف("over noon tree orange"), 4, "حالة 3")
تأكد_يساوي(ف("yellow bridge silver pencil tree pencil fox yellow"), 6, "حالة 4")
تأكد_يساوي(ف("kayak rocket quick list banana orange fox garden"), 8, "حالة 5")
