#!/bin/bash

hdfs --daemon stop namenode
yarn --daemon stop resourcemanager
jps



