# مثال 715852 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter long, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715852-words-long-upper-initials.apl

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
تأكد_يساوي(ف("code stone noon"), "CSN", "حالة 2")
تأكد_يساوي(ف("silver bridge tree garden brown window"), "SBTGBW", "حالة 3")
تأكد_يساوي(ف("silver noon night data jumps silver market"), "SNNDJSM", "حالة 4")
تأكد_يساوي(ف("ocean purple jumps apple data dog quick"), "OPJADQ", "حالة 5")
