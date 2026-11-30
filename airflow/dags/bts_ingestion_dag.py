from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.python import PythonOperator

from ingestion.load_airports_to_raw import load_airports
from ingestion.load_bts_to_raw import load_bts
from ingestion.validate_after_load import validate

default_args = {
    "owner": "kavin",
    "retries": 3,
    "retry_delay": timedelta(minutes=5),
    "email_on_failure": False,
}

with DAG(
    dag_id="bts_ingestion",
    description="Load airports and BTS flights into raw schema, then validate",
    default_args=default_args,
    start_date=datetime(2026, 8, 1),
    schedule="@monthly",
    catchup=False,
    tags=["ingestion", "bts"],
) as dag:

    t_airports = PythonOperator(
        task_id="load_airports",
        python_callable=load_airports,
    )

    t_flights = PythonOperator(
        task_id="load_flights",
        python_callable=load_bts,
    )

    t_validate = PythonOperator(
        task_id="validate_after_load",
        python_callable=validate,
    )

    t_airports >> t_flights >> t_validate