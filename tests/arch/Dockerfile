FROM archlinux:latest

RUN pacman-key --init \
	&& pacman-key --populate archlinux \
	&& pacman -Syu --noconfirm --needed base-devel cmake diffutils ffmpeg

WORKDIR /workspace
COPY . /workspace

CMD ["sh", "tests/arch/run.sh"]
