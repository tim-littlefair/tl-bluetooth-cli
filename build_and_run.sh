set -e
rm -rf target
mvn clean install 
unzip target/lib/bluetooth-manager-tinyb-*.jar native/linux/x86_64/* -d target
java -Djava.library.path=target/native/linux/x86_64 -jar target/bluetooth-cli-*.jar

