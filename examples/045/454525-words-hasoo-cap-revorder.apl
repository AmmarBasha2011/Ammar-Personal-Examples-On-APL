# مثال 454525 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter hasoo, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454525-words-hasoo-cap-revorder.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar orange window"), [], "حالة 2")
تأكد_يساوي(ف("loop night forest loop"), ["Loop", "Loop"], "حالة 3")
تأكد_يساوي(ف("level orange quick yellow purple list ocean data"), ["Yellow"], "حالة 4")
تأكد_يساوي(ف("fox noon cloud jumps garden brown summer light"), ["Summer", "Noon"], "حالة 5")
