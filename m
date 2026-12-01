Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112500;
	b=3Fmra0s+b9MwxWylPshs/xa6xsH9GMB9St5WsqxOA7AUOvYDmvMWrsLJPaevNtsw4DTK
	 1+aZAId1Tn9yV04+TqwkqxJ4lP88polltederOjpzS8D8vDW+wY8LJGk6+Ck9NmlVuzZq
	 bDtPfuTOis3Mkf3vbyk9FH1m5YnUsn0Txfc3R/2yol3UKGZjgoarnIYwoLDJMW2bW/pyG
	 kD+b2Vp0Y7mnDTMTtM3/MEPnFqC2cJWvp07Y3lZxjJkO8+gFrptVtYT9s9FPknq+5Tiz+
	 oB8B8ynXLzrBEGHXawrkoibAoUw9C9NJ7ozHzqng16e9xyMxD+92mbrNOgv7TFv9peg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8N0gJxO61yo5Esy8d31SBj6HXZMBZoux7msmoVxUR90=;
	b=Xr98x25VqlhASexQYTI+k0TdlwXyc3CECP9gr732pB275wYx2fnXxIvzxKh+l8X4pNme
	 hPA2sydwnwU7rnk4b3X2Q3aaYAlQxkiHxjaGzILCC54U/W9rpvlDSRL/Q4NVs/scEABXM
	 QBRvh1iLnVUjnnM+pBsIEmi+J4kGD9ZZgJio0pNLxgrYZZ+n4sFUf6m5zCUslfbimMJaj
	 X7QXWarVuWJ2K3eb7xPzagly+tW4toj0yNwGKZBQSs7FVhbdbjOF4OcG86gfaYvTBHjCk
	 zaOPR4yTQaBkVJlldbDztbXkIo6uLXZWIibDIgHSsmT4JLDfMozLrbun/BhAQFwmuFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BABxtjsU;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCAF606A331
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCAF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BABxtjsU
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so2836315a12.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 00:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112499; x=1796717299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8N0gJxO61yo5Esy8d31SBj6HXZMBZoux7msmoVxUR90=;
        b=BABxtjsUzPdGYqRZc6cczSgQWI8OjLSTdHzPoMe1y9UwuSCi3jNVxvGdsDcWtB7KJN
         Yu5bvCqa53je1JYT9fR8Tu7o+AzIST6ivKpPDHvufh/aZygO0OzwP6QQlTnC9qldMrx2
         BtDZuK4AYcqWhjxR09u5JiXCm2nCKyZeH/K4QwPIu+ofY75ZmjlX7lxGdyfxCjS1jiqq
         JSuT6SezzKRsqVUAbFoqs9PwGO0w5t71tIkAgJFik7dDgdqLv2Faqs5cQcukHdykcYyH
         +1Fa8qcEmd0hnrVVnuYS4aG4Yy2NgnOxHMNxS32XPUwjUbpcwuhpuua/P3is+WTZ9F9Q
         /UhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112499; x=1796717299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8N0gJxO61yo5Esy8d31SBj6HXZMBZoux7msmoVxUR90=;
        b=Zjfp7YJ4W8CRGvAjfr3M6oQXV47vyrh3MpbcYJ4FSJhf0gH6n0fO7yLBXHrqCuXEYL
         yIhWhPXH6bM7R3JBflOCKZFGbCXouQyCAFCATzV54yAnb5s5WP8I0VWM5hPvwT/WYRa2
         WqI3lSA24s0xhaoH/jQE2M8XSowE6cqfmwfu1iU9cREfP6QucQPQRviW7lMDlvHTyhkN
         6MFc6a21dgPdFEPrJ8J+kdDjTMc56nEJb3E/TSRWGz47NbWC9Cna97I42T4KPYFiP/Ig
         67CHJPFarSaPSdehyUaDLmpQX/BHymKSz6TALx4lzFWhaWIdVq7MuEOT7yQ70hzq9rHq
         2pMw==
X-Forwarded-Encrypted: i=1; AL+hErFQQoKZcc/ML1i717pRLEZ418pMPLIN8RL+KDEiRBo8L1w0YDSCdkaJ/7WwgD1IpWxlDm5MUsc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2KbtZhKodqw2X77COYBjYO24HvrnGK3gFInm58V1qKZh6/FSM
	Rl+mA7LLdp11pLggeEFvbfyAg25HmsCCrXNh+xb7mzijUZ0Rq6fTaSkw
X-Gm-Gg: AZFdTZe5Ogp8PPpB7i/qHDSvDDXj+XpxF2LbYDkMWR38a0aKrjbZmF2ell6O4tSAftz
	6AP+o4IhgOqldwoQ6TFzGbgm1nNUyxwjTT28AR25VEIfjxiQaRucPHRJvjaQjp/i/6kjDmAvRfW
	WP0Jqj3b70c5cC2RnGSJjzuMW2F3y47J40ejpwP4HdmXDk1fRRQirmzPuC1sOLL+LUJ2dAVLFSr
	2lx49B4rBzXspUHJ3B3Vq69HjoYapJChcw9mBZdKYHeuZu7awbqsK57O4wyA6hc314tGInMJPnz
	2AcraOpyvtAExKDCQvTz6rtkGB3a/MDQH8AQtfxNYUv1KlmqZ0wpdUJ4x0IMFs4r4syiwYWIpam
	1AmWFOY4+pTShN9SIqoV/wZcAnhdFaak9fpy3hgPb97ScxYLTk1VLKiq0wdeS+bemp/gx8o5GVU
	PsW5HEg6jjF7zSVdFa6Du1Vpm0Xm2r7UuO9z22M49T2sc01E1esP0/uLj1hk3FxKa+YpGyKUo6b
	Z4ZDvHj5YXK/xhlQqZUx87izHtdGYdtd+1bYJL/y9uor0rOoQI5zNOn+I67nsbcnKq2g3Vx8Pis
	E/vpxY/PVwj+WAKPUr7GAtpjSrTQO5A0AZpS+Rxwgvgiy4mEBufTOVy0RAIEqurcg8I=
X-Received: by 2002:a05:6a20:a104:b0:3e2:91f1:387d with SMTP id adf61e73a8af0-4014d456c81mr30883215637.19.1796112499329;
        Tue, 01 Dec 2026 00:08:19 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285b60csm19429307b3a.9.2026.12.01.00.08.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:08:18 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Harald Welte <laforge@gnumonks.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wojciech Drewek <wojciech.drewek@intel.com>,
	osmocom-net-gprs@lists.osmocom.org,
	netdev@vger.kernel.org
Subject: [PATCH net] gtp: don't account echo responses to the ingress device
Date: Tue,  1 Dec 2026 17:08:14 +0900
Message-ID: <179607412886.627476.9845250289077797086@gmail.com>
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

gtp0_send_echo_resp_ip() and gtp1u_send_echo_resp() turn the received
skb into the echo response and pass it to udp_tunnel_xmit_skb() with
skb->dev still set to the device the request arrived on. iptunnel_xmit()
then calls iptunnel_xmit_stats() on that device, which only handles
NETDEV_PCPU_STAT_TSTATS and NETDEV_PCPU_STAT_DSTATS. A request received
on lo, which has NETDEV_PCPU_STAT_LSTATS, hits the WARN_ON_ONCE() there:

  WARNING: include/net/ip_tunnels.h:701 at iptunnel_xmit+0x646/0xb50
  Call Trace:
   <IRQ>
   gtp_encap_recv+0x14ae/0x22e0
   udp_queue_rcv_one_skb+0x60c/0xc50
   udp_unicast_rcv_skb+0xc1/0x2c0
   ip_protocol_deliver_rcu+0x1e6/0x360
   ip_local_deliver_finish+0x35a/0x5b0

Before commit 8431c602f551 ("ip_tunnel: adapt iptunnel_xmit_stats() to
NETDEV_PCPU_STAT_DSTATS"), iptunnel_xmit_stats() updated dev->tstats of
the ingress device whatever stats type it had. On such kernels, such as
linux-6.1.y, a request received on lo writes 16 bytes past lo's per-CPU
pcpu_lstats.

The response is not traffic of the ingress device. Clear skb->dev before
sending it: iptunnel_xmit() skips the stats update for a NULL skb->dev,
and ip_output() takes the egress device from the route.

Fixes: 9af41cc33471 ("gtp: Implement GTP echo response")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype. I sent it privately on 2026-11-18;
it comes to the list now because security-bugs.rst asks for bugs found
with AI assistance to be handled in public. The reproducer creates a
GTP device in its own user and network namespace and sends one GTP-U
echo request to 127.0.0.1:2152; it is available on request.

Reproduced on mainline v7.4-rc5 (fe6ff8d5d675); the patch is against
net (76fca30e8d34), and with it the reproducer runs clean.

 drivers/net/gtp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/gtp.c b/drivers/net/gtp.c
index 85d1b0c46ecf..f84a4f37e849 100644
--- a/drivers/net/gtp.c
+++ b/drivers/net/gtp.c
@@ -451,6 +451,7 @@ static int gtp0_send_echo_resp_ip(struct gtp_dev *gtp, struct sk_buff *skb)
 		return -1;
 	}
 
+	skb->dev = NULL;
 	udp_tunnel_xmit_skb(rt, gtp->sk0, skb,
 			    fl4.saddr, fl4.daddr,
 			    iph->tos,
@@ -714,6 +715,7 @@ static int gtp1u_send_echo_resp(struct gtp_dev *gtp, struct sk_buff *skb)
 		return -1;
 	}
 
+	skb->dev = NULL;
 	udp_tunnel_xmit_skb(rt, gtp->sk1u, skb,
 			    fl4.saddr, fl4.daddr,
 			    iph->tos,
-- 
2.43.0

