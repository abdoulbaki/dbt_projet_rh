{% snapshot snapshots_absences %}

    {{
        config(
          target_database='RH_DATABASE',
          target_schema='snapshots',
          strategy='check',
          check_cols='all',
          unique_key='absence_id'
        )
    }}

    select * from {{ source('raw_data_rh', 'ABSENCES') }}

{% endsnapshot %}