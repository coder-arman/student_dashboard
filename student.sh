#!/bin/bash
# ---------- COLORS ----------
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

DB="students.db"

# ---------- GRADE FUNCTION ----------
grade() {
if [ $1 -ge 80 ]; then
echo "A"
elif [ $1 -ge 60 ]; then
echo "B"
elif [ $1 -ge 40 ]; then
echo "C"
else
echo "F"
fi
}

# ---------- HEADER + DASHBOARD ----------
header() {
clear

touch $DB

TOTAL=$(wc -l < $DB)
PASS=$(awk -F',' '$3>=40' $DB | wc -l)
FAIL=$(awk -F',' '$3<40' $DB | wc -l)

TOPPER=$(sort -t',' -k3 -nr $DB | head -1)

echo -e "${BLUE}=================================================${NC}"
echo -e "${YELLOW}      STUDENT MANAGEMENT DASHBOARD (DEVOPS)${NC}"
echo -e "${BLUE}=================================================${NC}"
echo -e "Total : ${GREEN}$TOTAL${NC} | Pass : ${GREEN}$PASS${NC} | Fail : ${RED}$FAIL${NC}"

if [ -n "$TOPPER" ]; then
echo "Topper : $(echo $TOPPER | awk -F',' '{print $2 " (" $3 ")"}')"
fi
echo "-------------------------------------------------"
}

# ---------- ADD STUDENT ----------
add_student() {
header
read -p "Roll No : " roll
read -p "Name    : " name
read -p "Marks   : " marks

g=$(grade $marks)

echo "$roll,$name,$marks,$g" >> $DB

echo -e "${GREEN}Student record added successfully${NC}"
read -p "Press Enter..."
}

# ---------- VIEW ALL ----------
view_students() {
header
printf "%-8s %-15s %-8s %-6s\n" "ROLL" "NAME" "MARKS" "GRADE"
echo "----------------------------------------------"
awk -F',' '{ printf "%-8s %-15s %-8s %-6s\n",$1,$2,$3,$4 }' $DB
read -p "Press Enter..."
}

# ---------- SEARCH ----------
search_student() {
header
read -p "Enter Roll No : " r
grep "^$r," $DB || echo -e "${RED}Record not found${NC}"
read -p "Press Enter..."
}

# ---------- DELETE ----------
delete_student() {
header
read -p "Enter Roll No to Delete : " r
grep "^$r," $DB > /dev/null

if [ $? -eq 0 ]; then
grep -v "^$r," $DB > temp && mv temp $DB
echo -e "${GREEN}Record deleted${NC}"
else
echo -e "${RED}Record not found${NC}"
fi
read -p "Press Enter..."
}

# ---------- MAIN MENU ----------
while true
do
header
echo "1. Add Student"
echo "2. View All Students"
echo "3. Search Student"
echo "4. Delete Student"
echo "5. Exit"
echo "-------------------------------------------------"
read -p "Choose Option : " ch

case $ch in
1) add_student ;;
2) view_students ;;
3) search_student ;;
4) delete_student ;;
5) exit ;;
*) echo "Invalid Option"; sleep 1 ;;
esac
done

