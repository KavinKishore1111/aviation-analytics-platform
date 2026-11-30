from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.python import PythonOperator

from ingestion.load_weather_to_raw import load_weather

default_args = {
    "owner": "kavin",
    "retries": 2,
    "retry_delay": timedelta(minutes=5),
    "email_on_failure": False,
}

with DAG(
    dag_id="weather_ingestion",
    description="Load hourly weather from Open-Meteo into raw.weather",
    default_args=default_args,
    start_date=datetime(2026, 8, 1),
    schedule="@monthly",
    catchup=False,
    tags=["ingestion", "weather"],
) as dag:

    t_weather = PythonOperator(
        task_id="load_weather",
        python_callable=load_weather,
        execution_timeout=timedelta(hours=1),
    )