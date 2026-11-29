# مثال 979328 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق التحويل لكبير، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter vstart, map upper, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979328-words-vstart-upper-initials.apl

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
    لو w[0] في "aeiou":
      r.أضف(w.علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("jumps level star"), "", "حالة 2")
تأكد_يساوي(ف("ocean forest lazy stone list code"), "O", "حالة 3")
تأكد_يساوي(ف("eye banana brown orange silver radar"), "EO", "حالة 4")
تأكد_يساوي(ف("yellow ocean dog window eye eye loop"), "OEE", "حالة 5")
