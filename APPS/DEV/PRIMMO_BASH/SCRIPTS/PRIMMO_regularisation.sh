regularisation () {
		A=$(gum choose --label-delimiter=':' "Lister:1" "Pertinence:2" "Créer:3" "Retour:5" )

		case $A in
			1)
				psql -U ${PG_USER} -d $DB --csv -c "select * from ${SCHEMA}.regularisation" -o tmp_result

				if [ -s tmp_result ] && [ $( wc -l tmp_result | cut -f1 -d" " ) -gt 1 ];
				then
					cat tmp_result | gum table --no-hide-count > /dev/null
				else 
					gum spin --show-error --show-stderr --title "Aucune charge collective." -- sleep 3
				fi
			;;
			2)

			;;
			3)
				
			;;
			4)

			;;
			5)
				exec "$0"
			;;
		esac

		exec "$0"
}
