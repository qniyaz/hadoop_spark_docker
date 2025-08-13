#!/bin/bash

hdfs --daemon stop datanode
yarn --daemon stop nodemanager
jps



