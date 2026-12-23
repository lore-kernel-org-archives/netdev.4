Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998839;
	b=DH8hrRbdu6TKOEGsNdiIfaosbFCMFgorAK5BGGorq2VPod9IOoZlmfMg+66+z+7HCkw/
	 h44uSt9uATzt7CdNcvA7efKkA/rEo1GylWMKQ64icEFeHrZa18aPjbS2llXI8kLF+nRem
	 p873ruKPna/vTajbcvKTSmI9e3+7PteNY87pgJSwXtUh/LEYUZcTS7oTT9QfRc+zAbfSe
	 fQjYri1Sf2+WC1m0qGbiiDMz2pU05ZulcVvffZAi9GCfJwG3hhD19SZXZUkFO7DqPGJ04
	 Rkg6SVR75NrCv0u5K5nH8NICmqxeUa40V0UgNb7vsnCzMWxOgIKI1mAMMcPsN2jPVzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QggbrREWnKdOGwYDAlJZqj7soldV3+e/bs2chvFSExo=;
	b=blv2rZuU2OpRbGs6/N8qrIYkf5tc5hPHUM0IVOqxOBaZEbdc9F3xXX7DDYTd4X4dtK8Z
	 Pfwtk3oJUzLL1ChCdgCnv6/kUzTsJ+kA35Q6rxcKymBhANSHuoDu8ZnZxIinVllLjyeIL
	 CySKqepEmazW30BvQ6lOXpmtQ9ClUg708WqV2SRj2fYUQrEFfireAgXX+/w1gQnmQI9iC
	 A+OJ1MmF3fvHhPScVZkZLG9c9vyWE30HI72iM79g2mZ6G/mF1B514S7/5MYc6NW7vCuN1
	 Cg7R7Suy0CbpQ8z+sRIpCQHqLMVk0aaMc24qsktsFME5TASzxIbTh3WZy29T8N67gaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vda44qQs;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E639C606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 04:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E639C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vda44qQs
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3355909eec.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998838; x=1798603638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QggbrREWnKdOGwYDAlJZqj7soldV3+e/bs2chvFSExo=;
        b=Vda44qQsg7hoX7EyT+y7EMksoMRWYcDpiGaG2x/YSae1SjvMd5xLr/fIJpw59J2eVZ
         W3MjeRTJ65ennWVLdbltr99DAgZLluhl36BZZ4B/MehqQTKCGKd8mXG5SYj18gUW0oEv
         xdOeqVsBJBbkflsLp34VZPRrUp0ndzVDUR8qARP2mxBILp0Ig7H9i6Giz/xINWjM2d+f
         QHTV/pTErLmgdjcV7YNKq5xsRkvw+wUhsi0YQXs9qFfFUJJtNbGlldyhNJS5r+0+9YXa
         ovSGE2QU3yeCBtbemMElyIJSlAD0EFt6qgyQP0lVDoAtU8N6kFg8u9cYm7gAJgtrwMvW
         /6rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998838; x=1798603638;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QggbrREWnKdOGwYDAlJZqj7soldV3+e/bs2chvFSExo=;
        b=m05pxGA2FkFDo9ovqisW44964yC9VcqBzyM9K1BRhdP8M/1BPsfBCSjON8sYjuLAwy
         nr7bR+xdUn7+ek+66ef77WpyN46ktmGX2zvobWeGTie+Gevz7R7QAsLD6YC1vLChVXVX
         nsqFQilbjwvjjvMQlwzlgjXDxABGCrzDiCtPAQd5CgbszA0e61tkx4odif62Rx7fYDYl
         0ZG3d+dOfAtZ4P9uV+lwntHylewU7rbkboH8YLyuZa1NGE/8ezYR94psSLR3V81adM8c
         psd1UU6Th8jvgJudohJk/PTW1orGY/qHwrNXD23KC6azg8Dgaa47i59fSRgp/0S00uC+
         S/dw==
X-Gm-Message-State: AB4q+uF8nEhiUKXa8jeOo3wGatYACPiTX4UIwi9ocTeENLvvYFDUMaRF
	IXkNMO1YHmwYa0On8IIvErvc57HRs5tMwbSDFlVxfw83J6m6DE+x3Otdtc0D+uqOhHz9+WIW
X-Gm-Gg: AZFdTZfN2Ye+XSYfTNIl5gI80KFDuj2TKuZ+OBdv129p3hqA6GXjMCap+zyb6IQhXEo
	Yc5lDgE7mXVYyYUZG3/5ghbO1o1zD83ayGxNtqN3qG6K11DBPC+Rw+TbQp9vD5zM3YMPQtGo/j8
	0BDy8Pv6K+0xM/rJEHhjiBH3bm/rWRoDAxrPXEUzMHT3h5TTcST/ZibLN2EtGC61Ylf6VHTCssS
	dfYdDvcAtmS1Z9Bq5r+bl/fL5AlB3vxPT6siMK/GhYaAb2BIuCHr/MXpEpADfClyQEkPloor1J6
	4P/ciNexeUuzml7yTwUHz9DlPTu7yNsKeVpIdEcKiag9X7Jd67IGQMV7uCP7ZMVaW+fncMgsXZ5
	lt5XX/Ael1o7tKCv7f3mhxWq8/dDFD8mzdF159P9dMu7T2BMlYNmtQwgkuwsIgdZ+vV/TQMlxM2
	eVIG8ODCTgZEI/nHtSYPf2IJ7LgJaarUZPPDdC1DelHDsGImyo9Iuaxf3NNwHRAKnkKlyzA37ar
	qVKUCWdb1c3mPQYmtaHj32NCo8ERaLpsHMx/A06n3VYz9gP4vQEVCmjzCiLOGUyqc9xiFpWO3he
	vBTDGeQRmM5wxVcOd8UJwkCdzppcMwPT0GuLH8zsZBXz8Mt7ViKR5A4vMc/q83Xs9ZzEqT/ylyA
	JqmhxiMPSIYWwZCKtT1CdbDN7d7OgGygW
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr3843175eec.31.1797998837754;
        Tue, 22 Dec 2026 20:07:17 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([117.20.155.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm32661911eec.4.2026.12.22.20.07.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:07:17 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	wangliang.w@bytedance.com
Subject: [PATCH net v9 0/2] vxlan: reset the remote's dst cache when snooping moves a MAC
Date: Wed, 23 Dec 2026 12:06:32 +0800
Message-ID: <20261223040634.68930-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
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

When a learning VXLAN device snoops a known MAC from another VTEP, it
rewrites the remote's IP address in place but keeps the remote's
dst_cache and remote_ifindex. Traffic to the moved MAC can then use the
route cached for the previous remote and be blackholed. Patch 1 updates
the remote the way vxlan_fdb_replace() does, under vxlan->hash_lock,
and compares remote_ifindex in the early return only for link-local
sources, so a dynamic entry keeps its "via" device and a static one no
longer drops the traffic of its own remote. Patch 2 adds a selftest.

Results on net with 1, 2 and 4 CPUs, per selftest case (move behind a
router, move to link-local, dynamic via, static via):
- without patch 1: 0/6, 0/6, 6/6, 0/6
- with this version: 14/14 for each case
- with this version and CONFIG_PROVE_LOCKING: 6/6 for each case, no
  lockdep splats

I have no hardware that offloads VXLAN, so I tested the rejected move
with a test-only switchdev notifier. The entry keeps the previous remote
and stays offloaded, and it moves with the next packet once the notifier
accepts the new remote.

This conflicts with Wang Liang's "vxlan: reset destination cache on MAC
migration", which adds the same dst_cache_reset() call:
https://lore.kernel.org/netdev/20261217122929.38361-2-wangliang.w@bytedance.com/

v9:
- rebase on net, where vxlan_fdb_notify() has a new portid argument
- put the previous remote back when a switchdev driver rejects the new
  one, as the netlink path does (Sashiko)
- mention in the changelog that a static entry with a "via" device no
  longer drops the traffic of its own remote, and add a selftest case
  for it (Sashiko)
- selftest: skip only the cached-route case when taskset is missing
  (Sashiko)

v8: https://lore.kernel.org/netdev/20261218032832.26394-1-ilskdw@gmail.com/
- print the migration message after dropping vxlan->hash_lock, as the
  code before this series did (Sashiko)
- selftest: read the allowed CPU from /proc/self/status instead of
  parsing taskset output, and skip the cached-route case if it is not a
  number (Sashiko)

v7 RESEND: https://lore.kernel.org/netdev/20261213152746.1354-1-ilskdw@gmail.com/
v7: https://lore.kernel.org/netdev/20261126182329.91058-1-ilskdw@gmail.com/
- share all checks between the lockless path and the locked recheck in
  one helper, which also makes their order the same, and drop the
  redundant lockdep assertion (Paolo Abeni)

v6: https://lore.kernel.org/netdev/20261119095256.42005-1-ilskdw@gmail.com/
- update the remote under vxlan->hash_lock and check the entry again
  once the lock is held, so concurrent snoops cannot mix remote_ip and
  remote_ifindex (Sashiko)
- selftest: pin pings to an allowed CPU instead of CPU 0, skip when
  setup_ns fails, and drop the CPU pinning from the IPv6 case, which
  does not test the route cache (Sashiko)

v5: https://lore.kernel.org/netdev/20261115040609.61134-1-ilskdw@gmail.com/
- compare remote_ifindex in the early return only for link-local
  sources, so traffic from the same remote no longer resets a "via"
  device to 0 (Sashiko)
- selftest: add a case for the above and keep lines within 80 columns

v4: https://lore.kernel.org/netdev/20261113155133.75090-1-ilskdw@gmail.com/
- add the selftest (Nicolas Dichtel)

v3: https://lore.kernel.org/netdev/20261111180001.2475-1-ilskdw@gmail.com/
- use my real name in From: and Signed-off-by:

v2: https://lore.kernel.org/netdev/20261110153020.9635-1-ilskdw@gmail.com/
- also update remote_ifindex and clear offloaded, as vxlan_fdb_replace() does
- add the IPv6 link-local case to the changelog and a second Fixes tag

v1: https://lore.kernel.org/netdev/20261106144406.66035-1-ilskdw@gmail.com/

Zhefu Peng (2):
  vxlan: reset the remote's dst cache when snooping moves a MAC
  selftests: net: add a test for vxlan snooping moving a MAC

 drivers/net/vxlan/vxlan_core.c                |  96 +++++--
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/test_vxlan_snoop_move.sh    | 244 ++++++++++++++++++
 3 files changed, 324 insertions(+), 17 deletions(-)
 create mode 100755 tools/testing/selftests/net/test_vxlan_snoop_move.sh

-- 
2.54.0

