synchronize_repo()
{
  for dir in *
  do
    if ! [ -d $dir ]; then
      continue
    fi
    cd "$dir"
    echo -e "\e[43m\e[30m$dir\e[0m"
    "$@"
    cd ..
  done
}

invalidate()
{
  eltex-vc cp $1 && eltex-vc list | tail -3 ; rm $1
}
