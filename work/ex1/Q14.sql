SELECT st.store_id, a.address, c.city FROM store st
    JOIN address a ON st.address_id = a.address_id
    JOIN city c ON a.city_id = c.city_id;