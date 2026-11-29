# مثال 716695 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter early, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716695-words-early-rev-initials.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent"), "", "حالة 2")
تأكد_يساوي(ف("forest noon bridge item tree"), "tem", "حالة 3")
تأكد_يساوي(ف("radar garden tent brown banana market"), "nna", "حالة 4")
تأكد_يساوي(ف("ocean stone bridge dog bridge summer banana river"), "egea", "حالة 5")
