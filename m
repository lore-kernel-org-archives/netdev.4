Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910473;
	b=ZCNDyCAP5WRrq0WraE0ps965xUKDTBNqk+/7+N1QLMYBykDL2kvdEPBQO4NfK0kzJVeH
	 /sndNfe8DfR+PREFiYvkgET+Q8/0YZhlfEN2GMQWCOGW2imFuB7ZYjXcaai3li2UpAgxj
	 szVgSzc0V/lP6YVX2Cgkp5cB7Db6zeZyx3eRstpTskgEIHrrmM3OIEHMR5DSkynxpQHvU
	 L0MuWZDzzFvC+TOmujSYjI+5u/WVWKVbiyPy9l0OAyUHQP3ylH663m1T0p9vaASfHRQ2i
	 LWFe0UnpWiZlAJg/A2W4pzbm+Y6tJr4KToV9UFxBOwiDsadjAYBIzBh6SjmVwq+FbAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lQSeJ2WkK/Ir6PqDq2Jo40Yo5/PjtcSxpfKcTSFg/0I=;
	b=oH7AMgDol8lEMqteVEFka5USFtLWYPfTESm/E1gi1De8yUT2Cr0cc99iKbQuP96WbVlr
	 W3etfqi4MnYm5Rd4idsdxYb9hudKeIgr6/NWP0aF//Xjpf9kiTCNbV6rm1AEGHC1L7d/i
	 X2Qhrv1VLqF+42VvAmQsUhmIm2MeqtyqBqCMOI3Yuf8zidYO7MhC9u99JqVIAx6dkv6NS
	 Rxr/6aLVTFB8j46OhgXc3J45xoggpYXZ3nSMFSdLlzXEizxeTTJUFh2UMniE6LlEhh5qB
	 5j6nX1qTAQrIqzl//HhX4zpx0tYGAdTzewONtr/tbHuoqY2zL9ZLYQ6I0iPzc0NYOTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=BKhpOqlj;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC1D606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=BKhpOqlj
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1396070a91.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796910472; x=1797515272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQSeJ2WkK/Ir6PqDq2Jo40Yo5/PjtcSxpfKcTSFg/0I=;
        b=BKhpOqljGXCIwpViBK1RsyFI1y5KyEdlCZEzt9DAc9ZR92mHHhzv2IoSEvZqRpzKsa
         SQdzO0TH8SX/t0/UCpR2AKzhUlsE+2Ma/3GD/EbEb1Ywo69HP+tLAXm3tRLDSQ0XFDpi
         nyrgA+xdU7vJPxjhTFVRwV4lnuw3/TYVvRrI0tJOh42nr1k72cIg1M4k4XG4BJLg3XXU
         zHWp6ai54qAM2QxfxmqTJajIExLdykjD50r2u/scz6d/uEjE6QlOF4/tmswFZgZYN1z4
         KNWge4KBwGrUODfnuXLcfh8EPMkpEtb0uldW5buwFZ/rwZSNubvvpBwmoFe1lA8ou1nJ
         nM+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910472; x=1797515272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQSeJ2WkK/Ir6PqDq2Jo40Yo5/PjtcSxpfKcTSFg/0I=;
        b=hKQs0KeKU4ZlGuaI7yPtKpdKzuRpzNq6hlwzAej67XXkRwVybSYSMxAiavoYZhx/em
         y/XkWLenwc/6LfRC2piluxOnTupivb9ZpIIkY+ODoQF3DsHYgRUxYwtD30UR7++MYd1S
         4AFXOZayACdzqeZ9rlbPhaO3dNaU/0JZrCrYz7m3YG2e3m6PpAu/HfTmV37egPgbxsz0
         CLPUt0b9aYRVwyJQVlfePXfRc+xj1VQ0NyCufPILU2cb6XgxvjFKtGgufwxd45kjUT7o
         sGORnMXzdqKgM3m/fmf73TUQQyk+mWl6Lpjv6bfdaEqOQmgWv+q0ctVlYwtmYlIuM3SB
         UnuQ==
X-Forwarded-Encrypted: i=1; AL+hErFNFrVmKNES6QRr0Gd5IKQh7k9E4Oxbn5nvilh73hp+5WaZe+ZSpujM7Pi9LXvOjynn6KVpHQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1FT8TAJ1l5/VAlRT1HSPGn5O4siwtBqhYDJoDljSXZ3y5yr+J
	2/jzdNHzXXqvHLdXH/oJYhwiZj6II2PQh4OZ1Zx0gNsN69A+qcAiUb7hh1OLihRpZ1uJf5p3TZO
	5TXwrGTHJgUW43laHreBehw5a0hROEg+97B77
X-Gm-Gg: AZFdTZeg3kTP+NItaEH/YXeTmoVCepD9vBFkr1hC7LFoWCY8kgHPGCb1Q+ZTH/umCqd
	dJ8n1ciLKRflyf2o2voCKefvvRkl0gsg3jZolV/vZUpL/Yyr7oN1M/YmdJbhWPAbhmQkLv+gIIx
	CGnp2JjGQ9bzxHs5k9Uw0CKdQ4LZCLSkiDLi4CRH9p+FHdpeFI1WkG59+2LS9AhXjgG1TDOtJwn
	S7x0sARbxbhwbY4Cbkb7CKejxEia+57/jbwciARalpD3HB0IMEpH6eHdGrMWjG4+eDehDWFtU64
	TLqgAF2Evd6BUunNpHL74h6EjwO/djwYtoAmg3vpHa1XidL9x2xGDgdWUwN5Mk8IbFkEAwnLWW0
	c6K6dH8CWZhkaYHomIygD5KcQrszL2vChWK8xq/s=
X-Received: by 2002:a17:90a:c4f:b0:3b8:a67d:915a with SMTP id 98e67ed59e1d1-3b8a67da110mr1223182a91.31.1796910471912;
        Thu, 10 Dec 2026 05:47:51 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89d615b5csm1591175a91.6.2026.12.10.05.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:47:51 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 5B284341704;
	Thu, 10 Dec 2026 05:47:51 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	linux-rdma@vger.kernel.org,
	idosch@nvidia.com,
	dsahern@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	bharat@chelsio.com,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	Tim Menninger <tmenninger@everpuredata.com>
Subject: [PATCH rdma-next v3] RDMA/core: Use the CM source port in IP route lookups
Date: Thu, 10 Dec 2026 13:47:29 +0000
Message-ID: <20261210134729.4294-1-tmenninger@everpuredata.com>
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

From: Shiva Lingappa <slingappa@everpuredata.com>

addr4_resolve() and addr6_resolve() leave the flow's source port zero,
so every rdma_cm connection to a destination hashes to the same ECMP
nexthop, even with an L4 fib_multipath_hash_policy, leaving the other
paths idle.

Fill in fl4_sport/fl6_sport from the CM-assigned port in the source
sockaddr. RoCE route setup keeps the interface and MAC chosen here. The
CM port is not the RoCEv2 UDP source port, so this does not match switch
hashing. Source-port FIB rules without an ipproto restriction can now
match these lookups, and hash policies without the source port are
unaffected.

Two existing problems now vary per connection instead of per
destination. For an IPv6 route through a multipath nexthop group, the
source address comes from the group's first nexthop, so RoCE address
resolution fails for connections hashed to another nexthop. iWARP
drivers that repeat the route lookup (cxgb4, irdma, qedr) can pick a
different nexthop than rdma_cm. Both are tracked separately.

Tested with an NFSv4.1 flexfiles client (nconnect=16) over two-way ECMP
on two 400G ports with hash policy 1. All 16 connections used one device
before and both after, and read throughput went from 46596 to 92726
MiB/s. Over IPv6, 64 rdma_cm IDs per destination split between both
devices with no failures through a legacy multipath route.

Reported-by: Rohit Patil <rpatil@everpuredata.com>
Signed-off-by: Shiva Lingappa <slingappa@everpuredata.com>
Co-developed-by: Tim Menninger <tmenninger@everpuredata.com>
Signed-off-by: Tim Menninger <tmenninger@everpuredata.com>
---
Changes in v3:
- Drop the IPv6 source address fix and its selftest. Ido will fix that
  in net-next as a follow-up to his nexthop lookup series.
- Describe the IPv6 nexthop group and iWARP cases in the commit message
- Shorten the commit message

Known problems raised on v1 and v2 that this patch does not fix. Both
already happened per destination, and with this patch they vary per
connection.
- IPv6 routes through a multipath nexthop group take the source address
  from the first nexthop, so RoCE address resolution fails for
  connections hashed to another nexthop. Ido plans to fix it in net-next.
  https://lore.kernel.org/all/20261208144734.GA1087364@shredder/
- iWARP drivers (cxgb4, irdma, qedr) repeat the route lookup and can pick
  a different nexthop than rdma_cm. Reported, no fix yet.
  https://lore.kernel.org/all/20261206205415.1018938-1-tmenninger@everpuredata.com/

If you'd prefer this as IPv4 only until Ido's fix lands, I can resend.

Changes in v2:
- Add the IPv6 source address fix and its selftest ahead of this patch
- Add the IPv6 nexthop group results

v2: https://lore.kernel.org/all/20261203234720.2428689-4-tmenninger@everpuredata.com/
v1: https://lore.kernel.org/all/20261130193648.3170657-1-tmenninger@everpuredata.com/

 drivers/infiniband/core/addr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/infiniband/core/addr.c b/drivers/infiniband/core/addr.c
index bdaa3eb83bcc..6b80cc2c84c8 100644
--- a/drivers/infiniband/core/addr.c
+++ b/drivers/infiniband/core/addr.c
@@ -382,6 +382,7 @@ static int addr4_resolve(struct sockaddr *src_sock,
 	memset(&fl4, 0, sizeof(fl4));
 	fl4.daddr = dst_ip;
 	fl4.saddr = src_ip;
+	fl4.fl4_sport = src_in->sin_port;
 	fl4.flowi4_oif = addr->bound_dev_if;
 	rt = ip_route_output_key(addr->net, &fl4);
 	ret = PTR_ERR_OR_ZERO(rt);
@@ -411,6 +412,7 @@ static int addr6_resolve(struct sockaddr *src_sock,
 	memset(&fl6, 0, sizeof fl6);
 	fl6.daddr = dst_in->sin6_addr;
 	fl6.saddr = src_in->sin6_addr;
+	fl6.fl6_sport = src_in->sin6_port;
 	fl6.flowi6_oif = addr->bound_dev_if;
 
 	dst = ip6_dst_lookup_flow(addr->net, NULL, &fl6, NULL);

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.53.0

