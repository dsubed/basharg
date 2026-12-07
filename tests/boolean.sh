

source ../src/usr/local/bin/basharg # source the bash arguments script

basharg.add_argument "-v" "--verbose" "Make me chaty"
basharg.add_argument "-b" "--boolean" "A boolean flag"
basharg.add_argument "-c" "--character" "A Character"
basharg.add_positional_argument "username" true
basharg.add_positional_argument "password" 
basharg.parse_arguments "$@"

# basharg.print_arguments

echo Verbose: \"$(basharg.get_argument_value "--verbose")\" :username: \"$(basharg.get_argument_value "username")\" password: \"$(basharg.get_argument_value "password")\"