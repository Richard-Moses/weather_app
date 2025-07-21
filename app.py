import requests
import sys
import os

def get_weather(city_name):
    api_key = os.getenv("OPENWEATHER_API_KEY")
    if not api_key:
        print("Missing API key. Set OPENWEATHER_API_KEY environment variable.")
        return

    url = f"http://api.openweathermap.org/data/2.5/weather?q={city_name}&appid={api_key}&units=metric"
    response = requests.get(url)

    if response.status_code == 200:
        data = response.json()
        temp = data['main']['temp']
        desc = data['weather'][0]['description']
        print(f"The weather in {city_name} is {desc} with a temperature of {temp}°C.")
    else:
        print("Error fetching weather data:", response.text)

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python app.py <city>")
    else:
        get_weather(sys.argv[1])
