# مثال 717473 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717473-words-nothe-tail-initials.apl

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
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon night banana"), "oia", "حالة 2")
تأكد_يساوي(ف("window planet river market night stone"), "iliait", "حالة 3")
تأكد_يساوي(ف("silver banana quick ocean yellow"), "iauce", "حالة 4")
تأكد_يساوي(ف("kayak lazy eye fox apple planet"), "aayopl", "حالة 5")
