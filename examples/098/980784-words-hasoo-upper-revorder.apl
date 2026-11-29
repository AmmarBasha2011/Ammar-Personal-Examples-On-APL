# مثال 980784 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasoo, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980784-words-hasoo-upper-revorder.apl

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
تأكد_يساوي(ف("fox noon"), ["NOON"], "حالة 2")
تأكد_يساوي(ف("rocket brown loop moon yellow winter"), ["YELLOW", "MOON", "LOOP"], "حالة 3")
تأكد_يساوي(ف("loop window eye jumps bridge summer"), ["SUMMER", "LOOP"], "حالة 4")
تأكد_يساوي(ف("cloud quick star code fox yellow tree data"), ["TREE", "YELLOW"], "حالة 5")
