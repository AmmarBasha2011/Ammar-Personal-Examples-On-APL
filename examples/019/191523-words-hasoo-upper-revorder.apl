# مثال 191523 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasoo, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191523-words-hasoo-upper-revorder.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the"), [], "حالة 2")
تأكد_يساوي(ف("planet silver pencil quick"), [], "حالة 3")
تأكد_يساوي(ف("kayak moon ocean tree over pencil loop"), ["LOOP", "TREE", "MOON"], "حالة 4")
تأكد_يساوي(ف("apple fox cloud data cloud garden yellow"), ["YELLOW", "APPLE"], "حالة 5")
