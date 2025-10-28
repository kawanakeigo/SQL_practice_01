START_DATE=$1
END_DATE=$2

docker compose exec db psql -U postgres -d practice_db -c "SELECT generate_test_data('$START_DATE', '$END_DATE', 50);"
if [ $? -eq 0 ]; 
then 
echo " テストデータ生成完了: $START_DATE ～ $END_DATE"
 else 
echo " エラーが発生しました"
 fi

