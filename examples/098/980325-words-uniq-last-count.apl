# مثال 980325 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق آخر حرف، ونطلع العدد (نسخة بقيم مختلفة)
# words filter uniq, map last, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980325-words-uniq-last-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("cloud banana over"), 2, "حالة 2")
تأكد_يساوي(ف("item apple loop market over light"), 4, "حالة 3")
تأكد_يساوي(ف("jumps list fox banana star dog quick market"), 7, "حالة 4")
تأكد_يساوي(ف("stone light garden list lazy eye window"), 5, "حالة 5")
