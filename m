Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157383;
	b=Sapd6qGbgki1IFSNHOKUXS8UYm97hyDbb3XNFAitey8Wix2HHUSYpvrHXXT/Bzxk443M
	 4ntMQTmkcWXIEj89a2Sl+YdVJg8xWqS2Xfuv/892lAjsWSJWZgct9qCz5Ytxmj2B41i0u
	 DD9wl3+vTCHchBuJBMV5JCC7PGGpxFNIGVCWCqdNXYHN59h0X35x+inax8Q7v/ra/vSTM
	 N0dOWIgEs/f5xzA6X0xxkQ0UpoOE/GdFWeOQUYag9SlR5MU68cfFaRi2C/9lrd0QlNzuC
	 dtTHDpiEyTcP91FF5mOn79BAmP5WPa6KeGRTDnxrOl8KzJKOT+lHeuEQsVD4v9YM8Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cgsDYilHEeioRNERz4vFwdvAjY5RLOOqOhDdy0nXptk=;
	b=xjEk47jms9h6MgY5teAJ5puSfECgs1aKirVlFAyuC8xtwoxTM18uoFWS88zgBsfG3rl7
	 HFW2InP3+0WrFNAtsQcBOzpMR6pUh5hI+SbrnvYnJ3BGFBIr7OILSVjlsz3sy+IcKW2iy
	 dNMb5ljWXQBhaZ7SzrUF0fpnIl2SwJpPaM5Hz4cYwz4zCe/o3nqnuNuIgPkLdiL8/f5MA
	 kNDZU6ecll5Z6V//3WO9w0uumU5q9kuO00kyiyOLqziPG5fw4wguKCeJ2zBmFFD4cLuy4
	 mCbpjveBo8Ek76Xk+Hv43Ee0AN5ZxUVMI1wAcWWiOvrCtRiWNxEtuPg5GUEr8vmJGzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=bE4CJs23;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5F8606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 20:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5F8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=bE4CJs23
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e3b22e971so6319200f8f.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 12:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796157381; x=1796762181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cgsDYilHEeioRNERz4vFwdvAjY5RLOOqOhDdy0nXptk=;
        b=bE4CJs23ptqpmPADmmtwaAJnBzINTfFRtenOPfRQHyu/tHeJcJGuLEPlRCEQs/oJHx
         9Ng56FRqGoLL3uF3qC2IlxWJW8pW6nZAz5tr5pfTR/HGHzWqtEylNU+1xTSWlUNSbx6B
         +vD9G4dA1f4WTdtNUWMNIvgRCNowpgEVS6mRafB9b1qQdyETS3/JtM6l0Mn5D2T05ogA
         ZoWFwI4WrG2pqEYawEAM6AgmKpNmr95n8ve4lYHgUeOdtDn+JkyiTALr8CQJ9KAvlpXv
         QyQ2o/f5CBKO2gJMeC1LKPkdzdlY+I4WzmXsrDbS4+GWe5bie2P/1VhCWraT0x4PvoDh
         TklA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157381; x=1796762181;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cgsDYilHEeioRNERz4vFwdvAjY5RLOOqOhDdy0nXptk=;
        b=oMLHvE7yNZwZBfXqNgzBrQ/NLZGpOWp/ZAHkODBeBRPCvuEacOcew/DYdohm6jXRr8
         fybr7zRvVwidYFoVHE5eJPpPSYOuI+RUzmhE29b9WFICv6WX1Ef4EMvYWutfNgFrGU9P
         oYThbZPjTVc8dG0gX0xRaQ5iauB46C52OZgSz00k44mI1rub5KEhOnn4GfUWxWqqVOyc
         PCm+K3ST4c20EUVym6cjgjopclXm9T6YF2tJVjYDN0pORzCwswVxVqzag8rVYLgFwFhN
         KaORIItDFfkcgEFhoZmnmbyfq2TOOLIDW1VtlqY3VJ1UyHgElAIZxiNg1+jtX5pISpnL
         WCXg==
X-Forwarded-Encrypted: i=1; AL+hErHYJ26GPfTW3dW7KAZKj8mHC9KqNGBi5nQyMKG29cUDGlsdUHmX0VhqgLy/+eH0CG5okrwHu/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T+evLGYpVdyYcq0262WmmxZzocpiVWA8noMiaBTgnCbROyfB3
	AVH+fq3yxjJyYOXk8EG9GKB2pNZ3bC4weRFFMz+V2cxLtElcxD3m+sY8bmhcaN5xz3s=
X-Gm-Gg: AZFdTZfY+ew3BZocGn7Lk9XMqmxvR6cKiaBJVJKm7YKHFF4Lh6QNcBqhRkyEJiuyJmP
	FsyFR1UOBG8v4D1Ushb54AJdWKwSdLMGV1I8ZoPZND9tcdJBP4uvAB4top7PdlMGwwizRs7bBvv
	BM488EysDkzM+ANkxgtBcL2Eac1pTL7OcCtjSp4D/Wq4L7hc8endOYxZCGWaV2kH46Syc8BwuQ5
	BqSjUC6Eu9J245g7HOwVKNnXO/4jE+0VuIWcGO2YnFjP31XMK+xsCGmCfgFuOofgFSnqmLL0xOy
	DCN8XqD6QhVbKyoZW96/iWEvhQX3ZV4We2Sv1KXgjrtsV0/QOC23ExWLkN65LIdjhFjsZCBhGkP
	l3Dtes7o1/sm7HfKFQnOTr/Svmqd8hAt66uspWzuZdsLqWLmThAl723a7LgCyZI3GMmAmdvsM7y
	OJrCLjBH8fC6zwSf71rN7YUCC5sfcGgJv8xSbPTrlO64DEF+yU2mWl8BFsclXoRcKzBY9EU1EVa
	+m84xLUfFije5lC+8PgQ2f0NOqKSIWC041OK+aaDUPv9cH+xJlhWpDylGbnBh3IpJ33NC+jR+RS
	hIpLAU0TdKSfpsTnuFEfEYCiwEqX2jomszjKVM7bG3hLKYp5DPI=
X-Received: by 2002:a05:6000:2902:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4b58a524c2fmr63538275f8f.13.1796157380327;
        Tue, 01 Dec 2026 12:36:20 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6a67f1b2sm67605501f8f.25.2026.12.01.12.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:36:19 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Martin KaFai Lau <kafai@fb.com>,
	Joe Stringer <joe@wand.net.nz>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org
Subject: [PATCH bpf-next v2] bpf: orphan prefetched sk on skb_do_redirect
Date: Tue,  1 Dec 2026 22:36:18 +0200
Message-ID: <20261201203618.3146031-1-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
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

From: Daniel Borkmann <daniel@iogearbox.net>

A prefetched skb socket can be an RCU-borrowed listener or a SYN-cookie
request carrying a borrowed listener. Redirects can retain the skb past
the RCU section or carry it into another netns. Orphan prefetched skbs
before redirect so later processing can't use a stale socket.

A socket assigned with bpf_sk_assign is no longer kept across
bpf_redirect, including BPF_F_INGRESS redirects, so the receiving
stack performs a regular socket lookup as with tcf_bpf_act.
Programs that need the assignment can make it from tc ingress on the
redirect target which runs after the skb is queued.

The problem was found during reviews of patches that add bpf_sk_assign
egress support and is very easy to hit, here's one way:
 - TCP SYN arrives at tc ingress
 - bpf_sk_assign attaches the listening tcp socket
 - bpf_redirect sends the packet via iface egress
 - The listener closes while the packet is still queued
 - Releasing the packet accesses the freed socket

A resolved trace looks like:
 [   24.345648] BUG: KASAN: slab-use-after-free in sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345657] Read of size 1 at addr ffff88810cdf1a12 by task swapper/2/0

 [   24.345663] CPU: 2 UID: 0 PID: 0 Comm: swapper/2 Not tainted 7.4.0-rc4-g7cd8495c0f16 #1 PREEMPT(full)
 [   24.345666] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
 [   24.345669] Call Trace:
 [   24.345672]  <IRQ>
 [   24.345676]  dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
 [   24.345681]  print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
 [   24.345684]  ? sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345693]  kasan_report (mm/kasan/report.c:595)
 [   24.345697]  ? sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345701]  ? ip_rcv_core (include/linux/skbuff.h:1330 net/ipv4/ip_input.c:601)
 [   24.345704]  sock_pfree (include/net/sock.h:2295 include/net/sock.h:3047 net/core/sock.c:2865)
 [   24.345707]  skb_release_head_state (net/core/skbuff.c:1167 (discriminator 8))
 [   24.345711]  sk_skb_reason_drop (net/core/skbuff.c:1187 net/core/skbuff.c:1203 net/core/skbuff.c:1242)
 [   24.345715]  ip_rcv_core (include/linux/skbuff.h:1330 net/ipv4/ip_input.c:601)

Fixes: 7ae215d23c12 ("bpf: Don't refcount LISTEN sockets in sk_assign()")
Fixes: 9aa1206e8f48 ("bpf: Add redirect_peer helper")
Fixes: e472f88891ab ("bpf: tcp: Support arbitrary SYN Cookie.")
Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2: - target bpf-next (Alexei)
    - use Daniel's original patch that orphans all prefetched sockets but
      orphan before peer redirect and adjust the commit message,
      similar change was also suggested by Alexei in v1's review

v1: https://lore.kernel.org/bpf/20261130182424.2879469-1-razor@blackwall.org/

For Sashiko and the other bots since they will complain:
- Classic mirred redirects, bridge and OVS forwarding and tunnel
  decapsulation can also queue borrowed assignments or carry a prefetched
  socket across namespaces. Those paths need separate handling.

CC: David S. Miller <davem@davemloft.net>
CC: Eric Dumazet <edumazet@kernel.org>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Paolo Abeni <pabeni@redhat.com>
CC: Simon Horman <horms@kernel.org>
CC: Alexei Starovoitov <ast@kernel.org>
CC: Martin KaFai Lau <kafai@fb.com>
CC: Daniel Borkmann <daniel@iogearbox.net>
CC: Joe Stringer <joe@wand.net.nz>
CC: Kuniyuki Iwashima <kuniyu@google.com>
CC: netdev@vger.kernel.org

 net/core/filter.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index ea20fd2be65c..b87e99ec7441 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -2565,6 +2565,9 @@ int skb_do_redirect(struct sk_buff *skb)
 	ri->flags = 0;
 	if (unlikely(!dev))
 		goto out_drop;
+	/* redirect may outlive rcu protection for a prefetched socket */
+	if (skb_sk_is_prefetched(skb))
+		skb_orphan(skb);
 	if (flags & BPF_F_PEER) {
 		dev = skb_get_peer_dev(dev);
 		if (unlikely(!dev ||
-- 
2.47.3

