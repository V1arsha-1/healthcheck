#!/bin/bash
# -------------------------------------------------------
# 🩺 Patient Vital Monitor Script
# Author: Varsha
# Description: Simulates patient vitals and logs them with timestamps
# -------------------------------------------------------

LOG_FILE="patient_vitals.log"

echo "==============================================" >> $LOG_FILE
echo "Patient Vitals Recorded - $(date)" >> $LOG_FILE
echo "==============================================" >> $LOG_FILE

# Generate random values for vitals
temperature=$((RANDOM % 5 + 36))     # 36–40 °C
heartrate=$((RANDOM % 41 + 60))      # 60–100 bpm
bloodpressure_sys=$((RANDOM % 41 + 100))  # 100–140
bloodpressure_dia=$((RANDOM % 21 + 60))   # 60–80
oxygen=$((RANDOM % 6 + 95))           # 95–100%

# Display values
echo "Temperature: ${temperature}°C" >> $LOG_FILE
echo "Heart Rate: ${heartrate} bpm" >> $LOG_FILE
echo "Blood Pressure: ${bloodpressure_sys}/${bloodpressure_dia} mmHg" >> $LOG_FILE
echo "Oxygen Level: ${oxygen}%" >> $LOG_FILE
echo "" >> $LOG_FILE

# Check for abnormal values
echo "Health Status:" >> $LOG_FILE
if (( temperature > 38 )); then
  echo "⚠️ High temperature detected!" >> $LOG_FILE
else
  echo "✅ Temperature is normal." >> $LOG_FILE
fi

if (( heartrate > 100 || heartrate < 60 )); then
  echo "⚠️ Irregular heart rate!" >> $LOG_FILE
else
  echo "✅ Heart rate is normal." >> $LOG_FILE
fi

if (( bloodpressure_sys > 130 || bloodpressure_dia > 85 )); then
  echo "⚠️ High blood pressure!" >> $LOG_FILE
else
  echo "✅ Blood pressure is normal." >> $LOG_FILE
fi

if (( oxygen < 95 )); then
  echo "⚠️ Low oxygen level!" >> $LOG_FILE
else
  echo "✅ Oxygen level is normal." >> $LOG_FILE
fi

echo "----------------------------------------------" >> $LOG_FILE
echo "" >> $LOG_FILE