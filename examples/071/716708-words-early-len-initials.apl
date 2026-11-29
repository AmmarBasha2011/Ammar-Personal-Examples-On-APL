# مثال 716708 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق طول الكلمة كنص، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter early, map len, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716708-words-early-len-initials.apl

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
    لو w[0] < "m":
      r.أضف(str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest pencil pencil"), "6", "حالة 2")
تأكد_يساوي(ف("jumps kayak orange quick orange tree"), "55", "حالة 3")
تأكد_يساوي(ف("level rocket radar yellow banana moon winter noon"), "56", "حالة 4")
تأكد_يساوي(ف("winter winter item planet loop jumps noon ocean summer"), "445", "حالة 5")
