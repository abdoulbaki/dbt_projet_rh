{% snapshot snapshots_departements %}

    {{
        config(
          target_database='RH_DATABASE',
          target_schema='snapshots',
          strategy='check',
          check_cols='all',
          unique_key='departement_id'
        )
    }}

    select * from {{ source('raw_data_rh', 'DEPARTEMENTS') }}

{% endsnapshot %}