
#!/bin/bash

# Employee Management System

FILE="employees.txt"

touch "$FILE"

while true
do
    clear

    echo "================================"
    echo "     EMPLOYEE MANAGEMENT SYSTEM"
    echo "================================"
    echo "1. Add New Employee"
    echo "2. View All Employees"
    echo "3. Search Employee"
    echo "4. Update Employee"
    echo "5. Delete Employee"
    echo "6. Calculate Salary"
    echo "7. Exit"
    echo "================================"

    read -p "Enter your choice: " choice

    case $choice in

        1)
            read -p "Enter Employee ID: " id

            if grep -q "^$id|" "$FILE"; then
                echo "Employee ID already exists!"
            else
                read -p "Enter Employee Name: " name
                read -p "Enter Department: " dept
                read -p "Enter Salary: " salary

                echo "$id|$name|$dept|$salary" >> "$FILE"
                echo "Employee Added Successfully!"
            fi
            ;;

        2)
            echo "------ Employee Records ------"
            if [ -s "$FILE" ]; then
                while IFS='|' read -r id name dept salary
                do
                    echo "ID: $id | Name: $name | Department: $dept | Salary: $salary"
                done < "$FILE"
            else
                echo "No Employee Records Found!"
            fi
            ;;

        3)
            read -p "Enter Employee ID to Search: " id
            if grep -q "^$id|" "$FILE"; then
                grep "^$id|" "$FILE"
            else
                echo "Employee Not Found!"
            fi
            ;;

        4)
            read -p "Enter Employee ID to Update: " id

            if grep -q "^$id|" "$FILE"; then
                read -p "Enter New Name: " name
                read -p "Enter New Department: " dept
                read -p "Enter New Salary: " salary

                grep -v "^$id|" "$FILE" > temp.txt
                echo "$id|$name|$dept|$salary" >> temp.txt
                mv temp.txt "$FILE"

                echo "Employee Updated Successfully!"
            else
                echo "Employee Not Found!"
            fi
            ;;

        5)
            read -p "Enter Employee ID to Delete: " id

            if grep -q "^$id|" "$FILE"; then
                grep -v "^$id|" "$FILE" > temp.txt
                mv temp.txt "$FILE"
                echo "Employee Deleted Successfully!"
            else
                echo "Employee Not Found!"
            fi
            ;;

        6)
            read -p "Enter Employee ID: " id

            record=$(grep "^$id|" "$FILE")

            if [ -n "$record" ]; then
                salary=$(echo "$record" | cut -d'|' -f4)
                echo "Employee Salary: Rs. $salary"
            else
                echo "Employee Not Found!"
            fi
            ;;

        7)
            echo "Thank you for using Employee Management System!"
            break
            ;;

        *)
            echo "Invalid Choice! Please Try Again."
            ;;

    esac

    if [ "$choice" != "7" ]; then
        read -p "Press Enter to Continue..."
    fi

done

