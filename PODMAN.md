 1058  which podman
 1059  podman image ls
 1060  podman pull alpine
 1061  podman image ls
 1062  podman run -it alpine:latest grep -version
 1063  podman run -it alpine:latest /bin/sh
 1064  podman run -it alpine:latest /bin/grep -version
 1065  podman exec -it alpine:latest /bin/grep -version
 1066  podman ls
 1067  podman --help
 1068  podman container ls
 1069  podman run  alpine:latest 
 1070  podman container ls
 1071  podman run -dt alpine:latest
 1072  podman container ls
 1073  podman exec -it alpine:latest grep -version
 1074  podman exec -it modest_swanson grep -version
 1076  podman container ls
 1077  podman ps
 1078  podman exec -it modest_swanson ls -l
 1079  podman exec -it modest_swanson /bin/grep --help
 1080  podman exec -it modest_swanson /bin/grep --version
 1081  podman exec -it modest_swanson /bin/grep -version
 1082  podman exec -it modest_swanson /bin/sh
 1083  podman exec -it modest_swanson /bin/grep --version
 1084  podman exec -it /bin/grep -i -P '(?=.*(:|\b)target\b)(?=.*(:|\b)appears\b)(?=.*(:|\b)\b)' test.dat
 1085  podman exec -it modest_swanson /bin/grep -i -P '(?=.*(:|\b)target\b)(?=.*(:|\b)appears\b)(?=.*(:|\b)\b)' test.da
 1086  podman exec -it modest_swanson /bin/grep -i -P '(?=.*(:|\b)target\b)(?=.*(:|\b)appears\b)(?=.*(:|\b)\b)' /mnt/re-test/test.dat
 1088  podman stop modest_swanson
 1089  podman ps
 1090  history | grep podman run
 1091  history | grep 'podman run'
 1092  history | grep 'podman start'
 1094  podman run -dt -v $(pwd):/mnt/re-test
 1095  podman run -dt -v $(pwd):/mnt/re-test alpine:latest
 1096  podman ps
 1097  podman exec -it vigorous_meninsky /bin/grep -i -P '(?=.*(:|\b)target\b)(?=.*(:|\b)appears\b)(?=.*(:|\b)\b)' /mnt/re-test/test.dat
 1098  podman exec -it modest_swanson /bin/sh
 1099  podman exec -it vigorous_meninsky /bin/sh
 1100  podman exec -it vigorous_meninsky /bin/grep -i -P '(?=.*(:|\b)target\b)(?=.*(:|\b)appears\b)(?=.*(:|\b)\b)' /mnt/re-test/test.dat
 1101  history | grep podman > PODMAN.md
