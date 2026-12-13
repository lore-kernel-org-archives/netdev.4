Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163626;
	b=eTktJofBMibnChF556mgM7ksYtsA33Q193nUc3TvyWXPHBK2d4wfmUun/5F/7N26hjhI
	 yAJ3UCN/zJqY6SCWzmFYPO1mvo8Wa4D6oiLHmeMtP7J0B+nP+oadCI30mUxlkYh51aJVn
	 np73zRBnQ6D2hTwXTl+cmvIIpipjPlSwNzWbTq7LYOhQbTJhZd79L/OtAXIDJv+vyxotW
	 Gbu4+9XQNGYHp1EjdqPBApKSWlROt3IYevPHXryN5aXbYUtLmLPrZrV2u94mrPNmVeQKQ
	 QiMJUFyO+FzMUNeglx285AfQmru+I2MlzCm3Ir3Sm+Z4xfG9umkIeEGq0dpZNOdCaIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N8IvLJ/1G7RznvYA0kiZU7mNSJCZbNdJEsF9VrJJk9c=;
	b=yPOFYT4C3N9zzk2EvRGMDfqvlSSuwyGus/cnFB/FWZKQLfwNGy/mw89ulqMXI3RlYbAY
	 yNT5ZpvHc5r5crDmbs19eMeEl7MUvLISQHJXZ4+e/9yseND9Pm/6M9QXz6tyvkbPPyfiX
	 pct5V68Ofh6Yv48oShPAezPpaYG58Z+TRGBkuZN4ANIAK673TG6vfpL83lET4KkNCxvnS
	 jHnrDxm+ebdYGrgbYLJWQDGRSYECjv1fnQ8CuaW0Of8UXapbdJXbvgbt8+jnRnTAtMpHx
	 egOJm6AF/K3vEx9dfNJDwrCJ/1Q+rlf9kiHFuh8dQKkobR9uLZiwz3oLBvIQ7cVayOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=yxn70zxA;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0128606A327
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 12:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0128606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=yxn70zxA
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55f19d45cf4so4667471cf.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 04:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797163624; x=1797768424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N8IvLJ/1G7RznvYA0kiZU7mNSJCZbNdJEsF9VrJJk9c=;
        b=yxn70zxAOFczcNU3NWeNRa5ujoqTT1zZBuX0aa9BNMGDW/sdNtV4KEj61MwYRGLgXZ
         4qRgFTkef8G/782RxdA85oGJb9fFSmPEDGpSd+OhA9Sg5yS7a5x42XHQ/WEMZLe5NFUI
         cIh9tGp+OrL73A6nkiCp9+xSD+iL0mnGffr1g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163624; x=1797768424;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N8IvLJ/1G7RznvYA0kiZU7mNSJCZbNdJEsF9VrJJk9c=;
        b=lomNtMzsJOVyYxbRWKQHjZX9fuNTYA2xC6uLLGDW7jPGEI+MV0HCJpcTlpDRuJu+MQ
         UHjrB/qlXStlSetu3VH2128vkAjKtBf4qs3FxPgAEM5j+/byQ9GPmsTNgC4QxhOmUgIh
         1wUlfBLEuDVvt2ZEN1xaIVk6VqhdVHkZ2Ywirro3G2XKZVnoGS/aLL8cWN+1utJZLvdv
         rmL6//MUVjcBhbYwCWuPzDDQcxAQIeSNoNurcG+Q3M9moqCEUDM4EBNrWJhzNyJzfNgT
         ARxHzXDWturpCitG/01zSHugEXVmTIaRQ7o0Xh51gDlVvAimQRHO1rJGonp7R790WYx5
         ZYcA==
X-Gm-Message-State: APuU4Z9Tn4BkfwzmQaA/E0s2zIlNW+O0wLdyAAS4sTHzWuC28fbAkmeM
	OvdEbUtAdkpo/l+cj8Z1jYsxNSPso357Jva8r+Ct6PC8j69FmoLTxxvnYrhn3rg8EOpdueJqa81
	ODLUGrw==
X-Gm-Gg: AZFdTZethwtSb0+L43k3w0JZMkuuQhfubFtJOwSWeZWxc6s99DSKlGtoyaFfQ8RYo3h
	4dkHFLzIqOlZodVxjcK4I458ni33tY79Nzd7DwMy6XA2JnaTZTsrghonjQ6QbtTvZh24TfEXgzh
	Z2RYWttttw85Q66tlkfaJI56bv806sWEVgUWSWDEWUv3nFiIIn7FIG8W3bqr0N4gOpgEuUu21gx
	Re/TFf6nWWXnUg0TtiUPrci9VkSZV2AcmMn54dTNRKEI1RiJFleAu0IYp/WUS6wx20os6ObgGC3
	/ENW0clihzJN6D+q5TMe1qKqYp/6kuC17isnTqInMBG8GzeGcw7BLNIz/JPyMUwSF3Uq0lv5Q3a
	HnxhftHaiXx7mS4LdEdexPlCWVm4C5K65yADLh9JiFqrGZNMuN20H/zyC8+0QTMI09PXUqHmzw3
	9i0JZWLoxAIJsQCKCTSVolZJhwbaNO7Sgv6kQYIFbb6Gdyuv1IOeL1N9IHfxEVxxo/KMNL93+sk
	JhwGZoBBmwlQygzZt52U4hYK80pjRQHkpY/uVgV/PqkMqNfiXvnnLgz3rYd5cSd8A2xQN8TAZS9
	8qh/oh0TrzxU4q3Gm/B5d6+iDFlXqFNtR+pRw9WE0Bg7Zf3wq/EmkmITGKXnEPuzzuaMuTrI1BN
	lh34Eapl/dOhV+yyvRw2x4SbigTT9DwwnOntxnCyAAIoXMWbYJgL/pqlqltgINg+HAadjo0zSJS
	+J2XGJIyOXWT7A3F1/bId4OhKcluxl3/fBgoNqxloAHPo79AL3icrcKsTZNZa9vt68mMYUhqpTe
	vWy4jr+VB5O
X-Received: by 2002:a05:620a:4453:b0:944:192:85f1 with SMTP id af79cd13be357-94afdecaf2emr728333385a.48.1797163624601;
        Sun, 13 Dec 2026 04:07:04 -0800 (PST)
Received: from tg.tail33bf8.ts.net (bras-base-kntaon1621w-grc-19-174-94-28-232.dsl.bell.ca. [174.94.28.232])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm139727685a.23.2026.12.13.04.07.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:07:03 -0800 (PST)
From: Jamal Hadi Salim <jhs@mojatatu.com>
To: netdev@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kselftest@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [RFC PATCH net-next 0/2] netdevsim: model a transmit ring and its completions
Date: Sun, 13 Dec 2026 07:06:42 -0500
Message-ID: <netdevsim_tx_ring_model.v1.r0.20261213064947@mojatatu.com>
X-Mailer: git-send-email 2.43.0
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

This is an RFC for a modelled transmit ring for netdevsim. The ring is sized
from the value ethtool -G already accepts; this feature adds an explicit tx
completion and a busy-return knob. We needed it while debugging qdisc requeue
accounting path debugging/validation where no in-tree device can stop a
transmit queue mid-list and hold it (example, see:
https://lore.kernel.org/netdev/QDISC-BA27.v17.r0.20261210000809@mojatatu.com/).
More importantly the code paths of interest involved offload which couldnt be
satisfied with veth/tuntap/lo/virtio.

Reason i am posting it here is to gauge if there is interest for it,
then i can polish it based on feedback. I should note i have other
netdevsim hacks - but i wasnt sure if there would be wider interest.
This is a test balloon.

Note: netdevsim stores a transmit ring size and ignores it, so the
transmit path has no ring: the stop/wake and NETDEV_TX_BUSY paths cannot be
exercised by a test.  The only backpressure today is the peer's RX ring,
which stops this device's TX queue and is drained by an internal timer, so a
test can neither hold the stop, choose where it lands, nor drive a
completion.

What it adds.

  1/2  the ring: a slot per transmitted frame and a stop when the slots run
       out; NETDEV_TX_BUSY for the race where the ring filled after the
       queue check, with the skb untouched; a completion that frees slots
       and wakes the queue; and a resize that quiesces the queues first.
       Two per-port debugfs files sit beside the existing fault knobs,
       tx_complete and tx_busy. The ring stays off unless -G sets a size,
       so the default behaviour is unchanged.

  2/2  a selftest to illustrate how to use this new feature:
       fill a small ring, check the qdisc holds the excess, drive
       completions, force the busy return, and check the requeue drains.

Why it may be useful: netdevsim already models the offload control plane
(TC_SETUP_QDISC_TAPRIO and TC_SETUP_QDISC_ETS with stats), and a real
transmit ring puts a data path under it, so an offloaded qdisc's counters
and its software fallback can be exercised on one device.
It also gives ethtool's ring resize and the per-queue stop/wake a test.


Jamal Hadi Salim (2):
  netdevsim: model a transmit ring and its completions
  selftests: netdevsim: exercise the modelled transmit ring

 drivers/net/netdevsim/ethtool.c               |  41 +++++-
 drivers/net/netdevsim/netdev.c                | 126 +++++++++++++++++-
 drivers/net/netdevsim/netdevsim.h             |  21 ++-
 .../selftests/drivers/net/netdevsim/Makefile  |   1 +
 .../drivers/net/netdevsim/tx-ring.sh          | 123 +++++++++++++++++
 5 files changed, 305 insertions(+), 7 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netdevsim/tx-ring.sh

-- 
2.43.0

