#tar0185 Tres Rush CSCE3600.04 Minor 1 Bash script 10/23/25
#!/bin/bash

if [[ "$1" == "--debug" ]]; then #adding debug mode
	set -x
fi

LogAction(){ #function that is going to be used to log all user actions
echo $1 >> action.log #saves user inputs to action.log file
}

counter=0 #counter to make sure array capacity is not exceeded
reminders=() #blank array for remnders
handleSignal(){
	echo "Use the menu to exit safely" #gives a message to exit the menu correctly instead of with CTRL C or any other way
	echo "You have interrupted my script I worked hard on :(" >> action.log
}

trap handleSignal SIGINT SIGTERM #Used in case of accidental exit

echo "Good morning, $(whoami)!"
echo "Date and Time: $(date)"
echo "Calendar: "
cal
echo "Running Processes: $(ps -e | wc -l)" #This and the 3 echo statements above display the daily briefing

OrganizeFiles(){
read -p "Enter directory to organize: " dir #reads the users input for which directory

if [ ! -d "$dir" ]; then
	echo "Error: Directory not found"
	return
fi

echo "Scanning $dir...."

echo "Total files: $(find "$dir" -type f | wc -l)" #finds number of files in chosen directory

echo "Text files: "
find "$dir"  -type f -name  "*.txt" #this will print all text files in chosen directory

echo "Shell scripts: "
find "$dir" -type f  -name "*.sh" #prints all shell scripts in chosen directory

echo "Log files: "
find "$dir" -type f  -name "*.log" #prints all log files in chosen directory
 
mkdir -p "$dir/logs" #creates a directory called logs

mv "$dir"/*.log "$dir/logs/" #moves .log files to new logs directory

echo "Log files moved to $dir/logs"
LogAction "Organized files in $dir" # log action
}

AddReminder(){
if ((counter == 5)); then #checks if reminder array is full already
 
	echo "At capacity for reminders" #tells user the max allowable  number of reminders has been met
else
	read -p "Enter reminder: " nrem #read user input and store the reminder
	reminders[$counter]="$nrem"
	((counter++)) #everytime a new reminder is added counter varaible is increased by 1
	LogAction "Added reminder: $nrem" #Log action
fi

}

ViewReminders(){

if (( counter == 0 )); then #checks if there are any reminders
	echo "There are no reminders"
else 
	echo "Reminders: "  
	for (( i =0; i<counter; i++ ))
	do
		echo "$i: ${reminders[$i]}" #prints each reminder
	done 
fi
LogAction "Viewed reminders"
}

DeleteReminder(){
if (( counter == 0 )); then #checks if there are any reminders
	echo "There aren't any reminders to delete"
	return
fi

echo "Reminders: "
for (( i=0; i<counter; i++ )) 
do
	echo "$i: ${reminders[$i]}" # loop prints each reminder using index number
done
read -p "Enter which index you would like to delete: " index

if (( index < 0 || index >= counter )); then #makes sure user inputs a valid index number
	echo "Not a valid index, try again"
else
	echo "Deleted reminder: ${reminders[$index]}"
	for (( i=index; i<counter-1; i++)); do  #makes sure that when you delete an index the next highest index value is moved down by 1
		reminders[$i]="${reminders[$((i+1))]}"
	done

	unset 'reminders[$((counter-1))]'
	((counter--))

	LogAction "Deleted reminder index $index"
fi
}

HealthCheck(){
read -p "Enter your heart rate: " heartrate #reads the users heart rate from input
	if (( $heartrate>=100 )); then
	echo "Heart rate is high"

	elif (( $heartrate>=60 )); then
	echo "Heart rate is normal"

	else
	echo "Heart rate is low"
	fi
	LogAction "Performed Health Check on $heartrate" 

}
#Creating my main menu

export PS3="Choose an option: "
export COLUMNS=1 #these 2 lines format the menu to be vertical with one option on each line

select option in "Organize Files" "Add Reminder" "View Reminders" "Delete Reminder" "Health Check" "Exit"
do
	case $option in
		"Organize Files")
			OrganizeFiles
			;;
		"Add Reminder")
			AddReminder
			;;
		"View Reminders")
			ViewReminders
			;;
		"Delete Reminder")
			DeleteReminder
			;;
		"Health Check")
			HealthCheck
			;;
		"Exit")
			echo "Goodbye!"
			LogAction "Exited the program"
			break
			;;
		*)
			echo "Invalid choice, please choose a number between 1 and 6 like the list displays"
			;;
	esac

	echo

done

