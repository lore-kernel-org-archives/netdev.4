Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467810;
	b=aWvHmYMUct6v204cmPAut4W3etsPhhdtvL08LA0xqHf90akGmEJWzIxR4OaNcglJF1CR
	 r3N4DTxLwV54CnixtWaaNipUvXECqONonnMwMr3SBglUvK8oc2pHUsjtYhH2inB67BcDK
	 5YjRU6UjJ5pl0XbHU/USqQq+8dbmipOS+3sziARindQBEJQIDXcYbD4hTR28+fMxgrYqo
	 GxAHzM/T9z5/KUILbE7p9PxQuJQxym4U36rkL7SUvujRzaYgHn4Rhfk5aRgX8mzMTVPBA
	 /JQCULDclv3u2P9yVRQdJEbdhspEiR7znBi3rCGCJULnpBQZGtjGIp7A1z4dUH+UtIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tN7ORaTRs1ojjv+pznBat+S6Za+IOHosWchZ9GrjmAk=;
	b=kZgVb9Qhg4kQPiH1X/u8tVuJpHx5eRqxlA017MsbNIAi1vBOmWcOotB3JluRnPKTPzqc
	 0mRn0jLrwdK97ajugtLyDmwPybyooIhS7CyQ+bPlOuJVaRM6FKLChG/RDVeuwWSuLrZaf
	 V8Ww/7jvBp5ThyUBFqRO9dg4QvjX0hRMjCxzXHLp6g0l552vq4hrrENbnlGaieR5p/Vun
	 9LaUIbvkK+mBu5XyU7rN6O1mneQs1byWC4gedXhHjqKp6oBgmpr3PAlSl8K11JAbGqTX8
	 EKAZ8nu02E93trss6L7oNzubUV/F6jwYQcxeSV4KcQJLd++JnFMD5fQBBAFVJJKPHuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mX6Z+f+W;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02548606A682
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02548606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mX6Z+f+W
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so7445798a12.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467808; x=1799072608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tN7ORaTRs1ojjv+pznBat+S6Za+IOHosWchZ9GrjmAk=;
        b=mX6Z+f+Ww9lDYyIqxEuiduZiilFDqXrkXCZbSHRA6Elzbv3cdVejCdZDLebGGDIP8T
         MO70Sx+7Q8if3zJDArf3XcMiz3pXRKX1+f2jlx3yTmUfvZQauIYdCxLNmPLVW87+Bexi
         tnCzNImRP5HRskOBVY0OJUp6zJ8rQeB2ff4HuO759GdZfvhGVC84BnIkU7HZ0yAzoZSY
         SukWX8P/Ry1M52eDvYDSFQMNogMYnruCvt5tEByPOr8MlQ740g1tlx4xpSL87y4nqhHr
         8NWvM38WCfWmArAZWnOu7yx5vUEIEOJgsWX6yujZRfrKiICKLKTBmbOeKJIa1pnHkLcK
         ME7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467808; x=1799072608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tN7ORaTRs1ojjv+pznBat+S6Za+IOHosWchZ9GrjmAk=;
        b=1yDkjLstOLs+hdIVoFbVI73+CrEPrPWdVjGYDvqlhtzdu6rqybGCl1jyeHL/KVBXGy
         2zMHqSJWrbyFk/BU87RLnHUyDm/ir4tQi6Z8JTr7Q4GP+iO4fN6CuiG7juC5ot6O9Ab5
         pOdpP+WpGgOzh+0S/+17iGQTz7HH9kncwdx4wmhC7wknq1akgT/jFFebCrHtXS3uCcoe
         d8eThkP3cmfTPASSgekN8njeIAVdnNUdm9vRHxqOpYVfZ2myKWqOAknk12UxnnK9n8xv
         oW2TGAoas0sOBKOsaJULEOKGyrGV+JpBZl8408ZeeYBfaYWw2hc9DT1tU650Ul7uvcKq
         vYwQ==
X-Forwarded-Encrypted: i=1; AL+hErGasWKm+rzsC9rBin4GC1TcFvwMgznBHjTVxGoA+4C/NKn4rTZD087LmX4A90LTkgWHPDXaLRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkXBSRpF+H5aEXOmZEmPO1m5K8PsAg5iYoF1nGA85Eqsiyx97w
	AXWvRptPsimaAsUp9db+Xjk2qr+XNf2RepjC0HYy/YAArD4YoL123d8x954Z9PRCwA==
X-Gm-Gg: AZFdTZfRRb+bVhtlRe9VrAwcQ5udp8q4nnCvj3csTE575qWneDnDJJXX0t7JUnZxpmR
	b+lBqsgnhFEto+xM6ggORKJx0q3dMPtCx4iRHJIXSnYtuHpPKEzU/XLD7DysXkvzKu9p9cc0TPz
	HU5vkDk711zTiu9pjvmWcceizsiUvjltIi5rkarOAz8vQrG46PCz+C2DPaXM+BmvlMFL6lL8UNg
	I5X9EUhmmOWh0qksnbP+px2xx0xb/2T+kBrHv0wb1BqUPXt+NscMJf0nOObCZzl2xwAOmbowC8x
	Z3Z3EeEZk6SMs19DeHKn3d6QA6mcXR/v4T28UEpnI+Hfw1/rZ7/1JVVjfQurNu4d4z5IIMrmpaJ
	MOx/pPUbFfAGbQFN/N4DA346tO3oN6A0ZBpeAVlJprLLyp4qqA9XHUXPh4S1GYIFG6YIQMSkuNi
	2aYFJDuCosWgmtaETX6AG0VK5tSuEfEiQ8ezeGKtB0VdRICNi1+Z2YCvnZrIPNwGx/8L6694dKH
	QJ1KHqNoaJZHPddqTVi6vmY8+FWO72hHfAON5WP7iqQAGAeE64lppfW3l4YFQDOt84jcs9LF9PX
	//UtP3pFEqsVQfZslOxQm05if1R1OA6kyGAUd7oXO+2FHFucosNgqQgsgvZ4uEtLl0cGlfM2eN+
	jHJ68bpJxC6hoZpwNhsWkFi+gfFui7/4tz0d9x7t7v0S907ApCbTDrwpibxrjjeKfIVBcPgpiKF
	kWWVouFg2Vbm2aXdptzoujVOSQSPUvPuMWne68ny6Apg0ZmMSnJ5GX+szfID6humC7QTpouSUQx
	Dx/Q6dO+ZJj+0UbdHNLPi0cqFnEudAwP44f6we4VMjnf0G2X+Oi9ljWn5hcqmpGpQK1tpav/nYC
	frCT/fe/Rcs84MeUsP26XV6IYpfWtnI0aK7jowD2luVBqIGaRbv4NiRUiC3zo5U=
X-Received: by 2002:a05:6402:3553:b0:6d3:bb8a:16 with SMTP id 4fb4d7f45d1cf-6d3bb8a074dmr8871745a12.19.1798467808205;
        Mon, 28 Dec 2026 06:23:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm6971373a12.32.2026.12.28.06.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:23:27 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	JongHyuk Kim <malhyuk97@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Sanghyun Park <z2ad0nam@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: make the head private in xfrm_output_one()
Date: Mon, 28 Dec 2026 15:23:25 +0100
Message-ID: <20261228142500.xfrm-cow-v1-1-julius@bairaktaris.de>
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

The mode and type outputs that xfrm_output_one() calls write into the
head of the packet, but xfrm_skb_check_space() expands the head only when
headroom or tailroom is short. Another clone of the packet sees these
writes.

tc mirred can send two clones of a frame into a vrf or xfrm interface
with a transport mode ESP SA. For the first clone xfrm4_transport_output()
moves the IPv4 header to the front by the length of the ESP header and
the IV, 16 bytes with AES-GCM, and the destination address then lies where
the second clone has its version and header length. If that length is
larger than the second packet, skb->len wraps in xfrm4_transport_output()
and the ESP header reaches past the end of the packet, for a frame from a
tap device into skb_shared_info:

  Oops: general protection fault [...]
  RIP: 0010:skb_release_data+0x7f/0x170
  Call Trace:
   sk_skb_reason_drop+0x53/0x150
   xfrm_output_resume+0x254/0x650
   vrf_xmit+0x3b5/0x4d0
   dev_hard_start_xmit+0x5e/0x1c0

Other lengths crash in the AES-GCM code, which gets the wrapped length.
An unprivileged user can do this in a user and network namespace of its
own. With IPv6 the second clone leaves with a destroyed header.

Let xfrm_skb_check_space() expand a cloned head as well. SKB_GSO_ESP goes
into the shared info of the same head: set it behind that call instead of
in xfrm_output().

JongHyuk Kim reported the crash on 6.12.123 for a vrf and an xfrm
interface, found in an LLM-assisted code audit; an AI code review agent
had pointed at the missing check before. I confirmed it in QEMU on an
unmodified ipsec tree as an unprivileged user: a vrf crashes in each of 3
runs, and so does an xfrm interface when nfqueue holds both clones behind
the header check in xfrmi_xmit(). With the fix neither crashes.

Fixes: 1181412c1a67 ("net/ipv4: VTI support new module for ip_vti.")
Cc: stable@vger.kernel.org
Reported-by: JongHyuk Kim <malhyuk97@gmail.com>
Closes: https://lore.kernel.org/netdev/20261224125300.1460537-1-malhyuk97@gmail.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Up to its v8 this was patch 1/3 of my net-next series "net: keep the TCP
fixed-ID flags on the header they describe" [1], for a packet socket that
reads overwritten headers. Since then SKB_GSO_ESP is set behind the one
xfrm_skb_check_space() call instead of behind a second one in
xfrm_output(), which expanded the head twice for a device with
needed_tailroom, and the patch has a Fixes: tag (both Sashiko). IPTFS
writes into its packets before this point; commit 3a27b953b4878 ("xfrm:
iptfs: don't modify skbs it doesn't own when aggregating") fixed that.

The Fixes: tag is the first device that gives a cloned frame to a
transform without a copy; ipip, gre, sit and ip6_tunnel checked
skb_cloned() at that time.

The crash runs were done with and without CONFIG_INET_ESP_OFFLOAD, and
with it on ipsec-next 4d12fa4df5c15 as well. With the fix, a second clone
that waits in a netem qdisc leaves unchanged behind vti, vrf and xfrm
interfaces, and xfrm_state.sh passes. My BEET series for ipsec-next
changes the same file and merges with this patch without a conflict.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/20261218102241.3268842-2-julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 8a627819578bc..b48cb9238ac9d 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -36,10 +36,11 @@ static int xfrm_skb_check_space(struct sk_buff *skb)
 	int ntail = dst->dev->needed_tailroom - skb_tailroom(skb);
 
 	if (nhead <= 0) {
-		if (ntail <= 0)
+		if (ntail <= 0 && !skb_header_cloned(skb))
 			return 0;
 		nhead = 0;
-	} else if (ntail < 0)
+	}
+	if (ntail < 0)
 		ntail = 0;
 
 	return pskb_expand_head(skb, nhead, ntail, GFP_ATOMIC);
@@ -574,6 +575,8 @@ static int xfrm_output_one(struct sk_buff *skb, int err)
 		}
 
 		if (xfrm_offload(skb)) {
+			if (skb_is_gso(skb))
+				skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			x->type_offload->encap(x, skb);
 		} else {
 			/* Inner headers are invalid now. */
@@ -830,8 +833,6 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 		if (skb_is_gso(skb)) {
 			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
 				return xfrm_output_gso(net, sk, skb);
-
-			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}
 

base-commit: 40f7f119586979589eaa2d7943ada386cee8f16e
-- 
2.53.0

