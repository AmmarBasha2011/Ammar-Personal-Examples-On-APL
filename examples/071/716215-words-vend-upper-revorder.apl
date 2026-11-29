# مثال 716215 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716215-words-vend-upper-revorder.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy apple code"), ["CODE", "APPLE"], "حالة 2")
تأكد_يساوي(ف("quick night bridge forest banana"), ["BANANA", "BRIDGE"], "حالة 3")
تأكد_يساوي(ف("winter star data ocean window fox banana rocket"), ["BANANA", "DATA"], "حالة 4")
تأكد_يساوي(ف("pencil over loop the rocket eye"), ["EYE", "THE"], "حالة 5")
