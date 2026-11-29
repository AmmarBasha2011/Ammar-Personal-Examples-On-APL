# مثال 452797 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter long, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452797-words-long-upper-initials.apl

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
    لو طول(w) > 3:
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("code apple dog"), "CA", "حالة 2")
تأكد_يساوي(ف("silver quick jumps over"), "SQJO", "حالة 3")
تأكد_يساوي(ف("noon cloud the moon radar forest item apple"), "NCMRFIA", "حالة 4")
تأكد_يساوي(ف("winter light over forest window night"), "WLOFWN", "حالة 5")
