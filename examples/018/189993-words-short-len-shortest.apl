# مثال 189993 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق طول الكلمة كنص، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter short, map len, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189993-words-short-len-shortest.apl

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
    لو طول(w) < 6:
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over eye"), "4", "حالة 2")
تأكد_يساوي(ف("pencil data code winter lazy yellow"), "4", "حالة 3")
تأكد_يساوي(ف("tent planet item quick banana apple cloud loop"), "4", "حالة 4")
تأكد_يساوي(ف("yellow bridge the light brown list winter quick apple"), "3", "حالة 5")
