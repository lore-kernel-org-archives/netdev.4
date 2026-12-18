Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600090;
	b=TEh1cUYczw1ofDDgoxz67N8RyaADOyNqDk4/hMV2eKIi4PGDr2mehYpNl5WXQMUA+po9
	 RK5gb/aHc8b4WwCkL5uNHDNGAJZMkI2n4FZP5waw5iylgta1tk7mHNKw6M3NDuq5qsNdw
	 z4bYbDfnt0bd+6qCHAcEDHqHGpyEFVp9es4353vuEN5DmdSHxuDVEpt6/BoyLHiUa/eq2
	 P/Vve03zKZdJpt/6N+8udyfOabQJorzAfZb/P4STwJd7FYZFVnrjVUWXFqvWJb9kOuSxg
	 YrgccB5/g01uj81VBs1jaFv00wZ9o5ljxGAUpnEGMAWMp8QVRwYyEXkrbE3VKniNCKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W4BABEGPf/LSMPECr+F6BeKk8fRL2gleErL4wNHU4Uk=;
	b=PV+9ad5Pc62ngwMZ0GJyaaSmILt/0lGrQJqoCWmM1JGWfNLiXy7ABmstDEksR0ECWM3/
	 zf5EnBs9a3w5MwbDFfLoBNsq7U9HSWhFE3kqA5/wfN7SC4+4iJXzjz4WGFooQRSv6OZgs
	 7zL/q5u2XrNAX0z5DUwo9NK6Bu1vrNczZzb9nAE2WxdHG+nR3SZJhG+QfgtXndX6Lk35M
	 +7QiMxnMWY3tQ2bbjgemOGpHUO5B8K/Tx5MEziLItkoWPaCp+G4SYJqPUgpvhaAH4a+ZY
	 k4m/qZMOah+nb9xjoboeR4AzHF3zM9xJYdslhm0oVixuXikQVkpMaLsfDA0g81onF3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aP1j1ccM;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98852606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98852606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aP1j1ccM
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55abbe80d3so313527166b.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797600089; x=1798204889; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W4BABEGPf/LSMPECr+F6BeKk8fRL2gleErL4wNHU4Uk=;
        b=aP1j1ccMtKXPMuhhMHr8cp45JK4Sa7zXfa5KMcB9O48Hulc0Xd5BmWdsje6dHIHabP
         eis9kLb3ufXhGjKu4j08Tsd32tpkurjYUk8jNovjymhgyzceGbbj3vkr/9CgAHolRCpK
         Py3At4RDU333CAqPFoSwzUUETfKfrB4zpruBjPLFjXTyfkoM1BeVyXx5tBT4zsZIcdYh
         ng2bp8E/U4Y9GXhVRCDTzV0kM0Tn3BuUQYQr3kmyFC9bqg7/sVABNw9WljHTZFuK1Tkt
         J7JsMCccCQtUyUvyKN4H7LZgfj2DrpSVmH70soEpNrbePzaR76ZW+zvhyAppgJB7voaH
         wgng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600089; x=1798204889;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W4BABEGPf/LSMPECr+F6BeKk8fRL2gleErL4wNHU4Uk=;
        b=mM6H+WM9C2Ctpv7E/YAlOUvucEFY8jAFmccPTWP9m6RtgmAjRnFfZWLyjLSo4Cykn/
         TtpZKlHRKDqW/01v/ZLxFyM+dj5qX2X1QH7eeboMqdR0eXRhmFW3H6MRKCzS4sYadWLE
         6Xhb4Lc+HQNIXE3MJUj7dPhDBnEZDZxkG99z3Pwcqfd5q54X8v3V672FEqhIK5yUa9n7
         pGkAwhcFGQQhBK+BYohCOKZxOkrPRj6y4hUWd2YZ+UnmFy0UGJfoW2HxguPrsNVMjoQZ
         vab1q8ayBket5Dmb5Z8CROWe8wMpCGu8TI1nQvoE6flHqI8qCZo3FkiGj4Bk1u+4uUKi
         P0Rg==
X-Gm-Message-State: AB4q+uETiLEN8ty/zyu2b13SAGbxjHFJT1l+S6zxIm/BNqFSPdVjxkAn
	uyuWF7DTTDWSch8QYaSfexnGHUmVGHUn4KXDs4HS57qLrmFi79AZxgyg6+UlubarDPQ2tKd7JT7
	3SEefqIJe
X-Gm-Gg: AZFdTZcE0q6f//FuDrCmDRgtXtAfTzj/09d2dMQKalc6aFV3B0cx0mmQGT8BakD84oT
	HmQeW6kCuK20sSPtFn7l03osPtEmvGFkO4mgtXwoqlzeNzK8ORM08ZFr54i1YpR/zRAkI3D/cy0
	anVECyHig4HXQ7oWx+F4ChM+DGZn2Qwtc140cxuqYoQrMRd2fyjEKssPxHuoy3hn/fiXTjOWI8f
	970dkSAoAuxmrYLwZLN0cxj5hnB89VQJo3crI/BauqRxXUmQ+eEbxhsGXm3BtwpG9r5gllCb/lv
	tRuFxuxw7U1+7LJ1twIXRwE/hdxcuZNfdnwHUCpEMtIgzI4C0ZUOdde4Azd96VdX9H7R4Ywjilq
	3uaQwByJJsY/ZKFUT0FyqxqYrKFBnD0rwA6QFRpk6OQgU8UK/gQj7ynlHQlB+PjDnCC6W17fiVf
	l/gAV31Tw2RBJzwNiIYbLVaFs27Q+3+D5Q6i0Zz0KdOTPJj/sq+0dc06FLqBYRzBI8z77oob2B8
	sys7L+995M5KUBawn9eyq+V3cZsOxdR4xJ1aPJBwaPuvFwDlkqZUswzXNy7VeddRy5kZYl50bnM
	PZ197BJWoR9N8w6RKnm0R7aTGOAZVayZGGfAIAGj5G/Jabti8wmg1NOYTeenh2DUwvWm8FWeyDC
	kvqac1OvVGEdkPOYP4ifFTZoi59kJWkihll5nCXHnAzLuGH7YPszUqrXZHpmOp42cNJE1naqmZl
	Whfcd+7sPnyRD59ithP6A2fom15Ts+Yg18GvXxY4B79ebV5KXAlYg201J50jNO3zm/K7bzBEIZp
	0vb04Nt3ToSEDn9ay30uFeitwgX17e5f1rbGPuFSWl2P4fPPgDuerOEiBNd8E8yEomfLbcQ7m1k
	JQGOMaVD8Boq8RMO7ryLwwbBo46MeSQIqWXsE5y+lVTeeD/YyqyjYpFq+8ehZCA=
X-Received: by 2002:a17:907:d489:b0:c52:5d38:c205 with SMTP id a640c23a62f3a-c56a3713678mr411182066b.35.1797600088772;
        Fri, 18 Dec 2026 05:21:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d69.dip0.t-ipconnect.de. [217.81.61.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm160713766b.23.2026.12.18.05.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:21:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name,
	kuniyu@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 0/2] net: gso: TTL of fraglist segments
Date: Fri, 18 Dec 2026 14:21:23 +0100
Message-ID: <cover.1797599766.git.julius@bairaktaris.de>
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

Forwarding a fraglist GRO packet decrements the TTL or hop limit of its
head only, and the other segments leave with the header they arrived
with. Patch 1 copies the fields that GRO required to be equal from the
head to every segment in inet_gso_segment() and ipv6_gso_segment().
Patch 2 adds a forwarding selftest that checks the TTL or hop limit of
every segment, for UDP and TCP, IPv4 and IPv6, unicast and through a
multicast route.

Eric Dumazet asked about this in his review of the ipmr GSO patch [1].
On an IPQ8074 router running OpenWrt (kernel 7.3) with rx-gro-list on its
LAN port, a UDP_SEGMENT stream of 4000 datagrams with TTL 8,
routed from one LAN host to another, arrived with 37 to 78 datagrams
still at TTL 8 per run (IPv4 and IPv6, 3 runs each); with rx-gro-list off,
none.

In QEMU on net (210f0db78707) and net-next (d3b2e59b37b1), with veth and
rx-gro-list on, 3900 of 4000 UDP datagrams kept the sender's TTL,
unicast and multicast, IPv4 and IPv6, and 12648 to 13240 of about 14000
TCP segments did, in each of 3 runs; with patch 1, none did. With
rx-gro-list off, TCP goes through plain GRO and every segment gets the
new TTL on all three kernels. The new selftest fails all 6 cases on net
in 3 runs and passes them with patch 1.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com/

Julius Bairaktaris (2):
  net: gso: give every fraglist segment the TTL of the forwarded packet
  selftests: forwarding: add a fraglist GRO forwarding test

 net/ipv4/af_inet.c                            |  18 +-
 net/ipv6/ip6_offload.c                        |  18 +-
 .../testing/selftests/net/forwarding/Makefile |   1 +
 .../net/forwarding/router_fraglist_gro.sh     | 334 ++++++++++++++++++
 4 files changed, 369 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/net/forwarding/router_fraglist_gro.sh


base-commit: 210f0db78707eca357ab77be475bb32593532aa6
-- 
2.53.0

