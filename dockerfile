#Creating a base image & using slim for docker optimisation
FROM python:3.9-slim

#Working directory /app
WORKDIR /app

#Copying the app contents like app.py ,run.py & requirements file into app folder
COPY . .

#Run command to install & execute the file
RUN pip install -r requirements.txt

#Application will appear on Port-80
EXPOSE 80

#Here CMD is to keep the container running always
CMD ["python","run.py"]

