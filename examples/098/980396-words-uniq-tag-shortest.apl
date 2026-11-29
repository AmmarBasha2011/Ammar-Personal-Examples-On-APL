# مثال 980396 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق أول حرف مع الطول، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter uniq, map tag, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980396-words-uniq-tag-shortest.apl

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
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge garden market"), "b6", "حالة 2")
تأكد_يساوي(ف("star ocean loop the forest purple"), "s4", "حالة 3")
تأكد_يساوي(ف("loop level window fox quick lazy apple"), "f3", "حالة 4")
تأكد_يساوي(ف("moon purple cloud fox summer kayak river cloud night"), "c5", "حالة 5")
