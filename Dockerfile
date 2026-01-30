#Instructions go here
FROM python:3.12-slim

#We need to go to the app directory
WORKDIR /app

#Copy our package files
COPY requirements.txt .

#Install our dependencies 
RUN pip install --no-cache-dir -r requirements.txt

#Copy the rest of our code onto the container
COPY . .

#Expose the port 
EXPOSE 5000

#Run the flask app
CMD ["python", "main.py"]



