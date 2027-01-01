Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790589;
	b=LT8DHAZUPJzLd8IXCeGBzIM1dnhd2PtrGOLTpWIzOA9VDoK/DAQECuCgukraTRin1iGP
	 6jjV5rjm1tfUIeCaL5ZxWG9PRM2Hp1BWswcY9d7yL7sDFGt7FUNZZR2wbBLk2XR8Fr0Mq
	 bYmCE0r7aP30hvQx3X0VUf04+XNRyWGj3a9p4oSazKWImGB7S/xN/efrt+iWTTPGdCQ+s
	 fC/9pF48H66LQPAJdVL/qLnwZ3KnDWMoUg4b3bpC8TgzRD1J24Co23rDvwp8xs2OpJ9a2
	 H7BM4VPWtbMSemPgTw0943WtHi8/6l2xNFh7CN29ATPFRhceV7eme1zCAURQA20DlyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/ZLVyjXLwKNpyddeZTXry8hwHhaBPCmAalAfvJFFQyI=;
	b=5GdHHofZYV9d05LbFbfwAxhqrhjn/ykdb64g9+VEFmZ6UPhoy5PxOP0L1+oQM1ynOahB
	 l6o6Y7mc+n23VbOmgEUPyZtd7sdF/DbdT2NIHN8c+l8YT8tpGIUemZU89XuUItaBeyY3Q
	 f6zVSVAF/H900VM8uQagzOxY6bliRhHbMqIDtfaQAxUd+gBXp9jRtst51uG6f0WbBU5wt
	 bL4kDWdT3QhjBboKgV0G0HknaunJI/l9DThTMy57aoGbVbDGrNdsu9hQUz0fatQ18JpdO
	 KRKB2lXocfv1/fZff0icXNYOhnvDo/Xw6Hq49kiyP/jkf0247ONB87+Ksy7DOMiDCeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQyUK7ay;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB61606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 08:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQyUK7ay
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5c2c93c16so5796220e87.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 00:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790587; x=1799395387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ZLVyjXLwKNpyddeZTXry8hwHhaBPCmAalAfvJFFQyI=;
        b=OQyUK7aye3e2yanDUqzfXyW8HBYakFBRQIe3Cd3cj2JRtlGjb3NsZIIcJBaxuff48A
         riyigzx6CYLl/gncG6HaQuxexn05RSaWqTjxLnDOJ/+jSr7pu9uBOs8Wq7B8IrL3BiiL
         TA4T42YmgWVavh9547AZiQHJDpL4hJ+isKU2qInUUoX3cK0Wk6t9DH6XOz8E0iaiYEbb
         qlazmYEYJwtRlpDX+BqVZzq7wnXxEIUhZGYS84z/atfcQX46q3Zk91rHEVZXH4CaT30D
         R6wehHeuhCxP8c8G4io5lNTC5kr9cWhO1Awcgm8L39UIociPt75aKiiN6s2kw6+H5Ohq
         YKdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790587; x=1799395387;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ZLVyjXLwKNpyddeZTXry8hwHhaBPCmAalAfvJFFQyI=;
        b=24dALFxBoBzENnbsze1N67Yng/61CNLTknzLRMGtySKAm7wDzjiy6EV+QBXvYfho0x
         +QKKXa9P7w1pM4kuAoGaBTKOHWN3/ub7z57HBxxJh38H1ZpXWpMFwFQjhNdSR7967aJ/
         iKR10hj3bE2l8tU1HTazKuwVM8Ts5oCQ3MYFW3+oMQo3V3CTmXPaUHkXFG+F+MJpZHil
         heZz0FwxaHs3/StcjphliQavHzhp02Jsbu0zUGYQfjods67ERN0YIwVq1pCSjnTKujC6
         i8+AVoXosWBWFNX0V6H1mt04w+VydqvlwlpmF0UfxIBUIbJbRzEPlgE5GpFXC44NTinl
         ydLA==
X-Gm-Message-State: AB4q+uFfEoHaN9ZjPtbnlcbBm2dByqhdHa7jEHzVxqKlK7KIH4FyR+eo
	vEiyoEhvOZWrZBmsPK1Q7xO3yk5aDYpGVdDZ7tePCO/b4zb725la+Txz
X-Gm-Gg: AZFdTZeo8WEUdC8p/sLdw4wuq6fuoTALfn+1oX08QBoaq5ldpVFJxBfnlk/Ewt5Ediy
	2LSnjmL6u04mMsc1ALk6po2Q3GAebrPIyCCoXKtH92NQhD4ejh2GqkPJ/i44yi/XjGWv9b4TYlj
	iMB1KhbPH6N11Op43KtlDDsYxVHc0Ca+PBfKAU4jdhAKCDWkewIZob/QfDtY4iJPPeoI3q7cl9u
	EwK7irUQCBeyz/L0lVgT8I0iL2152NxdWfM0ghlxanhelZFtgfeMhTSu+I2YUaDwDqTLuLsZto+
	P/eW9ummtQgvmqMFTq0Zu/xaX4mKo/7yOSWJS7oDM97kp8kUsUOBDmVP+4nF9a6+ZWmQcxBu4rI
	BWNEDxPfmLgvpcS0G5JXUiWy/56d83Kvd7MZGhnM6KwCpU+0J9ECtRxc5UeFLmToERdtZzrxYWy
	GuAaAVdhCteQ+a1hzzC4EZVWffG8Xi91SDnP1w/lGxCE1ycsTcVrYaIueqIR9nQ7ydmUaRbw0VI
	HtXlV9NNmrxwdow4hWCcO4cRyxeRm+y+dogFfxNoBt4O7leHm5gUuoR9N0UFW9V93TYXZBvmRsu
	Mtj7Qvil0JQ3C9QqVmp818k+AnUDZOzM4sTkKYThcW2FPW2Z4bw=
X-Received: by 2002:a05:6512:3f0f:b0:5c7:48dd:81aa with SMTP id 2adb3069b0e04-5c748dd856fmr3288206e87.50.1798790587340;
        Fri, 01 Jan 2027 00:03:07 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:03:06 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	Jeremy.Jean@oss.cyber.gouv.fr,
	edumazet@kernel.org
Subject: [PATCH 6.12.y v2] inet: frags: prevent acceptance of partially authenticated reassembly
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.578-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>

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
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
[ jiawen: Adapt the inet fragment API and IPv6 statistics for 6.12. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
v2:
  Resend through git send-email after v1 arrived with wrapped
  patch lines. The diff and commit-message body are unchanged.
v1: https://lore.kernel.org/r/nh-3778980e-62d7-4314-a63d-0b428c3f234c@google.com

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
+	const struct sec_path *sp1 = skb_sec_path(skb1);
+	const struct sec_path *sp2 = skb_sec_path(skb2);
+	int i;
+
+	if (!sp1 || !sp2)
+		return sp1 == sp2;
+	if (sp1->len != sp2->len)
+		return false;
+	for (i = 0; i < sp1->len; i++)
+		if (sp1->xvec[i] != sp2->xvec[i])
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
 
@@ -443,6 +444,10 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 {
 	struct sk_buff *last = q->fragments_tail;
 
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
@@ -381,8 +381,9 @@ static int ip_frag_queue(struct ipq *qp, struct sk_buff *skb, int *refs)
 		err = -EINVAL;
 		goto err;
 	}
+	if (err == IPFRAG_OVERLAP)
+		__IP_INC_STATS(net, IPSTATS_MIB_REASM_OVERLAPS);
 	err = -EINVAL;
-	__IP_INC_STATS(net, IPSTATS_MIB_REASM_OVERLAPS);
 discard_qp:
 	inet_frag_kill(&qp->q, refs);
 	__IP_INC_STATS(net, IPSTATS_MIB_REASMFAILS);
diff --git a/net/ipv6/reassembly.c b/net/ipv6/reassembly.c
index 34031424c978..8206be907f17 100644
--- a/net/ipv6/reassembly.c
+++ b/net/ipv6/reassembly.c
@@ -236,9 +236,10 @@ static int ip6_frag_queue(struct net *net,
 		err = -EINVAL;
 		goto err;
 	}
+	if (err == IPFRAG_OVERLAP)
+		__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
+				IPSTATS_MIB_REASM_OVERLAPS);
 	err = -EINVAL;
-	__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
-			IPSTATS_MIB_REASM_OVERLAPS);
 discard_fq:
 	inet_frag_kill(&fq->q, refs);
 	__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),

