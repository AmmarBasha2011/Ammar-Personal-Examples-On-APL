# مثال 717652 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق العكس بحروف كبيرة، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter hasoo, map revup, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717652-words-hasoo-revup-chars.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w[::-1].علوي())
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("item kayak tree"), 4, "حالة 2")
تأكد_يساوي(ف("light loop banana light silver jumps"), 4, "حالة 3")
تأكد_يساوي(ف("loop pencil star tent river river data fox"), 4, "حالة 4")
تأكد_يساوي(ف("market planet pencil yellow jumps river yellow list"), 12, "حالة 5")
