# مثال 979999 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter early, map twice, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979999-words-early-twice-initials.apl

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
      r.أضف(w + w)
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("fox ocean cloud"), "fc", "حالة 2")
تأكد_يساوي(ف("jumps kayak pencil item"), "jki", "حالة 3")
تأكد_يساوي(ف("kayak loop rocket yellow pencil river purple jumps"), "klj", "حالة 4")
تأكد_يساوي(ف("yellow data planet the apple brown the fox"), "dabf", "حالة 5")
