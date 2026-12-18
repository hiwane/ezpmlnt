#!/bin/sh
####################################################################
# HTML5 で廃止・非推奨となったタグを使用していないかを調べる
####################################################################

usage()
{
	if [ $# -ne 0 ]
	then
		echo "$@" >& 2
	fi


	cat <<- EOF 1>&2
	Usage $0 [-h][-c comment][-H]
	    -h: print this message
		-c: comment pattern (default: 's|//.*||')
EOF
}

OPTION="-i -E"
PATTERN='<(acronym|applet|basefont|big|center|dir|font|frame|frameset|isindex|keygen|listing|marquee|menuitem|multicol|nextid|nobr|noembed|noframes|param|plaintext|rb|rtc|spacer|strike|tt|xmp)([[:space:]/>]|$)'

while getopts hH OPT
do
    case $OPT in
    H) OPTION="${OPTION} -H" ;;
    h)
        usage
        exit 0 ;;
    \?)
        usage "invalid option"
        exit 1 ;;
    esac
done
shift $((OPTIND - 1))

if [ $# -eq 0 ]; then
    usage "no target files"
    exit 1
fi

grep ${OPTION} -- "${PATTERN}" "$@"
case $? in
    0) exit 1 ;;
    1) exit 0 ;;
    *) exit 2 ;;
esac


# EOF

