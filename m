Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711424;
	b=tgRCJzAqtm3cKM9MKqWor/lNOPVjjuP5UlXLBqPGUFzs3fn9NkvpktephvpRYJfAda12
	 k3vFI8D+u8d3Jb+rX5KmLQMXQu2xj2fJBi2tNAdQ32ln7Dk94CLDYYr6tI6bP4ZigJp/I
	 WQr1V6/pt12Wsbx6I+OVw+rt+JxEDWOqhv+IPA68wCoH+n9ce97X+7YmfrAyQpea4Cdr1
	 Nold28goVvUTZuuQzyCLgsrFliE7U2QGHPzp6St6WL9y2EmPQpTOdGsHUVUtcosDuzb+q
	 /oUwHYlM+csGHEw2Cel+odctoe9zt5HnMV7S4gV7NPBYLT1CLNc9R7WWpN1XCxEjMVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
	b=LxJWs4GUD9WDV7d/13SS2iBGDOkE3paUTAR9RUXajWVUD8MtE3IqNIO5XQ6ga4IHqwUG
	 qE2dRtbu3oO2XF4NW9TxRBYf6VUBe4buh3gfOC2v7eh5ekZwO89+R+L/7MrmeYlEYNkr1
	 E9tsbjRbLAArNEC8FefaS611gaR4zE7BYYsnJFV/a0nj+3tjzZJMXxEH2c+YVxEuQxfsO
	 OKJsMcFgi69n2HxgFrq0hCdxQYy7OCvg/OhOOaGATiGTGKTBPg9uiSR+A/2JDOD3siguw
	 yW4rjvHPyitiC3a7gwCqGU1RjoQEgUomjQmYPH/rAt2q/WhiAs3yJG5M/yMfdT8Cbsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O38o0uSk;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5523606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 20:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5523606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O38o0uSk
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a192844so442935066b.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 12:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711422; x=1798316222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
        b=O38o0uSko1o296cM+hXaQDuIu8qEc/l48wKCQXraNRFtfVUGDZcou1DOwq+OHQZLL4
         WYSCjXR+MTc3bwJNK7MEWrk+c8OsYV/UcvfexaAB1JkQGH3ouBxivK3WhkjQeFvRFUhX
         gPM3pB7lY7A3NWe3kWpegRvO+8HuLkQzjCGTbBu9oVCt/sJuIJ5sjmXf3r6WxgMmM7az
         W+4/zoeRF9JVp24t+DpgmyXYd2M+9PQOqeNs2ItueNW9uv3MU3GowxvVz/a8QdwW8qY1
         UL5wimUIrZIuGse5bK0RUReEN1KUmis2WWUPFi9iOkiVAYTbolqFaYL7IxvD3A/0pYPq
         Dchg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711422; x=1798316222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
        b=p5ts9iU9/M+m8x/HabYTKGw7zwt749lteULfy9RpX69mNuM1kPhO43Lz5YwjjJNHtx
         bW2jZrsv+zpSpVxKl3iXXna7bPcxCB5rJlwI7pZkVmaTifAvFsaoNBgYWDHuOwc/VR2i
         U3JlwcpiGwLGj1xw4xXGMD/kN9dQCyq8erbC26ZonGEVmaS0G6meVPC9JXQXDCbX7Pnk
         1aSxzlCt/2YrApHGg6bE6qnnLBkgLXO/S/56d6j4373nmdX3c5MZkdow7799+9GKbDQC
         41jhvnHpeuhmOcqfO9jAlRT8kP/HK0l3j5rxStrc/CPA3E/VDzXvn50z24TAsneaxuRJ
         OrcA==
X-Gm-Message-State: AB4q+uGSOoFsfckXvHo4n200asTSfvnPIGd7uD4tpthTwL5B0qMv7oMv
	EedeMexWqjS+GlY9q8bNRJshlTIiJkdhiRVYeepmPNnlBuzXqwYSil0GyIw1FWbKqAEUyF2JCWs
	bZpW6ZNSj
X-Gm-Gg: AZFdTZcp4XnQ1k9O376PMP9NdeqAhvIAEBeP77iakAcJ+KO1kzVCZYnjkLkdUoc3Lt3
	yhil6FbUHJuYtFuBL7dZ/Ct2+xpfeCC+Kp1lggARgQwsvE1zJvAWSH0xQoGXlan+lD3QtPa6nqH
	AJfk2NnyihGzAHg+bFZY1r9vc00LmS/vI6mGj3LCY+r+PuQCD+pCpj6G//hJB65Ssf4UyD9hNf+
	GjHnpOu6G2ZDd4QIAQgYlrNECqKhik0k4Ignrf6sUNv+jl/n7gVPKhBS/rpkv08I1qc6lGzrQE2
	sBGArte6fEeqoIwjdp63WTAy7Vx6Mm26YtI8cm3W7dEIWrKYGtNScxBpVOAhnweDZ4iO1qUl92/
	AvO2HdZRwTo5q3Pk1RUFSrLx/HaBHoVU9a2+MkV52+ziZpLLc97Zpoingmz6TGbqfof1vIPRAdd
	VxiL0ZxFh9CPtZeNWskSM7bK0vmFgci9CTxm63Q2K4QlJwf2y/Ry2KklARMF0HYut5vSc7pu8YG
	+EBFs7IuGMioxFjtLJpHqUA+WEwkFORgQvKDsR606UuKsmcOmAoxMoq/5qPDLZcHsKn0kUL8g0m
	fQGdnZKNGYE8mXgINs0CwGpnrrfDAwRE3J5QaNFtA9qBheSAZ1e4iC3Vc5byQ/iqvdTvTqEGMlR
	DVelvS7iAhq9QvaSoBhXN4ywAfZoqKQ2aRP7jetXcCY7Maq80biB2uPAWa81MuayGrwT1H63dNR
	pXP+zx2zy7fJdH0coo85abF5KAb4EdWIKZSLw4YJOhk8EJiXY6ijWu2GPADqR7zcxcEcxPDXs3S
	8difTfskLa2OMHFIB7hiB6m9oeYrEE7R1hbNoSKsEl4KkjNL7HWjl7U140A4g/bEh+yVzeLSQg/
	26Yzx7nxDkYuza5Evdk0W27/SM4xqDfKdg==
X-Received: by 2002:a17:907:1610:b0:c52:bd88:642d with SMTP id a640c23a62f3a-c599c6e3f3fmr140773166b.22.1797711421955;
        Sat, 19 Dec 2026 12:17:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm58060866b.54.2026.12.19.12.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:17:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 0/3] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Sat, 19 Dec 2026 21:16:58 +0100
Message-ID: <20261219201701.1672758-1-julius@bairaktaris.de>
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

When a netvsc sub channel fails to open, for example when its order-8
ring buffer allocation fails in a guest with fragmented memory,
rndis_set_subchannel() treats it as open and the next MTU change, down
or channel change hangs in netvsc_wait_until_empty() with RTNL held.
WSL 2 users hit this when the host changes the MTU of the guest NIC
(https://github.com/microsoft/WSL/issues/41622).

Patch 3 records which sub channels opened and falls back to one queue
otherwise. Patch 1 makes the channel count, the NAPIs added for it and
the XDP program references held for it agree wherever the count is
lowered, which the fallback relies on. Patch 2 keeps the RSS key across
an attach with one channel; the fallback, which keeps the channel
maximum for ethtool -L, is a second way to that state.

Tested on WSL 2's own NIC, with the patched driver loaded as a module
on the 6.18.58.1 WSL kernel (16 channels), 3 runs per case. With
fail_page_alloc making 6 or all 15 sub channels fail to open, the device
ends up with one queue and an RSS table without entries for missing
rings, and ethtool -L raises it to 16 and lowers it to 1 again. After
ethtool -L combined 1 and back to 16, the host gets netvsc_hash_key. An
XDP program attached while sub channel setup is pending is freed after
an MTU change or after the fallback.

v3:
- netvsc_detach() drops to one channel when open_chn is below num_chn,
  not only when cancel_work_sync() returned true; it returns false when
  subchan_work was running and failed rtnl_trylock() (Aditya Garg).
- netvsc_drop_channels() also puts the XDP program references of the
  channels it drops, which a program attached while subchan_work was
  pending leaked on every path that lowers the count (Aditya Garg).
- netvsc_drop_channels() lowers num_chn before it deletes the NAPIs and
  waits for one RCU grace period for all of them instead of one per
  NAPI (Sashiko).
- New patch 2: keep the RSS key across an attach with one channel
  (Sashiko: all-zero RSS key after the one-channel fallback).
- Comments that repeated the commit messages are shortened.
- Rebased onto net 8873630a6911.

v2:
- New patch 1: delete the NAPIs of the channels that a lower channel
  count drops, and fill the indirection table once the count is final
  (Sashiko: NAPIs above the granted count never deleted).
- Record which sub channels opened in netvsc_sc_open() instead of reading
  the vmbus channel state (Sashiko: use-after-free in
  rndis_subchannel_opened(), false match on the primary channel).
- When a sub channel opened, set the device up again with one channel,
  which closes the sub channels that opened, keeps the host's channel
  maximum for ethtool -L and gives an indirection table for one queue
  (Sashiko: ethtool -L cannot raise the count, stale indirection table,
  opened sub channels left open).
- Set the real queue counts to 1 whenever the device ends up with one
  channel.
- Rebased onto net 3e1ea6f1406f.

v2: https://lore.kernel.org/all/20261218155018.993217-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/netdev/20261114220358.5429-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  hv_netvsc: delete the NAPIs of the channels a lower count drops
  hv_netvsc: keep the RSS key across an attach with one channel
  hv_netvsc: fall back to one queue when a sub channel fails to open

 drivers/net/hyperv/hyperv_net.h   |  6 ++
 drivers/net/hyperv/netvsc.c       | 69 ++++++++++++++++++-----
 drivers/net/hyperv/netvsc_drv.c   | 94 ++++++++++++++++++++++++++++---
 drivers/net/hyperv/rndis_filter.c | 54 ++++++++++++++----
 4 files changed, 188 insertions(+), 35 deletions(-)


base-commit: 8873630a6911df9962469a69b7f36a73fb1a27fa
-- 
2.53.0

