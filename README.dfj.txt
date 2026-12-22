
Build the container and run the building inside bash run --it:

docker build -t kai-builder --build-arg UID=$(id -u) .
docker volume create kai-work
docker run --rm --user root -v kai-work:/work kai-builder chown builder:builder /work

 and :
docker run -it --rm -v kai-work:/work -v "$PWD":/src:ro kai-builder bash
cp -a /src/. /work/
export ENABLE_PROPRIETARY=true
export ENABLE_PROPRIETARY_SRC=true
cd /work && make kai-others # OR make kai-nam

After compiling, without stopping the container, run this to copy compiled artifacts:
mkdir deploy-kai && docker cp kai-build:/work/build_bin/tmp/deploy/images/kai-others ./deploy-kai

## Note!
If you get segfault while compiling legato-af or legato-tools, lower little bit BB_NUMBER_THREADS, at least 2 lower than on your actual machine. Seems to be an issue running in docker. Trying few times also helps
