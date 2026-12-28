Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477247;
	b=MiaJcKzM7QVrvmJ/Z8IBA728e01mmL62QlLR+O3grJWzgjqdDuK7eJjV3NekThwUs6JL
	 jypCV5QPFjId7ox2Zdkk/kfezI993t5tHiPD/Fw4ftZB9Dn7tbmnb1wfNSbzsODexY7hb
	 ewV/2oUbkxetkzNVjKxJsEVIw8NcR4FzYE+jkLdUuq40oFs86kdBQq7YPdDnYHusaiZ84
	 cr6p37l36tvnLsDQJbRparC1LbvtsV4Aiy4d8e39/gtfIvjwB3bQWpp9TikFSmhwogamG
	 fsrQHB8i04eIVXVG5f5oPE06/+E1IOWxUptK7wrUx63rL4ZDGEVWL+smDz6B/afSd4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:Received:Received:Received:Received:From:X-Google-Nh-Sender:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
	b=CBy5wdz8PB8Lj2JsH54/7gcxn+rxWwqNxZhAmrWcadWUH0va/I3Z+sfxBYftStkQic17
	 PaHND2DptIYd9DshAuJlgSQZa49Mr865o+c244i5jpiNprYoNGePuJxmnrIhHAQOVWfmt
	 kRfpflIiXCZk5A8iKtPNSRU6J3yLKPgkUzuXW74Sk1ylPDuWWip3v79YKqd0WbgSLMM/q
	 9Ya+jOihHTi/wHIDX5zotXEP3suQIaUn37adDi78hB83k8eELFMn3FqTMMLzWxxD9fa2y
	 LIblnjOW4MOZznz/tkDPNXu4WnkrOPkw8j/GLwPSLUjGYJaBUBQquUdAsscRNuQ1dQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ya2I/6Xa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF56606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF56606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ya2I/6Xa
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-92483006dbdso58237156d6.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:00:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477246; cv=none;
        d=google.com; s=arc-20260327;
        b=sV6JnojCcmSoaFsQWAExo9vFKxsMaKdwPdTS+8xhor3w+3yWveIWeYgYB8OGSqpQsr
         ViK2EMlZiwEj3bSCTRuD1o/TJ8flFmu9jWLtAx027JncsozesxTLNIo/7yZLd+eVLm+5
         gLb9InRuxv34+iNvPNxAlywwuqiBlKABUyp97aJIqQvNC5axxWQTIYQBzS54tp8klIX1
         ncvXASOihguXcfCr0iC1iXd7tzniBcwQxrh5pLxTPWVrYxqBfzF5XfflDIGaVjeBxJJQ
         MnqpWZV5etEwFWwH5QVUdjNE8Fm1lICo1c7PDXtjDeWlu2BjlD2/MdkRL7k3dKX5eq4P
         cm8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
        fh=R2kIyHmRheconzHlDVt9CPvQOw0pnomdOKqbZhL1AAk=;
        b=LmPUqeFcu+qiWiEIMIuEY6V9azz0mng3tRIgHWssVY6/xELkV2w6qIEcjy2vFWwyad
         EZ05KSuiOc9ym7UQYbYYw9hE6dtSFsm8LnOoq43/aYCSFWs7GpDFyIb7HQFjuuUXiAPG
         3zzTjBmy4dJpnZ3+vVKc//pSZaG0x+NdI0UeOhm755/6Wy8GtQOm3szNEl0Iu3wHEPyQ
         HnWvRHRYNZ4dxI6n4pH6Vt2I6xTKIiO2ykKHCLn1UzlUUQue/FIPJTM2+gOZNecm7TfE
         AjfrF7ePrpYEl4aXiHTurrVjQ5qOkKINAmTA82o1RXaKmhPXHHdCsGtmQt1+0qCx3YI5
         T5wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477246; x=1799082046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
        b=ya2I/6XaEcPH4ronXSubo5YA7VXSJW2qWR4n6tONzuJdnPL6B10XQX5RJhkI15AeCh
         9YOsO0hUMjtiZFQTHRmSiIGji3fL3OsPKaTRV2zt3vjrAgSXRYxcfUzF5Zlv4ew0xhVX
         UOjaCmV3FgajjM8fXC612VBJtlJ38FrNcSLTXtIMtPFmOop44ukMzIiO9xuk0UTYu9s8
         petkg5vYS2OXDt7zbj5/FR5WHxvxB2sa02ERERi82mOnVc1gYjFZDbvVdc9UpdQJ4/1j
         kpSjrcdWxEnqz0eFWOOfVaEdb87+xxCx3Rze7p1SR9OMDSsUdeu/RtpVgTN9lUL9Ee4a
         vVqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477246; x=1799082046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
        b=nPO2ga2BJV+FH8vDsx5qZ+sFLW9oPovevWAezYyI9ZpsOZtTfcwKSK/e7fE5UIjqE/
         liH1hjRq32M90lXtZKHCzQSZWM208BUQ+AzXe6OB7J3gPKzKPDqEDox40HBkQu18qSKI
         O3Ir/NnTyVrHYB41vhOJAkK6hXYG/CHHztcXTjKhcrFelmWyqW3auPvl4Mtyyi09x5JO
         nj6R48iKaBlyxjg886dmOAKHBvw2nvr+FhpgdMLvylnnQSucCqeynD+/itCocLMC2wYE
         EUDV5jKA3Ifgyr2H4Qyv1Drx4QClgKX+eDM7F73RJ6EB4qBBiFHhnv4afuJSeCK4jvti
         pHmw==
X-Gm-Message-State: AB4q+uGYj3V/vsDMmgJKyHATTCIQkzRuXBwo2zUJm3/x9CfQC952Q0rP
	S+DNJG0EVuFAssC9XX0MSX0A/R9kdsoWtXnC89fr63YjtSFSESQ/ztVgcId5+Fkf5hBOyKYndnS
	8ACz8ZHhmH5t0GcVrxelZKTDgbnI2XtM=
X-Gm-Gg: AZFdTZfA09K7PkaiV7RRz2+M0CAca8MQXeNriQ7NMn8gjXP2PAIVIUmAO3i9xT2mrsu
	YPzVNpeKXh1Ct0Un3FXHdmc+8EVZYatGOuIkiV32HMWGL6yoULAIzdshXHKkTOsfnJdIbGjcB2E
	3zqu1ZJUPWCLqTQhVVYfnfyuGVpqS9tGioqFWtVn65S9eCeMqtw9vJftA8zYUgwPJC0VriQPBRf
	X1PXxDwYJrbKQH8RB6dT+kbO+QaYM2vHhvAG/I5I7MWwk0EgS2PtymrSTNQ6RUoySLm1XmCTFO+
	bgtH3PK2239s+etM3qQw0g+7YVJjWGU++7kzIoGZ3WFQ+SmLdBoxp9tGLdPhwgnrsPuLTb7chlH
	LzjYLbg6Uww1pRQUAX6VOiJZQmPUxKO0FPOxW+n64CZE6RpNDfJGjfq2X/THm3aw6PNHENo2f4V
	f3evI=
X-Received: by 2002:a05:6214:62d:b0:924:8f56:4f60 with SMTP id
 6a1803df08f44-9249fe6efc1mr368283036d6.45.1798477245457; Mon, 28 Dec 2026
 09:00:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:00:41 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:56:56 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:48 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:21 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:02:40 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:05:57 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:52:13 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_UprDPxbKOkclZL6xwPNxQW7bQ-XLxHaKvqfhCpFyvnX7vJexvbd_L9IGbfkfSHG-raT574ZM-NBfzRF8DWye9Gu9dMpDwZhpf8JFvy3pBgF4Dn8LkOIfV29_CcDejned4BEcRp3S5Wya6AHH3Tw9WWVmZiwRLo0zwukZ2wH3yfy1hojI6CTfbHgrpCkFI2EUR1TW3YpU3MqcvKXx2s-RJtpBPRmSIvJUY44Hx7ziZYJjHopXNB_B8AssdCSizdNpg
Date: Mon, 28 Dec 2026 12:00:41 -0500
X-Gm-Features: Aa3M54pEUENa6vtYpKH8RW2vZnJfXy17V4hng-m_-NBTd-injeXaqelxuK0k7BQ
Message-ID: <nh-3778980e-62d7-4314-a63d-0b428c3f234c@google.com>
Subject: [PATCH 6.12.y] inet: frags: prevent acceptance of partially
 authenticated reassembly
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	Jeremy.Jean@oss.cyber.gouv.fr, edumazet@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>

[ Upstream commit 6fb4e32f2ce3234ae0c416872e911706a3484430 ]

A reassembled skb retains the secpath from its first fragment, which
makes it possible for the final policy check to accept bytes that were
not covered by the transform recorded on the skb. This can affect IPsec
tunnel traffic, including AH and ESP, and allow a packet to be accepted
even though only part of its payload was authenticated.

Reject a fragment when its secpath differs from the fragments already
in the queue, and keep overlap statistics limited to actual overlaps.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
[ jiawen: Adapt the inet fragment API and IPv6 statistics for 6.12. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.12.123 QEMU queue probe accepted mixed secpaths
before the fix and rejected them after it. No end-to-end IPsec policy
bypass was tested.

 include/net/inet_frag.h  |  1 +
 include/net/xfrm.h       | 17 +++++++++++++++++
 net/ipv4/inet_fragment.c |  5 +++++
 net/ipv4/ip_fragment.c   |  3 ++-
 net/ipv6/reassembly.c    |  5 +++--
 5 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
index 6aea2d1ac376..c1fb419a9cf0 100644
--- a/include/net/inet_frag.h
+++ b/include/net/inet_frag.h
@@ -173,6 +173,7 @@ extern const u8 ip_frag_ecn_table[16];
 #define IPFRAG_OK	0
 #define IPFRAG_DUP	1
 #define IPFRAG_OVERLAP	2
+#define IPFRAG_MIXED_SECPATH	3
 #define IPFRAG_TOOBIG	4

 /* Max sum of the truesize of fragments in a queue. This keeps the sums
diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 1c5bef6de4c7..1329c3148063 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1129,6 +1129,23 @@ secpath_reset(struct sk_buff *skb)
 #endif
 }

+static inline bool
+secpath_equal(const struct sk_buff *skb1, const struct sk_buff *skb2)
+{
+	const struct sec_path *sp1 =3D skb_sec_path(skb1);
+	const struct sec_path *sp2 =3D skb_sec_path(skb2);
+	int i;
+
+	if (!sp1 || !sp2)
+		return sp1 =3D=3D sp2;
+	if (sp1->len !=3D sp2->len)
+		return false;
+	for (i =3D 0; i < sp1->len; i++)
+		if (sp1->xvec[i] !=3D sp2->xvec[i])
+			return false;
+	return true;
+}
+
 static inline int
 xfrm_addr_any(const xfrm_address_t *addr, unsigned short family)
 {
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index 8ecd70b4f20f..bce0b95befcd 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -24,6 +24,7 @@
 #include <net/inet_ecn.h>
 #include <net/ip.h>
 #include <net/ipv6.h>
+#include <net/xfrm.h>

 #include "../core/sock_destructor.h"

@@ -443,6 +444,10 @@ int inet_frag_queue_insert(struct inet_frag_queue
*q, struct sk_buff *skb,
 {
 	struct sk_buff *last =3D q->fragments_tail;

+	/* The reassembled skb keeps the first fragment's secpath. */
+	if (last && !secpath_equal(last, skb))
+		return IPFRAG_MIXED_SECPATH;
+
 	if (skb->truesize > INET_FRAG_MAX_TRUESIZE - q->truesize)
 		return IPFRAG_TOOBIG;

diff --git a/net/ipv4/ip_fragment.c b/net/ipv4/ip_fragment.c
index 62c8bcbce628..eb592c055434 100644
--- a/net/ipv4/ip_fragment.c
+++ b/net/ipv4/ip_fragment.c
@@ -381,8 +381,9 @@ static int ip_frag_queue(struct ipq *qp, struct
sk_buff *skb, int *refs)
 		err =3D -EINVAL;
 		goto err;
 	}
+	if (err =3D=3D IPFRAG_OVERLAP)
+		__IP_INC_STATS(net, IPSTATS_MIB_REASM_OVERLAPS);
 	err =3D -EINVAL;
-	__IP_INC_STATS(net, IPSTATS_MIB_REASM_OVERLAPS);
 discard_qp:
 	inet_frag_kill(&qp->q, refs);
 	__IP_INC_STATS(net, IPSTATS_MIB_REASMFAILS);
diff --git a/net/ipv6/reassembly.c b/net/ipv6/reassembly.c
index 34031424c978..8206be907f17 100644
--- a/net/ipv6/reassembly.c
+++ b/net/ipv6/reassembly.c
@@ -236,9 +236,10 @@ static int ip6_frag_queue(struct net *net,
 		err =3D -EINVAL;
 		goto err;
 	}
+	if (err =3D=3D IPFRAG_OVERLAP)
+		__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
+				IPSTATS_MIB_REASM_OVERLAPS);
 	err =3D -EINVAL;
-	__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
-			IPSTATS_MIB_REASM_OVERLAPS);
 discard_fq:
 	inet_frag_kill(&fq->q, refs);
 	__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
