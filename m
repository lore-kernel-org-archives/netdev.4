Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573637;
	b=fHS871vU05IcipCnxwe821T4zQMGzNGsC2cViFW3kdSwY+HObMUKXOeStpMOuJaaqIrs
	 rDdYS9E4b8MtAf7Xrx3KENwcBuCuxXms/0iVXrdj4uGpUYeg+o8fflFQtUZ0HOtTF0jJc
	 h5eKm1manJ4+teaXiLnTDKyQB4qfxFkTzyALIRu1fPXDFafOF24TET1JQw3Dvuzlz+1LU
	 exp5wfrhJi/zs81sEhHuclysYP1eL1HlopmE8RcK2Prs0Jw5/RKI9+iz6P0J2KvldZATh
	 AK7A6epye7ZmzR2UQ50nnzLUuLiUGBCOqAgj9P1ZEOsS3ZmxJQEyWjJC9MKwSKxcHJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZEh8v92HguP51B26qwfOJBvhrQcUU1a7zOg6jayyjvY=;
	b=lDDdNiwA+N36OTfK/zMx7OJ+JM52Qix9wT+1Kh367Xs5G0HdJIgBpuA61QqnJtfREv6g
	 vNVi7HeJGErOE4X7lS+i7wm0z2lgHe9fgsVDGLC9nxzmGHhpFkJg/v7O1d+MVQUR07Jr3
	 Q4lB8Yh0TFVGlmP6EBxqcYL2mK2+691+s8JYtYCvR3IYMr4Gr1e4iv8PpkoCb/e5Gfwo7
	 956MamvBjwzPSxJHWTAo9tFFCgtBknSoRjMJXxFi4wk9pVlvkfaS3I4b9V8jWq/YOf+bm
	 CUxCpTytPiWbMUqpRwHs6djnOekqsq9ZMvQPN2hahxC782oKur/lXmlJggTYzWveWnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=YCUCKoK2;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0853F606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 06:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0853F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=YCUCKoK2
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-3869f03af6aso381991eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1797573635; x=1798178435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEh8v92HguP51B26qwfOJBvhrQcUU1a7zOg6jayyjvY=;
        b=YCUCKoK28PT+xUGcw5bRW6Fau/Fia8MlNA2N3l9dy+X3VmCtslva7XjDv6gzHh1MaA
         Ax0Gyx7RhH1QjW2CXRXGT3nS22I3ERziN9zrAd7Ak0vFAYPFCmZ2bHt0SmpguMsoVHxY
         23i7f/PUigmixiPNSMmxhVbvWM+IFkXVLyHFh1sdMBLfuNS6x/bqvBAjNlQ81qoEkFm3
         Q/WKDybw5gaoxWQGK19Yw+ha5E57jWPrD/orb4IF+ZTmGz0PHZSPHWfhfoE16x/udWPz
         zweDBX7qpw743FwUBsJ1eLLxKdUC4ovjCz19jFKoCYDV9zATxfjopBDEI9kVFBJDsW3S
         uBBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573635; x=1798178435;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEh8v92HguP51B26qwfOJBvhrQcUU1a7zOg6jayyjvY=;
        b=EcHqnDYH5EyTM5OXsVhCDOFD4bzqrqVgBGrWTGCV7m8kx4fANMSCTfSTwKP1kpSaCS
         EF47EsWLI01zbzr22GgEHMY+eNUKxCO9n+o4nF6HD47imNAhwckykvOuWt5gvC7Y/3bK
         44OaXr+NM3yxYuj3c6s9Ooh/OIFWX8Wu3+ZjfViHvtwGiNRcF+Ag9fi9j5uc8AO0Ih6d
         PFiQgNAR4lKHOhfEo53/o7Jdt2CWS/GJhKlUdJE2BzHdx2xXgfwk6gMi47R51y3J7ZAO
         S0zXFelHjB0jiWMaeGdDdoUrP1fVAa+ieBtgoDnoM+gwxBbUhj72txja33ikcfztKsKb
         apmg==
X-Forwarded-Encrypted: i=1; AL+hErF+SzzW4NIiKkKkxmI0KUnfhVHPZmobqFDfoiH1O4rUU08+xZVVrZyl2vQhfC+VY0HW/SN5PLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7BxZCHRyPa4876IxxO1bclTlCAb78pbVAgh3g9JY9FxDsdx1p
	3Vw5d7bfjmNUMsXwck6Mc3n+VhGISD3EbRT6SSMe2e1E3q7vlbSZVwy1n3qbyXhFzghH4OFbE+e
	5o0+fMHk6o5UQL+XLJy2cCHmI4K8RXErASA7JGdR1xhM4MC8OR8Yt
X-Gm-Gg: AZFdTZcBdHn9bruhvZkcDnr2wFWlrYW19aDYBgSsP+JETJedIUIxETGI62tLob0HLC+
	dyf8Vl/wPXPuYs+0TyB/ueK0gUNHZMTtybeSga6EPUzqxPPi10YK4f0r5Buqr8+Pr4NFtdpa35/
	nX4RkcIShOBsZ07BTV/04XCdlk18zb3+1X7kSBbTbTPufcebM1ITCNbsr7zYcXHPTM8dvfzSwJW
	ZB831CgdZB42uFsw6sd6Vr9gRvhK+JvwmzbsehEIngoyLB6/cjcGROYNjLy6Hlj84v7wjXVuVJa
	4giW50utnGw3AQU8A22hpUey2/skRSN1SFNlczCNpkdoT15SOjR+XU3p+3edomv0tfT6czmDka8
	OFy3rMa0BC5kv+UkCi069wNEI/so7eYI3ZmIAjg==
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr8452531eec.8.1797573634812;
        Thu, 17 Dec 2026 22:00:34 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a418b5f0asm1016750eec.6.2026.12.17.22.00.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:00:34 -0800 (PST)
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
Subject: [PATCH ipsec v2] xfrm: iptfs: report too-big packets after releasing x->lock
Date: Thu, 17 Dec 2026 22:00:33 -0800
Message-ID: <730af152-1c74-4eea-a3bb-110b3260f681@mid.andrii.net>
X-Mailer: git-send-email 2.56.1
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
v2: rebased onto ipsec master, where "xfrm: iptfs: report the too big
error to the frame's own socket" dropped the sk argument of
iptfs_is_too_big(); the report helper loses it as well. No other
change.
v1: https://lore.kernel.org/netdev/4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net/

Found by an AI code review agent. Reproduced on ipsec master without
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
index b5957d013ebd..36bdd62854ae 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1836,11 +1836,8 @@ static int iptfs_get_cur_pmtu(struct xfrm_state *x, struct xfrm_iptfs_data *xtfs
 	return pmtu;
 }
 
-static int iptfs_is_too_big(struct sk_buff *skb, u32 pmtu)
+static void iptfs_report_too_big(struct sk_buff *skb, u32 pmtu)
 {
-	if (skb->len <= pmtu)
-		return 0;
-
 	/* We only send ICMP too big if the user has configured us as
 	 * dont-fragment.
 	 */
@@ -1853,8 +1850,6 @@ static int iptfs_is_too_big(struct sk_buff *skb, u32 pmtu)
 		icmp_send(skb, ICMP_DEST_UNREACH, ICMP_FRAG_NEEDED, htonl(pmtu));
 	else
 		icmpv6_send(skb, ICMPV6_PKT_TOOBIG, 0, pmtu);
-
-	return 1;
 }
 
 /* IPv4/IPv6 packet ingress to IPTFS tunnel, arrange to send in IPTFS payload
@@ -1866,6 +1861,7 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	struct dst_entry *dst = skb_dst(skb);
 	struct xfrm_state *x = dst->xfrm;
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
+	struct sk_buff *too_big = NULL, **too_big_tail = &too_big;
 	struct sk_buff *segs, *nskb;
 	u32 pmtu = 0;
 	bool ok = true;
@@ -1929,11 +1925,13 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 		}
 
 		/* If the user indicated no iptfs fragmenting check before
-		 * enqueue.
+		 * enqueue. The error is reported after x->lock is released,
+		 * as it can lead back into this or another IP-TFS SA.
 		 */
-		if (xtfs->cfg.dont_frag && iptfs_is_too_big(skb, pmtu)) {
+		if (xtfs->cfg.dont_frag && skb->len > pmtu) {
 			trace_iptfs_too_big(skb, xtfs, pmtu, was_gso);
-			kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+			*too_big_tail = skb;
+			too_big_tail = &skb->next;
 			continue;
 		}
 
@@ -1960,6 +1958,12 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	}
 
 	spin_unlock_bh(&x->lock);
+
+	skb_list_walk_safe(too_big, skb, nskb) {
+		skb_mark_not_on_list(skb);
+		iptfs_report_too_big(skb, pmtu);
+		kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+	}
 	return 0;
 }
 

base-commit: bc86677763374a47d1722270f7bc5d37d586708a
-- 
2.53.0

