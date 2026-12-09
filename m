Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821462;
	b=zc6llz+AimCL9cUidWbtT7TtI+ku/URRaDEohiDjdff3Mia69cCkYgeH8ymtCXWz3Lfi
	 AYpf8OJNL2A6tky2vS3gO52IXjTgNXy7kZS731/qY3KUer52RUZng6dywuJVWLl2uPQDI
	 0Dwpt6S6uefnM2i0P7+V2Drel4h6dgdy+/cO7WE5alaBI33z1TcjvQaQSvTV+k4nv9x5G
	 V7zlXE1FGVqy6sNXgc47GCIOCSESKkHoOt1XOAOXzrLFb97m48zdx5eQG8fbU55BdnXgq
	 NKIcUwxMqJGYPYbnIdncxF2y5dAlxSYMgVW3xulIO63u/pjCnKroopU5owB6ZqpLxoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lid8R9WfU/bSnzoEz6/Zb6xuA9ljsBo0iBI4kjT3l5g=;
	b=DMAOWL9LZqpl94xDHpm/M3hd+IOA/Tx3XM/9gMnaFpJ38v8G07s29n2v3w5R6gk80EJl
	 LQ/U7D6oWRoxrhYmSVVBqi5wOI/HPallFhf0Rv5xHd9LgUURpvM/VM4r5hQ7PkSdtKzng
	 dpizH1WrRBTnm3WEz0zKAJ+180UjJIIkX2hBYOIpM2jKY+fTG2TwHuEaq/nIOUhuN67Pu
	 vDwpjX8tS4C8+dQ2D2RxLoBq8MeMeQsRa87BwhJwkWC7/Rh/pPOSTX5TtSRR67kvOCQHs
	 Qeofnybuaq8hKnn1Tm3ZTJWWhAIAJmDcwgN28b4uZ+a1H4eUO6c+5kfC8w0FSk1vIrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=TAqYOkSG;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60D7606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 13:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60D7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=TAqYOkSG
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f0458cc9easo10069425ad.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 05:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796821461; x=1797426261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lid8R9WfU/bSnzoEz6/Zb6xuA9ljsBo0iBI4kjT3l5g=;
        b=TAqYOkSG/KlqMyW8gC7DBxHYmCyerExeaPnkM3ePJUzZUDOee1CJg/VAuocHOYzf0d
         TyNf38h6YnI028n1FZVjn32XNA5P9++eeNc6Vl2VZPwYkjXQvZ6LahtgZ9+wf/WS0iF7
         N2Tfd7+SXIBa9Yd9szWICZTU67jWDOljRV4GSvfiG7o8Fr3EkCAYnUVVwPwGlUNw6zhI
         237iIXqXazV0kTUWylwGUHrElrPdp56hLKy/0SYGi9p1QFJodaFYyhaPw6W3h98s2YWt
         a7mU5Ke4qFggY9eHR5tDVISOpKkHmSZ6lfOGvkDVIssVXowcsO9xqiGDfr/rn9abf+Hu
         nqXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821461; x=1797426261;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lid8R9WfU/bSnzoEz6/Zb6xuA9ljsBo0iBI4kjT3l5g=;
        b=0CYEMfIXtB14PZYL/1/D8MNuR5Wf1ipySmpzxMyxHWoYJ/BvNNBEfuKwJFBy3yYBN6
         QV6Zdp0Wrqr1jwpnbqUZEjInY8SPSIwkCZxLFJPMIX3j9OnrkBXXQIw4HCqyC5XIpiFZ
         ycaaiFkOxwCDfWM2CixKhcrk14bSCNgzrq/5l/4m2WnVJxLBleWFMC9vzFiit7ootzmk
         iwxQW8hGAWo4r7PWXMwUxp8jZBWawjV8zKxmiB01sK+FepXQB9CJJvsURAqrWNqwE8qi
         OyUH5cyL+R+n6xjm8NO+jujDtXTCbRgFHBMS0I1a1yHOsbKxz6xyw+avam25TZnr5sqK
         4OcA==
X-Forwarded-Encrypted: i=1; AL+hErFGdIX43TeZBZzLSXIQeOM2o6uzhOtlGMDblynuvsS6s18Di0Biyg4WCw0meX0hMZazdyH6qXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzF5FbXOi/8PQdJv9+L8FdADAV36vLqFLUJ3xpdUXPL940mEBt
	HErDrdOahgC6M6vXkDfwOckN/SHRON7DiE/mnul3+znLmCGotDgEz33sO1JTe9pp306iLyHddwW
	2Z1CHID13X2Dnwn8Tstip2U2Uu4KnsWUFYszL2w6zQd3AYh6IdgXA
X-Gm-Gg: AZFdTZeXdpa/Y35qwyPkpAXAYSPuTi1cRDwFaZo3a8ZOZ4OKWWY5uXAEyV45zsje6Gm
	qxcpHeSbU0bs83Mflo5RCDXTfUNOuH5ePBTvfn8c9zesnt9/ckt5dx8rzxl8zSUaIAMUUh9UBcR
	iz1bYb0hOUQ0fQNAXKSq5elb3xKqhjoRwrS2zoZxWJvQgPxq/sgBUVvlALwdYjN6p+/Px+fm6Rw
	Qwu8z+/cuVr/huxjd2fSoxEUiRxFUthakEED5JqjKn3CIctz1AhII+h2qgB8Vb+WJKaPSbPj7WU
	F/Pj/ELOLPx7CfFhd8MAJkbfHa5Ll2nGmEzQ0VRZbjSH+PxL7Ak4ZTmcmI9XuKje/wp8tnk33Y9
	qNGVbGm8FVHGuGwye/pIqYquAh1I=
X-Received: by 2002:a17:903:32cd:b0:2eb:1bba:abbd with SMTP id d9443c01a7336-2f42c574e40mr28043405ad.60.1796821461211;
        Wed, 09 Dec 2026 05:04:21 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c33dfc3sm726245ad.3.2026.12.09.05.04.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:04:21 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: iptfs: report too-big packets after releasing x->lock
Date: Wed,  9 Dec 2026 05:04:20 -0800
Message-ID: <4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

iptfs_output_collect() drops segments that do not fit a dont-frag SA
while holding x->lock, and the error it reports can be an ICMP error
routed back into an IP-TFS SA. When that is the same SA, the CPU spins
on the lock it holds:

  watchdog: BUG: soft lockup - CPU#0 stuck for 45s! [swapper/0:0]
   iptfs_output_collect+0x275/0x5b0
   __icmp_send+0x59d/0xa90
   iptfs_output_collect+0x424/0x5b0

When a hub forwards between two spokes in both directions, two CPUs
each wait for the other's lock.

Keep the size check where it is, but move the too-big segments to a
local list and report them once x->lock is released.

Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Found by an AI code review agent. Reproduced on ipsec/master without
kernel changes or fault injection. Tested with a kselftest, available
to the maintainers on request: without this patch it locks up the
machine; with it the test passes. Under KCSAN no race was reported
near the change, and a bounded model check (CBMC) of the function
finds no lock nesting and, for every segment, the same outcome as
before.
The patch was written with an AI coding assistant and reviewed by the
submitter.

 net/xfrm/xfrm_iptfs.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a1829..398c5f76b651 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1821,11 +1821,8 @@ static int iptfs_get_cur_pmtu(struct xfrm_state *x, struct xfrm_iptfs_data *xtfs
 	return pmtu;
 }
 
-static int iptfs_is_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
+static void iptfs_report_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
 {
-	if (skb->len <= pmtu)
-		return 0;
-
 	/* We only send ICMP too big if the user has configured us as
 	 * dont-fragment.
 	 */
@@ -1838,8 +1835,6 @@ static int iptfs_is_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
 		icmp_send(skb, ICMP_DEST_UNREACH, ICMP_FRAG_NEEDED, htonl(pmtu));
 	else
 		icmpv6_send(skb, ICMPV6_PKT_TOOBIG, 0, pmtu);
-
-	return 1;
 }
 
 /* IPv4/IPv6 packet ingress to IPTFS tunnel, arrange to send in IPTFS payload
@@ -1851,6 +1846,7 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	struct dst_entry *dst = skb_dst(skb);
 	struct xfrm_state *x = dst->xfrm;
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
+	struct sk_buff *too_big = NULL, **too_big_tail = &too_big;
 	struct sk_buff *segs, *nskb;
 	u32 pmtu = 0;
 	bool ok = true;
@@ -1914,11 +1910,13 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 		}
 
 		/* If the user indicated no iptfs fragmenting check before
-		 * enqueue.
+		 * enqueue. The error is reported after x->lock is released,
+		 * as it can lead back into this or another IP-TFS SA.
 		 */
-		if (xtfs->cfg.dont_frag && iptfs_is_too_big(sk, skb, pmtu)) {
+		if (xtfs->cfg.dont_frag && skb->len > pmtu) {
 			trace_iptfs_too_big(skb, xtfs, pmtu, was_gso);
-			kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+			*too_big_tail = skb;
+			too_big_tail = &skb->next;
 			continue;
 		}
 
@@ -1945,6 +1943,12 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	}
 
 	spin_unlock_bh(&x->lock);
+
+	skb_list_walk_safe(too_big, skb, nskb) {
+		skb_mark_not_on_list(skb);
+		iptfs_report_too_big(sk, skb, pmtu);
+		kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+	}
 	return 0;
 }
 

base-commit: 23e2765f3805a334b6b6dda454df2ff7b7cb1889
-- 
2.53.0

