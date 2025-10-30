TARGET_DATE=$1

docker compose exec db psql -U postgres -d practice_db -c "SELECT daily_sales_summary('$TARGET_DATE')"
if [ $? -eq 0  ];then
docker compose exec db psql -U postgres -d practice_db -c "\COPY (SELECT * FROM daily_sales_summary WHERE summary_date ='$TARGET_DATE') TO '/var/lib/postgresql/data/export/daily_sales_summary_${TARGET_DATE}.csv' WITH CSV HEADER;"
echo "CSV出力完了"
else
echo "エラーが発生しました"
fi
