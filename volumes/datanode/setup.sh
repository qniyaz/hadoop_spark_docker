#!/bin/bash
#This script will start nodemanager and datanode services

PASSWORD=hadoop
useradd -ms /bin/bash hadoop -p $(openssl passwd -1 $PASSWORD)
echo "Created user account hadoop"

tar xzf hadoop-3.2.4.tar.gz
rm hadoop-3.2.4.tar.gz
mv hadoop-3.2.4 /usr/local/hadoop
chown -R hadoop:hadoop /usr/local/hadoop
echo "Extracted hadoop files in /usr/local/hadoop/"

tar xzf spark-3.2.4-bin-hadoop3.2.tgz
rm spark-3.2.4-bin-hadoop3.2.tgz
mv spark-3.2.4-bin-hadoop3.2 /usr/local/spark
chown -R hadoop:hadoop /usr/local/spark
echo "Extracted spark files in /usr/local/spark/"

cp /volumes/hosts /etc/hosts

su - hadoop -c "cp /volumes/hadoop/* /usr/local/hadoop/etc/hadoop/"
echo "Copied configuration files for hadoop"

su - hadoop -c "mkdir -p /usr/local/hadoop/data/dataNode"

BASHRC=/home/hadoop/.bashrc
echo "export JAVA_HOME=\$(readlink -f /usr/bin/java | sed \"s:/bin/java::\")" >> $BASHRC
echo "export HADOOP_HOME=/usr/local/hadoop" >> $BASHRC
echo "export HADOOP_CONF_DIR=\$HADOOP_HOME/etc/hadoop" >> $BASHRC
echo "export PATH=\$PATH:\$HADOOP_HOME/bin:\$HADOOP_HOME/sbin" >> $BASHRC
echo "Set-up environmental variables for hadoop"

su - hadoop -c "cp /volumes/spark/* /usr/local/spark/conf/"
echo "Copied configuration files for hadoop"

echo "export SPARK_HOME=/usr/local/spark" >> $BASHRC
echo "export PATH=\$PATH:\$SPARK_HOME/bin/" >> $BASHRC
echo "export PYSPARK_PYTHON=python3" >> $BASHRC
echo "export LD_LIBRARY_PATH=\$HADOOP_HOME/lib/native:\$LD_LIBRARY_PATH" >> $BASHRC

echo "Set-up environmental variables for Spark"

su - hadoop -c "cp /usr/local/hadoop/share/hadoop/tools/lib/hadoop-streaming-3.2.4.jar /usr/local/hadoop/"

mkdir -p /root/.jupyter && echo "c.NotebookApp.notebook_dir = '/volumes'" >> /root/.jupyter/jupyter_notebook_config.py

