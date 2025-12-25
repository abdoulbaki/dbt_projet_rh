{% snapshot snapshots_postes %}

    {{
        config(
          target_database='RH_DATABASE',
          target_schema='snapshots',
          strategy='check',
          check_cols='all',
          unique_key='poste_id'
        )
    }}

    select * from {{ source('raw_data_rh', 'POSTES') }}

{% endsnapshot %}