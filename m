Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807383;
	b=bY1VvhnbRPkeu4k9yTSRfazaNbCtQtkf/HezdsqvhuPQd5AwX6iiBix849/1uSBBRPz3
	 seu2D0P6Wz0IAAm0BhvhjfgMbb1adw/9NTSTJcVuXQ8uWLy1XdI1uiIcxMXbEH+UaJqIX
	 6ybG1m2z7MqhhXzUI5Wnak5f1U0xQZQaiDKNNOyM+TZd1Dq++/1fPeQJtvlPxx+ptgWBL
	 yhzNUeF+xjMTH3E2oqAPMTBSDAAJ7NwZIGfOFJj5+LDy3cNW0Z/X5rvMtI69MewoIrBcd
	 g5/9SHxioYTYe3gsOj0EBSkU2Wn/+kUju+JuxEcFTkuZb64pf9SkiIDTkKGS7BNc2SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=c/vA/dz2SWOr6ABfT2ywSkHkvNxkITfZvmaaR8D8ubg=;
	b=0ygFNcj55e7hM2VjMVpROPHJBj76/GcPyjVYwv6WATG4rlqq7XkvcaSVbEDyPFHA5yZS
	 muXgzjJaEqbh4aG5GSIrH/Y4AGUrc306XrLcls+HwjUm7dzOfa+Gqk/H/yyFEaNe3UNJ8
	 R+KNifNUFlqe9Rnq+qfxhYZgjuHMCSl2zXAR42D+dwpHGQgv8k9OUVJ02bRP4heEp1WvG
	 PgXij3O3OfhtaSfRPHOHcHb6V8MKCAd0svD8DKcIcmweaR+vwwrjLqFe6E/mmbTaYvqhl
	 HVJZSLhZG69W5zAUKOqYWXh5rgA+B8lLejbXi+ex4DSS5hQYGRFAD1fEE5tYl0HDtTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pISDCG6v;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74833606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74833606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pISDCG6v
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so971543eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807383; x=1797412183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c/vA/dz2SWOr6ABfT2ywSkHkvNxkITfZvmaaR8D8ubg=;
        b=pISDCG6vIkDwkIdFofyHgQVTbCs+cvZ4aTkCkDvEazez2E8QSi7DcsiHvR41H78lt4
         C/86Dn18q5t9ArBVMHbwLiT6zNEH6NT3gAwQWb0FAB+bkb5f1UJddlAqyidHG+oKGRdI
         0hEGRA2KA7jGHDwWIshmjSDaIK35oULFEYNwftjERHcMYaQgukMBzGHlxBIe5ctnKKxT
         3tTrptHY8nTzjG+pxjQ+XIoSMnBdMeDzT+pWxmA2ekZUlWcZSuAtUt2gcDOSxFvLHMHe
         CftT8vJ0hyP3xzjZO+u55nbrbfgjGgHUbCf4AlWMS6FoPY4h00tHSULZ607qT6Re5wL0
         pG6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807383; x=1797412183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/vA/dz2SWOr6ABfT2ywSkHkvNxkITfZvmaaR8D8ubg=;
        b=o376eAEI5YLtNicP+zoYr49J1ZatNStAJbdntDOHbg58ewmY+2GO08fynee2z6oLmm
         dVjitkefMEGdGfO42JZ23YU15gCdwB7cFpOxDRumk5o0fOtouU3n1HhQiQmvfQbzhs48
         LdonmO3YEve0K0gpy4NulYQO6OoGdoboRpnMa+NVu8LHyfsbCbEnXmX+p+P8CyFIXFLt
         FunEu65QrW5czRlwfoBX6YLX2Eed5EYSwSqCWzLzYglyZgeXW4IPPGyBirdR2b31vuaS
         nwzRTQ/q32uJFtm4/Hc4b10mERMPFDfdeg2OysUX9BMV8M4y1KDE6dkvCNpPjxKOdJ91
         bNYQ==
X-Gm-Message-State: AB4q+uG8s1VkWRnNjqe++k+6gUDHDBERoka3pmK2G/MVyXWk9DIWVXfq
	uMj32JlTSLCqNpYfpQJTxTRBBirMEAIVq0BrK/HEO+tcPupp2Lt6+nY7
X-Gm-Gg: AZFdTZdrhmjAd6fSJh/tAZX9G+jo7Hn1Z/YuuhAGDOHD8yjivLG8TGhBW1LgfOi0RS4
	Lt+hDWYbu0xXy86mCfiWi2Gxhh3Ql2KCb2DkzMM+f9STxZEaBfNd33UDXcrhm12ZP4ZGTSmIFmG
	+TLk+Rzp1npUzNR7xorSOxC+SUVTsmhYV5vAg48owMV+NlNlxJBxOfdTAd3xEeLq83+oxNj3dJk
	0zR9Urk4nEmz4i9GqgFWIgP6I2IZp8McfzNKuntC01bz8wD62eF/vJJ8LkU9HKcm1voym5VgIHs
	GI6AWKooPoKwZZfzIeXYSTkOcc3hsnhPaWCTuYzeoFhsBd1TNvcH+U1tcddMq+qqOAgspwjk3f8
	ToW5B8CCp9vuK7dT4ncT78h6KLJxAHfST1frfv7im82J0hbbGElMJ0MqFc+cWulVadC0uh0I25M
	zHPQrcfylLddvA1NqzWOZL0DbwHU/HIhEI1jnRaM5+kPsjUTcHY0M10R7W1a+NOAHY1E1sz06Wu
	2gx469o2tyRmsU6DlE2akIZObquiR1dIFqr12gfJzUsUXh2X77KvrLGj4NlgwwA21B1Cj6+KnU3
	gUMrIeR9KbCTvFaxE0JabsgD/3D/+s2AHNXx+Tr9HCpVv/AdqNmx/vK3fVZ8TY7MqscgqgIS22L
	wLvYgdHgpLFeeCDz1DXVKdw74AtX6B8Mh6pd6nqefqXkMyuWumfznMZS02X/G9tNTc+4hSjcMzg
	==
X-Received: by 2002:a05:7300:c00b:20b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-389bc378163mr2079645eec.28.1796807382533;
        Wed, 09 Dec 2026 01:09:42 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befe690csm5812060eec.28.2026.12.09.01.09.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:09:41 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net-next 0/8] xsk: reorganize struct xsk_buff_pool
Date: Wed,  9 Dec 2026 17:09:25 +0800
Message-ID: <20261209090933.58563-1-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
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

struct xsk_buff_pool is shared by the application thread calling
sendmsg()/recvmsg() and the NAPI thread doing the Tx completion and Rx
processing, but its members are laid out in the order they were added.
As a result, read-mostly geometry fields that every packet needs sit
on the same cache line as fields that the other CPU writes.

The worst case is cq_prod_lock. In copy mode the skb destructor on the
NAPI CPU takes it for every completed packet, while the sending CPU
reads unaligned, tx_sw_csum, tx_metadata_len and addrs from the same
64 bytes in xp_raw_get_data() and __xsk_generic_xmit().

perf c2c on net-next shows this line as the hottest shared line of
the whole xdpsock txonly -S run:

  cache line            : xsk_buff_pool bytes 256-319
  local HITM            : 2476 (15.9% of all local HITM)
  loads (sending CPU)   : +0x27 unaligned     69.2%
                          +0x28 tx_sw_csum    28.0%
                          +0x24 tx_metadata_len, +0x25 cached_need_wakeup,
                          +0x30 addrs, +0x08 chunk_size   <3%
  stores (NAPI CPU)     : +0x38 cq_prod_lock, _raw_spin_lock_irqsave 99.99%

With the application thread on the other NUMA node the same line shows
1394 remote HITM at roughly 380 cycles each.

After the series the pool no longer appears in the perf c2c HITM table
in either mode: the cq_prod_lock line is only touched by the NAPI CPU
and the read-mostly lines are only read.

This series is derived from the previous work[1] that was discovered
when implementing batch xmit. The whole idea was originally from tcp[2]
which is beneficial for different workloads.

[1]: https://lore.kernel.org/all/20260415082654.21026-13-kerneljasonxing@gmail.com/
[2]: commit d5fed5addb2b ("tcp: reorganize tcp_sock fast path variables")

Benchmark
---------

  Host      : 2 x Xeon Gold 6330 (Ice Lake), 2 NUMA nodes
  NIC       : ConnectX-6 (mlx5), 100G, rx/tx ring 4096, queue 0
  Workload  : xdpsock -i $IF -t {-S|-z} -s 64 -q 0, 5 s per round,
              10 rounds, mean pps over the 10 rounds

  copy mode (-S), application on cpu2 (remote NUMA node 0)
    before : 1189320 pps
    after  : 1265621 pps
    delta  : +6.4%

  copy mode (-S), application on cpu30 (same NUMA node as NAPI)
    before : 2263538 pps
    after  : 2289144 pps
    delta  : +1.1%

  zero-copy (-z), application on cpu2 (remote NUMA node 0)
    before : 16.82 M pps
    after  : 17.50 M pps
    delta  : +4.0%

  zero-copy (-z), application on cpu30 (same NUMA node as NAPI)
    before : 19.99 M pps
    after  : 20.38 M pps
    delta  : +2.0%

Jason Xing (8):
  xsk: drop unused control buffer fill helpers
  xsk: group control path only members of xsk_buff_pool together
  xsk: group the read-mostly members shared by Tx and Rx in
    xsk_buff_pool
  xsk: group the Tx read-mostly members of xsk_buff_pool
  xsk: group the Rx read-mostly members of xsk_buff_pool
  xsk: group the members of xsk_buff_pool written by the zero-copy NAPI
    threads
  xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
  xsk: group the Rx read-write members of xsk_buff_pool

 include/net/xdp_sock_drv.h  | 17 ---------
 include/net/xsk_buff_pool.h | 70 +++++++++++++++++++++++--------------
 net/xdp/xsk.c               | 50 ++++++++++++++++++++++++++
 net/xdp/xsk_buff_pool.c     | 12 -------
 4 files changed, 94 insertions(+), 55 deletions(-)

-- 
2.43.7

