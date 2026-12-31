Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703260;
	b=o4LSl+QKCFyLlPX32CXaYp6Oa3RN9oA+V6X7IU7KEFBxAm35JOXqnXuBXj1kGMd6SuKp
	 M/bh+nI1o0MKGMLrIFY6BlGc12+ATJx9sku4x5V8vI9whBlJqDmteZixdWZi8YylgyXuy
	 AmtDj0Gs2aAv7eH2wScASaieIIarq5Li3E1DZI1iF5nX+Zjnq1OPf8D9cn38UOn/A1P+W
	 /v4rL/MGEfESdIzVkpzygXiWKNF7Xch/SnMBub2AyLFqqN9r7ky2NSwzDn/kd+xyJspu6
	 yim1zfNnisj4OnlH+O7mXdfJilD18trEVdY0CAGBtfcCNqjz1WhHzhHo+ZXqyJsOyTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RBsGQxX+7dqZqZlasYsXeBHRODX41y4zOq8Z4HZv5SU=;
	b=Eclr1AWn7WgNuIrep4nhdz113C+9/+0kE8ZK3z44RCJnhCwSGM6FTnIUKrif2Ov4y+9O
	 RUD2LFO/7i4OaPOqbAkfyYvkYC9FbZlmwO5ZavyFSgkPPOC4C7+GnrK2j0VHh9sc4LEja
	 hhpF2O7ThuJDzHom8n8olvXGIN7R43idck6TQDzqFfhANbfNPDca1pH9BEU4vcp0Jmed8
	 v3z/Z4lTiXr2HWKWPMHM8XgZRPf9EF+lkHnq1z6IG/2wms3b2m9Rx14rsyRR1pOTfLQDe
	 bFXSZioPZcqU2OSeHl2FnVo8x78Cmpm6YWSvMfKwApTQShFh8Mgmvwidcuah+8s7aaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTCe11Wx;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66AF606A68A
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66AF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTCe11Wx
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f59f770a06so44915345ad.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703259; x=1799308059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBsGQxX+7dqZqZlasYsXeBHRODX41y4zOq8Z4HZv5SU=;
        b=fTCe11WxCoE4HkMN7eIPRsaBiHsMVIiq1UAeOgNJlcPW6kk0jA8t/TfSj8a2j91Xtz
         CsXyXTLk6UFDKxrP4u2YMK8xIGuptQStyZC4t9z32RN/IId4PixVz2rwJEGNA7W54jV9
         3/gdc6hwsuDHnxhyJ17ruIpTaZ08+XtVsTqRF0Sy0L+0tCbZwuOYy10o9YenEHgj4YWd
         XL8+/oSBHweM+pyFmErOMl+GYC2pwkG8QxbQ+mlSMxkyXy9ffH4lhSThmIjJX2IvKANM
         jWEu5SGWZ57ktKnQtmiWMU6h4HUtNQ9+vc1XNex6CSps++N41p6gFMt7Ge+OSlnZI77d
         bMLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703259; x=1799308059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RBsGQxX+7dqZqZlasYsXeBHRODX41y4zOq8Z4HZv5SU=;
        b=Ani2VoRoL3LaXAPtyC/OiFzk4jc8oqc+JAih3prWWTffmGD5L4JLQQXw6d+PvnpIfK
         ics8QIgXIY/ollills55vUr5EN0uh0d7tJe6rvBG3/LXYOCNJuhL4ysH3Hnz4dX9f6xj
         0cJaKaKgxhKX4Zw9KEecUjsmoWO7oER7dIgnChr6Nm01CGEbawhzE5NDyY9KHGcam7jI
         WUr61gLQ0j+nc/4MfaK+6S7v7FyuCzOMnTKQcZBrnDShbuxwpk9BTtAAfTBAkNdPrDhW
         bBHSLAi3bePwEEn3UWBBDmpcCZWhPoLJ4rC3oJcPNxZSojoQbxFEHZe+pXtV8tCDw/Rk
         D4sw==
X-Forwarded-Encrypted: i=1; AL+hErGwtwIF/+e2iEJ1s8Yeak0aeFwmFd5qmb5U4wIuF+JsAPaCrFrVxtv58xXEhTMYk2vb6Wf5DJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz4YUAvXuCecUPoYZc8A0xfplnDo36PUEQdH0pAibuJC3iRrUm
	KwFVmJuC37U9Sm6iQMA32KLX0cL0HIZyPsXXZeA5MBCb+JqkqCCCfRJYZoMvaQ8=
X-Gm-Gg: AZFdTZcYrLqNkrNFEKMmGALFc4eSKgbu/PjKePd8dCjL/XN23fgvEQqV6t1YPpp7rH0
	s270DsgQkZXKA0zn1CjX4T6bsvlD/wU4QZ3hSUmLl16/xyFd44Co7UqAhDqb4ubA5RHeKq4k2Ws
	4eXvop8JJyIm9TAPHnqFQqxlc24ShtJQqiN7klNDRSlJ5nrcuwF5J6xwuT4eC6raVlykN5ys2an
	P8eymOb3jUWYjD1ruj3T5mKPONT/JwXvhk2HuYWPp8RvOVciPs/lg3zPlfJrqeoDwJ9jaOJ2Bze
	JHW4rpTJmT9rcpMgHJNtdpvCo5NA2dOxNKMxtt/74y3NIaG7Qyf/Ca+morcw4ZVoJuY5d3UDnUo
	+wrhRvUdpr0PxOB2Zag5WyY3iQMMInOu4GTX8InIFC8pEGIpRrWYsP33bdLPU/zWUN44iaPRozU
	a+S7XXw2fYo5D6hKO+33zo3XC1W69slGbDpm9FBcWAnjwtRe5HCqhJAHdYI/F0335pprkatmwcK
	+Dj/sndfqdVzGVbjJZ/4Zh2YRChUOXCepc66bXFtGs1dOKTC1YT1djkI6uSEjR6TPe4nNrUGe4I
	zfVgIfJW0rwhtjkQL++tv5fi/TLEPAu8zSgT80CByL8StPVJgnUn4/rqmq/+DU6IXfULnavTDmA
	zEi3TnX42a8vi
X-Received: by 2002:a17:90b:4407:b0:3b9:b778:1907 with SMTP id 98e67ed59e1d1-3bbbb8df95fmr19642814a91.51.1798703259035;
        Wed, 30 Dec 2026 23:47:39 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm21253389a91.2.2026.12.30.23.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:47:38 -0800 (PST)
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
Subject: [PATCH ipsec v2 2/2] xfrm: check the length before the pull in BEET mode GSO
Date: Thu, 31 Dec 2026 16:47:26 +0900
Message-ID: <20261231074726.2740709-2-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231074726.2740709-1-malhyuk97@gmail.com>
References: <20261231074726.2740709-1-malhyuk97@gmail.com>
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

For a selector with IPv6 addresses the BEET mode GSO handlers find the
transport header with ipv6_skip_exthdr(). It adds the length field of the
last extension header without comparing the result to the packet, and
returns -1 on errors. The handlers pass the offset to __skb_pull(), so a
destination options header with a large length field crashes the kernel:

  kernel BUG at include/linux/skbuff.h:2849!
  RIP: 0010:esp4_gso_segment+0x79c/0x7c0
  Kernel panic - not syncing: Fatal exception in interrupt

No nested ESP header is needed. An unprivileged user can trigger it from a
new user and network namespace, in the same way as in the previous patch.

Use pskb_may_pull() and reject a negative offset.

Pointed out by the Sashiko review of v1. I reproduced it on the IPv4 side.

Fixes: 6f297068a069 ("esp4: support ipv6 nexthdrs process for beet gso segment")
Fixes: 25a44ae93d1a ("esp6: support ipv6 nexthdrs process for beet gso segment")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
v2: new patch

--- a/net/ipv4/esp4_offload.c
+++ b/net/ipv4/esp4_offload.c
@@ -155,6 +155,7 @@ static struct sk_buff *xfrm4_beet_gso_se
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
 	const struct net_offload *ops;
 	u8 proto = xo->proto;
+	int off;
 
 	skb->transport_header += x->props.header_len;
 
@@ -180,7 +181,12 @@ static struct sk_buff *xfrm4_beet_gso_se
 	if (proto == IPPROTO_IPV6)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_IPXIP4;
 
-	__skb_pull(skb, skb_transport_offset(skb));
+	/* ipv6_skip_exthdr() does not check the length of the last header */
+	off = skb_transport_offset(skb);
+	if (off < 0 || !pskb_may_pull(skb, off))
+		return ERR_PTR(-EINVAL);
+
+	__skb_pull(skb, off);
 	ops = rcu_dereference(inet_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment))
 		segs = ops->callbacks.gso_segment(skb, features);
--- a/net/ipv6/esp6_offload.c
+++ b/net/ipv6/esp6_offload.c
@@ -191,6 +191,7 @@ static struct sk_buff *xfrm6_beet_gso_se
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
 	const struct net_offload *ops;
 	u8 proto = xo->proto;
+	int off;
 
 	skb->transport_header += x->props.header_len;
 
@@ -220,7 +221,12 @@ static struct sk_buff *xfrm6_beet_gso_se
 	if (proto == IPPROTO_IPIP)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_IPXIP6;
 
-	__skb_pull(skb, skb_transport_offset(skb));
+	/* ipv6_skip_exthdr() does not check the length of the last header */
+	off = skb_transport_offset(skb);
+	if (off < 0 || !pskb_may_pull(skb, off))
+		return ERR_PTR(-EINVAL);
+
+	__skb_pull(skb, off);
 	ops = rcu_dereference(inet6_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment))
 		segs = ops->callbacks.gso_segment(skb, features);
