#! /usr/bin/env bash

function at ()
{
  if [ $# -lt 3 ]; then
    echo "not enough arguments to bother"
    echo "USAGE: at a b c ~> b a && c a"
    return 1
  fi
  
  local target=$1
  shift

  local step=1
  for func in "$@"; do
    #echo "STEP $step $func" # debug

    $func $target 
    local err=$?
    if [[ err -gt 0 ]]; then
      echo "Failed on $func STEP $step: error $err"
      return $err
    fi

    step=$(($step+1))
  done
}
