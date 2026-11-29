# demo of maukago, under 30s. runs in a throwaway HOME so your real go is never touched.
Output maukago.gif
Output maukago.mp4

Set Shell "bash"
Set FontSize 16
Set Width 1100
Set Height 650
Set TypingSpeed 30ms
Set Theme "Dracula"
Set Padding 20

Hide
Type "export HOME=/tmp/maukago-demo-home && rm -rf $HOME /tmp/maukago-demo && mkdir -p $HOME && cd /home/rayyanekaputra/Projects/maukago && clear"
Enter
Show

# 1. help
Type "./maukago -h"
Enter
Wait+Screen@5s /Where Go goes/
Sleep 1500ms

Type "clear"
Enter
Sleep 300ms

# 2. install: run it bare, it asks where go should live
Type "./maukago"
Enter
Wait+Screen@5s /Choice/
Sleep 800ms

# 3. pick a dir from the prompt
Type "3"
Enter
Wait+Screen@5s /Directory/
Type "/tmp/maukago-demo"
Enter
Wait+Screen@25s /installed go version/
Sleep 800ms

Type "clear"
Enter
Sleep 300ms

# 4. done, check it
Type "/tmp/maukago-demo/go/bin/go version"
Enter
Wait+Screen@5s /go version go/
Sleep 1s
