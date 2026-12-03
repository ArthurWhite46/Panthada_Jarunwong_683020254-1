






select
    row_number() over (order by product.product_id) as product_key,
    product.product_id,
    product.supplier_id,
    coalesce(supplier.supplier_company, 'N/A') as supplier_company,
    product.product_code,
    product.product_name,
    product.description,
    product.standard_cost,
    product.list_price,
    product.reorder_level,
    product.target_level,
    product.quantity_per_unit,
    product.discontinued,
    product.minimum_reorder_quantity,
    product.category,
    product.attachments,
    current_timestamp as insertion_timestamp
from {{ ref('stg_products') }} as product
left join {{ ref('stg_suppliers') }} as supplier
    on product.supplier_id = supplier.supplier_id