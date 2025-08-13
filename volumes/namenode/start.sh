#!/bin/bash

hdfs --daemon start namenode
yarn --daemon start resourcemanager
jps



