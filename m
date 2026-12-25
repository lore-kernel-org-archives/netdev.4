Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185866;
	b=KgL5xhrFRqIui8Ls+vOszdty/Kzpocl2x63Gnsql4vG1V0NxNok6iDDtGIDFwr0cCUXg
	 tq3U0sE8QiRu2koq1HMUYE0eWhSH/182vr0Ns8V+9fZbe8FDmsXzr7VR3y8uEUFcWOWOg
	 jiFbeoj1rNv6uzrxYAQwQuEWjYgDbhy1ofgx/B64UUqxVfCPOPRWvXT+r8x+VkPqstSFx
	 EgME5ujS7VsjvCgbg+4b3gTCqdPL3oRs+n59aUmqysG3XZi6oDchYD8HvvLOwpcuZQggA
	 Lc6C3ZKXaBA1Hcdzdoth7MSLU0bR320ztE7lwwkQSrvVXgaVQLr53Mz0yUzNJBKdwEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mxh6NgBpzb99ogLpouhnJjOf3tjroOqN7nhezjci7gA=;
	b=NUU8u0vBZC+83Tc2L2PFTRLdxlswrrVRcig23qUb4q0zAPKmO8F8gONDjggxfLWHJTOh
	 f8OTkV5w70CIU7A+N3k7wk6kuOsCxL0Uj8404Ds0DO7O//n53LQXOzaXW9CI/XAbr6HFF
	 x8u/wfu1yMgLLoM8Bpsq9lJ3Hj+Jw3/1sgJM1a7tk0CK62RpciT3fQW3q5m4//DPDPKtF
	 lVcG5WA0lW705frR6nX9uP4ThnsAcpsADexeVCoqLk3cy26uwOW4Do0MS2t3RxtJoxCDo
	 tTE7UktgJnLFx8hEjiJn3Rn7lpUIPPq2pDo8mDR/EpZ6fmHb+qMze7NgsJ9BU4qtpZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUHNZBH0;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA44606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 08:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUHNZBH0
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so1255812a91.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 00:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798185866; x=1798790666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mxh6NgBpzb99ogLpouhnJjOf3tjroOqN7nhezjci7gA=;
        b=zUHNZBH03OPDCFYpsAzj94QKFBCW7aXcWtlNge3lrnA47I9joS3HAqHPABuH8ZzIsU
         jeInf3bcyjf/4kYcv1cPmAtWYtbrGx4+eJuBnLR7XJn4IzMvNW+biyTTeL90xI2lXaqL
         QawNI7s81Jd3n6C7YlZYdhIctzRCvF2luLQ4fmzZ1PHbkAx8xA28QmFPU2jILmYNq8xI
         vC1GvnCyI4crRW+QhfnOWL5wlVs6c7TlNg0RbwBqPfeR3P0vrftRSTrcTg8ZpjXohSb3
         SK2y+02HO9vq8XGfYHUlYDk0SuHibPPLKiRD6V3WJtZnb35jKdBaw+mtgCeHoGCzSUhV
         IlpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185866; x=1798790666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mxh6NgBpzb99ogLpouhnJjOf3tjroOqN7nhezjci7gA=;
        b=KhorbkdY6RlOAkGYjYNrfYc2ZV8eYNBOg0p8aPFZrHGTFvs2xtgnOE6HGFw9Ui5STa
         7ZZQNHrtIqezuvxk3uRL9RV134hr/WuEKXRur8zcf9SFkYuWjs2SuutMF2F7BMXJ680a
         ttB029vMWDg2qNi1jq71+LaZiJBM0chXrl8dgt8fKGzfJbeMxUCw+2WdPXiSdo/awxzc
         mTb/mQzeroB1xzU9bh54cyWCGLE6BPe3A1s34Lk2SavG9ag8rL6JmGOLCPYbLvRI+l9z
         w7p02RhOD4shwB9dmceKZbiHSKHdp9GxL9dqrviVU7jD5O/glvIIZcywd0xewUQ0YEBg
         ox0g==
X-Forwarded-Encrypted: i=1; AL+hErFml7dJHU0WK2Kw/+ijebMGGs2YMV+pjpf+ypEGMfkuFqQL0qVlD0AcVxKwO/ko38pFLuha7lg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXsv8FHvL+YFI9TQou2kMtn3+so66n5l6g75N3Cr2IWzQJlzfM
	BZKb/Bkup3v25e/vVNn6Ue/9zvTjv1hlz7DlOR7kZ1K+aRaQ72H0sbE=
X-Gm-Gg: AZFdTZePPnzpGGGlAZ2xsKGPYUjKQJp5YfkdHJ0F1tEswHROSE3mhgPZuK3bdXpvXjn
	7tuhkiyQGuXoecKSy6tTXMz9ArRElvYaCdfxibO0maIRfJeGCgY3yry1m+lMwfrYRGJ6AUUMqRq
	9Nn9rOvlRWf3ddSTVcyYJe/KcobBS+jzhfcRhiszpfPs0ZSQnEFThJC4hatBm4FSDTEKcLRGrcA
	byskjSVZS9/X+hcL7GuGLD3HkeyXDTn13BUH/mHEOSYwIUPmykD9VQrRfukHu457WYpIXIvd8L7
	ZIYBtfWz1H5zn0b0d8cSnpK+C13mduPf/O2jvEp4GbMpHx8YZPWZbejW2tSOytoNQioE9pHEVZf
	HnVp+m8LkM5VUIvTnTB9wUCowAUG1yFVhgXYaAJKDM0IwgFMB8HMZP4RFSmDq5gk5+FMpnk4gNo
	23j962S4Gp1X7JxPJLHURaVL0ZbcLZEMxMZWTlqrvvcEbF2kaFIxHC7hbqeBqLYOEcP+PU20V+C
	BSCrf4jxHqiO0Ba4JDZyKKs0D9gUXdXx8D4/K1Jz/hGR4UBvmKZd5ISSnSMNGhb9DPiEt40BzZd
	aQB+HOt84MoT/YJFHFH8qZoi4GNv4Vrb9CKK8/5pevjPpgZcOG+Q7XYDWR+c5f4FjSKB4ItXyO+
	J/YNQJM+MMjQZ
X-Received: by 2002:a17:90a:281:b0:3bb:f0e9:7b70 with SMTP id 98e67ed59e1d1-3bbf0e97f6amr3879416a91.25.1798185865544;
        Fri, 25 Dec 2026 00:04:25 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm31338064a91.16.2026.12.25.00.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:04:24 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: limit recursion in esp4_gso_segment() and esp6_gso_segment()
Date: Fri, 25 Dec 2026 17:04:19 +0900
Message-ID: <20261225080419.201388-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The transport and BEET mode handlers pass the packet to the GSO handler of
the inner protocol. If that protocol is ESP again, esp4_gso_segment() calls
itself. A GSO packet whose payload is a row of 8-byte ESP headers with the
right SPI recurses once per header, and nothing limits the depth:

  BUG: IRQ stack guard page was hit at ffffb019400f4ff8 (stack is ffffb019400f5000..ffffb019400f9000)
  CPU: 1 UID: 1000 PID: 63 Comm: exploit Not tainted 7.4.0 #1 PREEMPT(lazy)
  RIP: 0010:esp4_gso_segment+0xa/0x550
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can trigger this from a new user and network namespace
by sending such a packet with a packet socket (PACKET_VNET_HDR) towards a
BEET mode SA. My reproducer also routes it through an SRv6 encap and decap
first, because otherwise qdisc_pkt_len_segs_init() drops it.

IP-in-IP and NSH had the same problem. Use the limit that commit
006c8b834aed ("net: gso: limit recursive IP-in-IP segmentation") added for
them.

On commit 19ccdec18fd3 my reproducer panics the kernel in 2 of 2 runs. With
this patch the packets are dropped and packets without nested ESP headers
are still segmented. I only tested the IPv4 side, esp6 has the same code.

Found with an LLM-assisted code audit.

Fixes: 7862b4058b9f ("esp: Add gso handlers for esp4 and esp6")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
v2 and v3 of the IP-in-IP series also covered ESP. That part was dropped
when the series was reduced to the two IP handlers:
https://lore.kernel.org/all/43510074c063f57e5738ecc55057e7fbbcdb1fbc.1789802623.git.zihanx@nebusec.ai/

The reproducer is available privately.

 net/ipv4/esp4_offload.c | 5 +++++
 net/ipv6/esp6_offload.c | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/net/ipv4/esp4_offload.c b/net/ipv4/esp4_offload.c
index 2309468..261c599 100644
--- a/net/ipv4/esp4_offload.c
+++ b/net/ipv4/esp4_offload.c
@@ -19,6 +19,7 @@
 #include <net/gro.h>
 #include <net/gso.h>
 #include <net/ip.h>
+#include <net/ip_tunnels.h>
 #include <net/xfrm.h>
 #include <net/esp.h>
 #include <linux/scatterlist.h>
@@ -220,6 +221,10 @@ static struct sk_buff *esp4_gso_segment(struct sk_buff *skb,
 	if (!(skb_shinfo(skb)->gso_type & SKB_GSO_ESP))
 		return ERR_PTR(-EINVAL);
 
+	/* The inner protocol can be ESP again. */
+	if (unlikely(gso_recursion_inc_test(skb, IP_TUNNEL_RECURSION_LIMIT)))
+		return ERR_PTR(-EINVAL);
+
 	sp = skb_sec_path(skb);
 	x = sp->xvec[sp->len - 1];
 	aead = x->data;
diff --git a/net/ipv6/esp6_offload.c b/net/ipv6/esp6_offload.c
index ca947cb..b37d0e6 100644
--- a/net/ipv6/esp6_offload.c
+++ b/net/ipv6/esp6_offload.c
@@ -19,6 +19,7 @@
 #include <net/gro.h>
 #include <net/gso.h>
 #include <net/ip.h>
+#include <net/ip_tunnels.h>
 #include <net/xfrm.h>
 #include <net/esp.h>
 #include <linux/scatterlist.h>
@@ -260,6 +261,10 @@ static struct sk_buff *esp6_gso_segment(struct sk_buff *skb,
 	if (!(skb_shinfo(skb)->gso_type & SKB_GSO_ESP))
 		return ERR_PTR(-EINVAL);
 
+	/* The inner protocol can be ESP again. */
+	if (unlikely(gso_recursion_inc_test(skb, IP_TUNNEL_RECURSION_LIMIT)))
+		return ERR_PTR(-EINVAL);
+
 	sp = skb_sec_path(skb);
 	x = sp->xvec[sp->len - 1];
 	aead = x->data;
-- 
2.43.0

