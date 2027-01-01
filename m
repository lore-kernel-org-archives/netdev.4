Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779659;
	b=AZE+qGAblHextQHOyIw44l5h938LDrprFGReRop1LUjOKNZVz8AbOv2KQ333c+ngfcqh
	 26qdxNNl3HLLasFVdlDJRgb/IFGVq7b2I955PthiHjHI40fufNb0z5vnichSDUUWTXX4n
	 xjS1IS8RxjE2RE2RzCWq1G4L95iEEmd3QpxiZSBYzZExdNoInFDNuITVBSo1JDYlQcrC9
	 qWq9+GTK6voD4jexkpCoHdOz6lMeUw+bS6hTtFlOb+pIwq8RGcoxWx6vQVQ9L+jJre9xy
	 /Jt1Ilk2DotBx65Pwp6OKwOj+S3UkH8baOqlUX3H3HbNuiKBTUgRp1SWlH5k0OKhKkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XqvRlpal8Oi74hYir1mbwgV3SEvXR6uWuGt+GE2VhP4=;
	b=X5eKLXDFWJKgxJDkbXpYWyhGrevTHvGQH4wen+Trecnq7vZb3QepPtFZ8r3BoEaM2sLL
	 +PXK2U7+HEy/n3O/en3uY+o4E4RKz9bg2YtsFAy6oHFooGHTavvtCx07JDhXLLKGVPPXS
	 e7CTyCAvcVFISWCfpCWhW6LMMTGC8j1jeSL4Vk1OQeP0xosJ6xKvbYbs4c6lLxW6CnN6T
	 wkJBbbsEHb2I24gGqE6dBm0t1MtYiSsFeKCsUqcws2gAjRBbH+JLV9WG0sL0SlJ812fHn
	 c9SEJhUyauW6GKFSrVeWAZYfBOCCN00vmJqbtxUSeesq7kA1fBRb3SA1Pw8wuF7JyFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhD3kdYp;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8CE606A68F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 05:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF8CE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bhD3kdYp
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8f37c79b2so84088427b3.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798779658; x=1799384458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XqvRlpal8Oi74hYir1mbwgV3SEvXR6uWuGt+GE2VhP4=;
        b=bhD3kdYp0i9D04P233kk+cEbeKUX3Xw6J+Vq3THDYWsyRHVb2wlaKmHp28Je6aBfGI
         jeYkKTnjdyphcMAFMwj6SvFPmxEDeg8E1uu54bRxszMwDKOlMrknhMjIvlcmyul40R+K
         lzcUvWc3CXfj+lR//gLEkmNkMghYXe8I25xVDDy3Ka0q8VAyUWPP38TKxFL1fA9T4QYa
         NJ5Wmg+F0g9SSTBYhRorJbkX35pNJrxLtJtchkCji23WYFHTcAwUNob77/+sGR08f6iM
         8AXROtUYfwYgxJwK5iiLXdx2H7wq7n3KyvpVVcxzZnnSb2Md7jXjSqBJZq4ZKslTbl1G
         B7dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798779658; x=1799384458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XqvRlpal8Oi74hYir1mbwgV3SEvXR6uWuGt+GE2VhP4=;
        b=G/m97MkbW/a3cuZe66mF8NNZdFhardvvqH4YjsuLPtH0hbjH6Leao863x4+dgtUHng
         /qfDncuAJ4UD9nmMIGjLG9lwCC0ABhPN6nygpSg70GXYDBqISwD3WTSdlAV9TEgbznUb
         mPG1kKqvlW1aa4iScddcvG1bjBwvI9J/R7xhpJ/Z+rDDxjCqSP66qP/fYjmCWTkvyzNa
         Oz0FSrZpPbgCZrRKqiuj8WqBagM+qEFEwhQ7kX7Y6wyKU3wHPjc+KTWIlwpO5QkAi2GA
         ACPfQtJFfw8eH33/bTIyhaRnU9CIpOw+vRotWaSMhOZf50l7WmTB7ztrggtpEpuagPug
         9Q3A==
X-Forwarded-Encrypted: i=1; AL+hErH8Dyt1SREdEDrP/5ILMtoF+5nYyU4LxdIszayHEhkGlpXRTOe4pF/tSEsQ4LfdJW4ohFTZFJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb4soSF129huv0ZoNcsOAnWuT4DbvFbuBCprXRG5+2GN3YlG1t
	aC8mZRY702S+i6vTgGppZaFiIvvKltpgZ+ZFiMcCxgowcd5qJp+W//G1
X-Gm-Gg: AZFdTZftJbdXtwDCGk0OVla3C+L6tpBBgpA4fbAPpbJTQK+pfMgHaPNCg2sbgdh9aLv
	jzhLusUiGm4PPW4Ll+7FhAGAgRW5HIH+ylcXUjloPMuMh42iDpjUEcmBSDmEbIE6ijl84kwZsP4
	qbWijVHbsb1QPkcS4DFsc85sxJXwwUUOCcXFkyeIxms+DvV6MCmNZe9+Bc1XslksUC6I7NVdouQ
	VXANCBbCMYMJeYLHBXasb7yNsuB2l7tu4IUumS+nZkUrMPxhVSYB5N7TxDuz0PYW6Lm/2yn0rO1
	0nHHcJY/oZhE+LffNy1SCpim7jqkH2R9N2FJofdvXve7m80kSOD+KmnPtbl3pfHUTdzagO4nJT4
	6r0+e+AK4Ctk1NclqsPh/HDT4U2cRYZh2RwWCaM06TKYEVuNlLiPnoRKsmntpibhD+CgOCT3WP8
	ohq/tjd5W72rk1CgGj+2gmWeJEbGxfXVLce4rFnBSYy2Ckf1PoNm1tAcNDI5zjRccdIgCe6yIrS
	mlwA7y+5NO3554ACD+5FyymU+tM4zZr/qtXthm6UWJeCGJAntQwSS19ONKbUi6UFpMzj+TbQ9wh
	mcc6g4tX00dCUkMyfiS58OTWDXEWIvkeHyNw8aoes1T9Q2DgH29Nda1NfmoWC2Ouyg6fcA==
X-Received: by 2002:a05:690c:6181:b0:8b9:729:e7e1 with SMTP id 00721157ae682-8b911a2a5aamr113820697b3.13.1798779657762;
        Thu, 31 Dec 2026 21:00:57 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b90c292db4sm139236857b3.36.2026.12.31.21.00.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 21:00:56 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: edumazet@kernel.org,
	ncardwell@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: kuniyu@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>
Subject: [PATCH net] tcp: update packets_out when a retransmitted skb is trimmed
Date: Fri,  1 Jan 2027 00:00:47 -0500
Message-ID: <20270101050047.17245-1-juanagusnicco@gmail.com>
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

__tcp_retransmit_skb() calls tcp_trim_head() if the start of the skb is
already acked. tcp_trim_head() recomputes the number of segments of the
skb, but nothing subtracts the removed ones from packets_out: the later
tcp_adjust_pcount() calls, here and in tcp_fragment(), only read the old
number after the trim. If the trim removes segments, packets_out stays
too high for the rest of the connection.

A remote client can trigger this on any server that sends it more than
three segments, the last one short. It acks up to the middle of a
segment it has sacked, and then sends an older ACK that sacks the
segments after it: SACK processing merges them into the partly acked
skb. The client then stays silent until the retransmit timer fires and
trims that skb. Once everything is acked, the loss probe or the
retransmit timer finds the queue empty and warns. With the loss probe:

 invalid inflight: cwn:10 out:1 sacked:0 lost:0 retrans:0 [...]
 WARNING: include/net/tcp.h:2760 at tcp_send_loss_probe+0x1b9/0x210

If the client also closes its window, no timer is armed, and the socket
is never freed after the application closes it.

The error also adds up. After about 2^32 leaked segments, packets_out can
wrap to 0 with the FIN still queued. An ACK of the FIN then does not
remove it, and the loss probe trims one byte too many and sends an skb
that has a length but no fragments. With igb, the client can then
receive data from a page that TCP has already freed, a use-after-free
read that can disclose memory of the kernel and of other processes. The
driver can also read past the end of frags[] and panic the kernel. Both
happen in a VM with the counters set by hand instead of by 2^32 leaked
segments. KASAN reports the read past frags[]:

 BUG: KASAN: slab-out-of-bounds in igb_xmit_frame_ring+0x3846/0x3c40
 Read of size 4 at addr ff110000074e4b88 by task swapper/1/0

Fix this by reading the number of segments before the trim and passing
the difference to tcp_adjust_pcount(), which also corrects lost_out,
sacked_out and retrans_out.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
---
Tested in VMs with a client that repeats the ACK sequence above. Without
this patch, packets_out grows by one almost every time and the warning
fires. With it, packets_out returns to 0 every time, also with random
response sizes and ACK positions, and a socket closed while the client's
window is 0 sends window probes as usual.

It applies as is to the 7.3 and 6.18 stable branches. 6.12, 6.6 and 6.1
need a small backport, which I have ready. I ran the same tests on all
five, with the same results.

I found the bug during an LLM-based audit.

 net/ipv4/tcp_output.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index 770b1f2a78f8..a0823cd9249c 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -3663,10 +3663,14 @@ int __tcp_retransmit_skb(struct sock *sk, struct sk_buff *skb, int segs)
 			err = -EINVAL;
 			goto out;
 		}
+		diff = tcp_skb_pcount(skb);
 		if (tcp_trim_head(sk, skb, tp->snd_una - TCP_SKB_CB(skb)->seq)) {
 			err = -ENOMEM;
 			goto out;
 		}
+		diff -= tcp_skb_pcount(skb);
+		if (diff)
+			tcp_adjust_pcount(sk, skb, diff);
 	}
 
 	if (inet_csk(sk)->icsk_af_ops->rebuild_header(sk)) {
-- 
2.53.0

