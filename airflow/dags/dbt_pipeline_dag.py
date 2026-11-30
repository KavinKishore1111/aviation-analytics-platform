from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.bash import BashOperator

default_args = {
    "owner": "kavin",
    "retries": 1,
    "retry_delay": timedelta(minutes=2),
}

with DAG(
    dag_id="dbt_pipeline",
    description="Run dbt transformations and tests (Phase 5 placeholder)",
    default_args=default_args,
    start_date=datetime(2026, 8, 1),
    schedule=None,  # triggered manually until Phase 5
    catchup=False,
    tags=["transform", "dbt"],
) as dag:

    t_dbt_run = BashOperator(
        task_id="dbt_run",
        bash_command="echo 'dbt run placeholder — Phase 5 will fill this in'",
    )

    t_dbt_test = BashOperator(
        task_id="dbt_test",
        bash_command="echo 'dbt test placeholder — Phase 5 will fill this in'",
    )

    t_dbt_run >> t_dbt_test