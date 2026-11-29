# مثال 980333 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter uniq, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980333-words-uniq-last-first.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market brown noon"), "t", "حالة 2")
تأكد_يساوي(ف("window purple winter planet garden data"), "r", "حالة 3")
تأكد_يساوي(ف("tent lazy yellow jumps fox quick list noon"), "y", "حالة 4")
تأكد_يساوي(ف("ocean window data data window eye noon over"), "n", "حالة 5")
