Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509098;
	b=rueS02TK2qVjCGeTCoCyBGs1rCkhbENWKpvoyUoWP80tfuSRsjU2M4W2VBf/Qc9KyStr
	 YsM6R0EMckVPP4DS/3EM+s/21mP8p91lda6TfoXqzhu76p0RXtKV5/XNvNKBp5ctOi1na
	 EM8pQfIBvfFXg+KyUHQMerg1G21mBPxZ2ddcw44IZt3g3vH8XqDSFBmtwuKwSSlB4ShpF
	 PwnDGmWQpe8Cj9aSNucY5eLQGXxU5n6mm21a0IRzfiTk3V1KPckdv9j1bGpLze4oB+ZoE
	 m6Tdc/RFIO937RiVRs2QIpZFzH5ylaxtUkMD/z1TjHccoJ4XxSD3WTNoT5X0/CDmDkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nU1BWyjaJlqG62asIj0Gr2KMYMeuMMC3YrrUQkaJc/4=;
	b=5U0T4dy+yekEpdxAjqylz2VhogTA+QBSXi5cgu5MoretftmB5wFWmVn1DsucwDEJakQK
	 qW6Ne+O7PvyoS+Y6tmFVoR4jDV2eGwsNEXWNKcrGJy3YGXnJP7pNxVdYzFarOV1XGcjAZ
	 mj9uBwga03KPk6H+XdFywCR5i2rtby/Sd8BrBY9gEGPYeY6No5bq1R+IhzgHqESzLJgKH
	 h4llaWGsgogzRha/5reO8ELu9wz10/5LJ9rfS2yudNu7rKpq3GcyVXsmQF8x2yz5Du0VQ
	 doTAsC9sE2SJJ5ToD3e4NidLZ0+AWUjVbtvoJ3AZdxBW5UsIjW/PkhOwOvA/uvF+XmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="V/QAWlTN";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7059606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7059606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/QAWlTN
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f59f770a06so32430315ad.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509097; x=1799113897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nU1BWyjaJlqG62asIj0Gr2KMYMeuMMC3YrrUQkaJc/4=;
        b=V/QAWlTNpgPIOrErmikq6WQUW4BcouMIgNN7BicioG39PjnLv8IXnpAa/6awcJH7A5
         wF8g5oUhcNa+REENLoU5QEQikU/rplbKC1HTkbuukkfTEzcfn3ZLslKK95Dt753hQSCd
         J/QO5wYN569IdMMrCN+PTu6QSn8WqXKHDhbkGyGe1jpQkYANmMF5LNtzK6lh20zmjZ6n
         9lJ/DqyKAai7vPtFiDimXCcV9f3s2yv5XXe/z38VaopabprERFlBUXthuIS4QOxY2kym
         810W55husAGVpShEfDPYYa6nSnAjvHFvsdjP2M7PXOC7kHJZOzk0jlXkwflKQtmnV2Sc
         Icqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509097; x=1799113897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nU1BWyjaJlqG62asIj0Gr2KMYMeuMMC3YrrUQkaJc/4=;
        b=itadtJk/Qe0wxG613QUytqlq7L77WGWwP7ZSQIL+IdzEG9hRrXzPMMsv0Z+iJ9Pwj7
         lXseT3u/rhAnAarZ4fPlNSUApNCx6svpxEh3WEHEMcf/OzHKyqZwc2gduucYz3zj83gd
         fnUMY38ykSMI8BhIr/QMubNx3uKOy71b9UQ5YBswOamhKaQdJSW6L6MHfDLhUobmSY22
         lTjN1T4ohomkKJCK4yYps34ep+TcF73OPWBlvS2tM2O+qlEKd0n5aqsN76TtG3FFvwZc
         ZAHpazFRPp0pYHYrjVssqVd/fjEYAs5v9cdU0nocNz5I4FAPDRThq1iL34MYqFD5XxtB
         W9bg==
X-Forwarded-Encrypted: i=1; AL+hErEx/9zmT/mHSnn6mi/LEDzckilawfLaCmay7BMWX5DfAEcSDxMfHuyErxakgf8TQaHz7sc/U5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEATLFkuefreHQ5erFpMbGJt1NnoblwBPNkp9c2lJ8DM+yhKyV7
	HVLtqJTiuMYUZWf08i4R4sAr0b268rBtuhnJ0Gp/4+VRyHhbth6NBosh
X-Gm-Gg: AZFdTZc2pcuhcuAYFmbSv2jBEKcUuaw7jZIXbasRiAj9y3ffKxWM3Uj3Y2jH1wo5Emq
	lK94Y1MwRtWd6gh6gW02zJQSWEOd4xKkrPkipfUBr5CUcYSrbh5Xuhik5c0UBTGy8OzJMlaRigX
	9ZFK5beDiXyo58fr3FVpSgmYmXnGDAiYU0eupEz1MPrQQVF361f5jqeV2pLyimFozXOCPhMLjM8
	iEprWPJdeRPbcjom5S8o5y/wX2zTKlOVgV7gdVDA8cdTTpK3SmqgUW2HthTpLYBOkOsxKGWYwLN
	sbkuOzuEvjO2Zs0iSK2Y0NOL4KciFCOpXgzfyqUsrUI3w/B7OHhY3E7e2xxuUnpuOBp1tXacVmo
	9sFzPz9v0HDsud8UrB06GKUs7umJ3fVULx5ipnORXDLEUyruckmstMq3C3ZkdPWSp/paP4RC6uP
	tCPsfBET3J6ev5YtoRT+TTy6IAdI46xUNjkmmCN9gXF227xNrAVseOim/FD3HT0kpdB61jT2RVZ
	/Nv57I7cz0iUlb+jq+xvx0R5Qx6GP3zHUxqg6TVg380HhhycO8cFbvaSuy4L5kJoTKu1WxXr/So
	HtGmpQIz9uHI5jKdva0hAxhWO1oq2NKtWT6VRou1JhlCe5PARZaToMwjW6+9Pv+WXg==
X-Received: by 2002:a17:902:e805:b0:2f7:3e9b:c634 with SMTP id d9443c01a7336-2f7721290ccmr149599685ad.36.1798509096979;
        Mon, 28 Dec 2026 17:51:36 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm21660029b3a.38.2026.12.28.17.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:51:36 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] l2tp: fix use-after-free of the route and device in the reorder queue
Date: Tue, 29 Dec 2026 10:51:31 +0900
Message-ID: <20261229015131.152-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

The route of a received skb is usually not refcounted. It is only valid in
the RCU read-side section in which the skb is received. But an skb that
arrives too early stays in session->reorder_q until the missing one
arrives. The route can be freed in the meantime.

If the session socket is not bound to a PPP channel, pppol2tp_recv() then
calls sock_queue_rcv_skb(), and skb_dst_force() writes to the refcount of
the freed route:

  BUG: KASAN: slab-use-after-free in __sock_queue_rcv_skb+0x7d4/0xd90
  Write of size 4 at addr ff11000007d26a40 by task l2tp-reorder-ua/55
   __sock_queue_rcv_skb+0x7d4/0xd90
   sock_queue_rcv_skb_reason+0x2c/0x50
   pppol2tp_recv+0x15e/0x450
   l2tp_recv_common+0xa59/0x2200
   l2tp_udp_encap_recv+0x427/0xc00
   udp_queue_rcv_one_skb+0x6db/0xbc0

skb->dev is not refcounted either. A socket filter can read it after the
device is freed, and dev_forward_skb() uses it for l2tp_eth.

An unprivileged user can do this without any capability or namespace, if
another host sends the packets and the routes change in the meantime. A
new address on another interface is enough for that. In a user and network
namespace, the user can do all of this alone.

Drop the outer route, nothing needs it any more. Replace skb->dev with the
loopback device of the same netns, which stays until the tunnel is gone.
dev_forward_skb() still sees the right netns.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 9e9cb6221aa7 ("l2tp: fix userspace reception on plain L2TP sockets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
 net/l2tp/l2tp_core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index aec84c8893b..f70ff6a9afe 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -983,6 +983,12 @@ void l2tp_recv_common(struct l2tp_session *session, struct sk_buff *skb,
 	L2TP_SKB_CB(skb)->expires = jiffies +
 		(session->reorder_timeout ? session->reorder_timeout : HZ);
 
+	/* The outer route and the receiving device are not refcounted, and
+	 * can go away while skb waits in reorder_q.
+	 */
+	skb_dst_drop(skb);
+	skb->dev = tunnel->l2tp_net->loopback_dev;
+
 	/* Add packet to the session's receive queue. Reordering is done here, if
 	 * enabled. Saved L2TP protocol info is stored in skb->sb[].
 	 */
-- 
2.43.0

