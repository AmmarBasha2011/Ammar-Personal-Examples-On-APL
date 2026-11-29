# مثال 191383 — جملة: ناخد الكلمات غير the، نطبّق طول الكلمة كنص، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map len, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191383-words-nothe-len-initials.apl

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
      r.أضف(str(طول(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer planet banana"), "666", "حالة 2")
تأكد_يساوي(ف("jumps radar jumps apple forest market"), "555566", "حالة 3")
تأكد_يساوي(ف("star yellow market moon orange fox code"), "4664634", "حالة 4")
تأكد_يساوي(ف("kayak data code kayak pencil planet tree kayak kayak"), "544566455", "حالة 5")
