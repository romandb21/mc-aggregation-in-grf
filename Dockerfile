FROM nvidia/cuda:11.8.0-cudnn8-runtime-ubuntu20.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get --no-install-recommends install -yq \
  git cmake build-essential \
  libgl1-mesa-dev libsdl2-dev \
  libsdl2-image-dev libsdl2-ttf-dev libsdl2-gfx-dev \
  libboost-all-dev libboost-python-dev libst-dev \
  mesa-utils xvfb x11vnc \
  python3.8 python3.8-dev python3-pip \
  wget

RUN pip3 install "pip==23.3.2" "setuptools==65.5.0" "wheel==0.38.4" psutil

RUN pip3 install "gym==0.21.0" --no-build-isolation

RUN pip3 install pygame numpy opencv-python psutil absl-py six scipy \
    pandas joblib matplotlib scikit-learn tqdm \
    tensorboard jupyter

RUN pip3 install torch==2.0.0+cu118 --index-url https://download.pytorch.org/whl/cu118

RUN pip3 install stable-baselines3

RUN git clone --depth 1 --branch v2.10.2 \
    https://github.com/google-research/football.git /gfootball

RUN cd /gfootball && pip3 install . --no-deps --no-build-isolation

WORKDIR /workspace