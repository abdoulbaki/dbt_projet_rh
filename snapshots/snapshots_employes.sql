{% snapshot snapshots_employes %}

    {{
        config(
          target_database='RH_DATABASE',
          target_schema='snapshots',
          strategy='check',
          check_cols='all',
          unique_key='employe_id'
        )
    }}

    select * from {{ source('raw_data_rh', 'EMPLOYES') }}

{% endsnapshot %}