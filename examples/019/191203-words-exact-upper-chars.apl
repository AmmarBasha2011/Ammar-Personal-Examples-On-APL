# مثال 191203 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق التحويل لكبير، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191203-words-exact-upper-chars.apl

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
    لو طول(w) == 4:
      r.أضف(w.علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone light tent"), 4, "حالة 2")
تأكد_يساوي(ف("banana window data banana tree yellow"), 8, "حالة 3")
تأكد_يساوي(ف("pencil banana rocket river summer lazy jumps stone"), 4, "حالة 4")
تأكد_يساوي(ف("light the fox rocket quick fox ocean"), 0, "حالة 5")
