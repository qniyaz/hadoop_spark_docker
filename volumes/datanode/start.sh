#!/bin/bash
hdfs --daemon start datanode
yarn --daemon start nodemanager
jps



