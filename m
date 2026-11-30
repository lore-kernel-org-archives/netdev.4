Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015256;
	b=UZSz/c1i29g3s0F5wfHl8wpd+yXpmzmBeHewVV5DSVS1HUmqDTZx4WZPgDQx6NGjANz2
	 C4ZgL127IN665g3EANEX13PMlhpSECdqlYODfAs9QuWSvdgTiJnlQybYyzDM3vJ9EBIPi
	 v5UeafqqfzONSs+NT1A/wDWYRGpYh3+QEBG0oCqZXM1rP2+Tf+Ee4SvmVa5BQzXatYwuf
	 8Vp5Z25rrm0Y8OLv3hSROxpPAf9EmbPU8OVAv1sBGkk+bpjtHEdPktFaKSIkflFd5AzLA
	 kyXMQ3L6OySR2Pa/kt7BwDScO2XerW+GqVibKmVrcdyClMAYxX8moNY2KVkjvQpAxcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+ipvQ1ru0Ak/gW59wqE+lg5pLKq/R9GPYSwS0rk8o1Y=;
	b=y1GyfjC8ahhwwMuRR+S67JUE5pyMj+7tfuHe+0X6+X5zNSuuo7uxX3PjhG/ddlOvgzl9
	 k6M1xcE41Xk+ix56vSgyjYfnHwRg+262julImdZgONuaycofJ1qUdT7cWioekuICoyi97
	 e1nTiGZW34NQwp/qFu7yuYx6SFLNz2I8LAhc1UKEbfdemlJlwZbiLcQLhf8L1iENsenQJ
	 CzmMvUH8dL/FxqlnlweKGvX41tlUcmZya8AcdJxvlcg7ChjstCMDRI+h2paCTMlZSkm9w
	 u+aY5ZV1ZDGo41AGmHb8LhVFg48jMhQ4v45oWMGp/1MkjFii4d0Fp/bO6QulYc+Bg9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVWbmOV0;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25364606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25364606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVWbmOV0
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b0d126f631so85329577b3.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015255; x=1796620055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ipvQ1ru0Ak/gW59wqE+lg5pLKq/R9GPYSwS0rk8o1Y=;
        b=eVWbmOV0oJmuFmTLwYmr6AQfD3b6YBudDgI2IEiOdangkZcvRoYk2I3BhVID0HcqI6
         YCzh/s+LqKPj8QFlyclulOrrno6Xdz4mP+s7nZpgzaxX520zyDsr1bf05Gk9sHgeVjH+
         g6IEN8JcwbtBZcdBakhXduA2K7Vub2xgj8rqlim5Egyies3nZdx+HbckzbuOUeP0gjF2
         tWWq7cjHm2BAzktMpvYzsoOqebScioOumyTKj505dSLZqp5zY1KgOXIxl+fBgTKP5P+g
         rL7c/ffFPlKenjwLx4CGwe+BNchtUxa8xq2BftWqzR/7ugkS1zGY6h51nKqFtaRejqRv
         985w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015255; x=1796620055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ipvQ1ru0Ak/gW59wqE+lg5pLKq/R9GPYSwS0rk8o1Y=;
        b=J25HfNpqvr/TbbohtypdcpXXqa3XRWQ7Cjnlj00MzfDDM7AFbEhHTtvJofq5aVnoUW
         VbOMQ+8thU1Lq5DLOVcFkkM68RC+MLxduKo5ebJKHevMUxFLgBrOLxvFiQziynaxBMhw
         /rYdtFFNTCvoGLNDkoKmMoi6bQn6Qoyxs3RUBguWBXXOAAoudTYMlOTgmgXlTJlS/DIT
         dL7Fx6GIgYmS0iZEUYGR6ldBpC+ja1OJVr8OqK5fO+ZQCJrXUwe4kuKS7maghTj+enV3
         6uDFpNxzw+a8Tf5OyNLJ9ZZKRQBGQI0XmYHA1iQ2xIGB+hXGqUGn72U+/4yu09hzOO55
         4F4A==
X-Forwarded-Encrypted: i=1; AL+hErHQROsD8RFA0PZck0qiwA3lIz2Xu10nJud3PVYGD/s3MZbFhEWDTrVCVPWhF2ym3yrZl1UbZlY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oEwj6cesC2AqEM4z5+xViHXW6mdL9X50+5svwaJHDvZ/Yaek4
	90hQwA5wYDBevOJyPHVi2GtjiI4972nUf7nnShWwYTp4OUZSyI7bm2ra
X-Gm-Gg: AZFdTZe/3JWqpw0z53gucfXJMpQZXIeGySC/L0Q6uS9Du9hJN1SP8H1DBH1Kk3KeSxe
	s9gwgI+LSILa0hZz8fUc/RdAANbVoBGIV7w/RzYZX4oeMsXehz2XIxgLsan8YMlfNSIT5saSx1M
	+YFJRl+QjVEYja3Ot2p4ki2UoXoPsR9LmEH9GdqTeuOifD5NCBdR7HiNdAXZS9U5F27SONoJPOr
	gq/5ixkfQor6sfx6u2kKzQt6Qrc14vcSb2QGK0Xdj8W9n6NN2AdjQEQFgI1j9kXMoMzXR9Qb9NP
	iXlOq8maCbfKIV8d0S/WVFEpvfguWC50aDv11J+jzQsaRapDs0oGh46CSJJMtqw1tNfVLUib5P4
	Rufyv/x1c1lcKUMvm4FfuaFFKiLOi6jPUJBaW5dGVfCxG7/gpfXcfzLfndqQJqFr8UPzTw0oraP
	RD/kRvNPVknDztHdebdC0PsKvF3adX5ZOlJGVGxtjB7mcbKtN30GQkdVAVKG+CJgLyFr7xgT+pZ
	zdztdYqZaJu0LX1sG6IKXCsF4UzR6srUYJWZ2X18ZAO6tA27wWAMFzqWml5EKHjnDl8gTfwVL0B
	BhTHmzltVU/uAspdrfusfSeCrNri0HzcG/UOXAmpozQrZiTyxczkk5bMgGu2QOoTf0Kn4rAkDQ=
	=
X-Received: by 2002:a05:690c:4a05:b0:8b4:f721:fd62 with SMTP id 00721157ae682-8b5204e1c88mr123810927b3.48.1796015254998;
        Sun, 29 Nov 2026 21:07:34 -0800 (PST)
Received: from VPN-156-19.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm126540357b3.12.2026.11.29.21.07.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 21:07:34 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	kuniyu@google.com,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	tpluszz77@gmail.com,
	brauner@kernel.org,
	alice.kernel@fastmail.im,
	kylebot@openai.com,
	joe@dama.to,
	leitao@debian.org,
	xudu@redhat.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/3] udp: Fix bind conflict check bypasses
Date: Mon, 30 Nov 2026 00:07:26 -0500
Message-ID: <20261130050729.893-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

An unprivileged user can get a UDP socket bound to an address and port
that another user's socket holds, in a state bind() would have refused,
and receive that socket's datagrams. This series fixes two bugs that
allow that, both through the bound device, and adds a selftest.

These are sibling vulnerabilities of the TCP one fixed by my
commit f675070191f2 ("tcp: Fix the SO_REUSEPORT bind cache admitting a
conflicting socket"). Both predate git. They were discovered during an
LLM-based audit.

v2:
- Drop v1 patch 1, which commit d77700039d09 ("udp: only quit inuse
  scan early on identical SO_REUSEPORT sockets") fixed, and rebase on
  it (Willem).
- Patch 1: take the socket lock on IPv6 ping, raw and L2TP disconnect,
  which now writes sk_userlocks (Willem).
- Patch 1: move the VRF behaviour change from the notes into the
  commit message (Willem).
- Patch 2: read the device of the socket being bound directly and load
  the other socket's device once (Willem).
- Patch 3: keep the SO_REUSEPORT tests and update the commit message
  (Willem).
- v1: https://lore.kernel.org/netdev/20261120174341.35873-1-juanagusnicco@gmail.com/

Juan Agustin Niccolini (3):
  udp: Keep the bound device on disconnect unless connect() set it
  udp: Ignore a connect()-set device in the bind conflict check
  selftests: net: Add UDP bind conflict tests

 include/net/ipv6.h                            |   1 +
 include/net/sock.h                            |   4 +
 net/core/sock.c                               |   3 +
 net/ipv4/udp.c                                |  55 ++++-
 net/ipv6/datagram.c                           |  35 ++-
 net/ipv6/ping.c                               |   2 +-
 net/ipv6/raw.c                                |   2 +-
 net/l2tp/l2tp_ip6.c                           |   2 +-
 tools/testing/selftests/net/.gitignore        |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../testing/selftests/net/udp_bind_conflict.c | 228 ++++++++++++++++++
 11 files changed, 317 insertions(+), 17 deletions(-)
 create mode 100644 tools/testing/selftests/net/udp_bind_conflict.c


base-commit: fad0d57b12f6979bc0127f0a4f704c6d7177ca78
-- 
2.43.0

