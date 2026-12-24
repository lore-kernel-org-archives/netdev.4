Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117378;
	b=JuGNNvu7kNkpKxGGwMyTAue3C5PrEjBRqcdK41GO3gEvulzp7AFGRVBdwfNCgdiICUxj
	 QduOFG80NEqLWp6KkPR/WzpObwRVrW51azFgq11B2ltRQHYkevEMCt5U9u6geVAK6C5Lk
	 9caWNJUnUOSH273Qf0W92oZkEl21X56CO1Vz56m/1NPx0PTsiT7BE/n2khb7q6eBprwYP
	 MmIk5FggzgAkPE9D/5GICJ//PSJ//jrZFdE6k8f7EuJgzKJlwuZshJD6N3g7TnnzG7SwV
	 hfE/ODaK8hNP/GdCXWfF5gYgzE9CWRufuKCI4VEWVgSjDQriCwcSsB9jwjRq1xwAjKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IhTfzv9tyWLFuRUZkbO8nZ5UxRgU/MTrMQ+YeiF5kr0=;
	b=d1cry1BHPqjZSSkwLCQvaDUYKn5KpD+gQesyoeJcXUHHqBS3IOMiOm2YZPIiiqqwOFwC
	 s1AVSGpOkeizneFo6NyY5zzoCJVYU1BsDUF7gvfi5Hhl4N5kOk7a8thiXrmbDEx71671w
	 YmXBhgtSKIjrqjQbZqwjigA3OzNY/PDdKqeMEnQd4/+E6SgTCVzX/k4alcFpKNi1+fYXm
	 cxxM0PvwiWUXKV/rlF9xRrUct0AJbb5lv5J/caNxqF+HNq0ZQlj7xxIygZEiVmEpayPk2
	 kybJuOWJ30x0INVrQH4rbsNqRz/9Bz78rI2TBl4vxaDLaLWYkeuaAyAv5Ts8dl8yyDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2l8xJIR;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3E4606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B3E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2l8xJIR
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d03109f4cso649051eec.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 05:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798117377; x=1798722177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IhTfzv9tyWLFuRUZkbO8nZ5UxRgU/MTrMQ+YeiF5kr0=;
        b=c2l8xJIRwqKugTJxhgtf/fbAkvnb3aLNl2ul8k7Gur3T5DIw7MeGjPP+gff9KU0R9u
         7cchmK3lmup+JWEnXNppe9+DB7eqflXpINCoMITx/1FdwY1bVhJNm8XTrpNVtKSaAuK+
         +HdwEPAjkivXBzunWoDTSwO3gp9ErMtGy7rdm43FX5OPs7ZKhvLnH73Bzyyi0Ee8Ro1u
         jZ28PZUhAsgWnmTCo7D4dS8r1xe+zCj/XqRZfSr/uYwNTFHfjvH07HT9mAb0EouheV+Z
         q4wPDtHGVBnlSFwrlrhPxZkQfJoTsw0EpZ/Uo5YKnBKoiYAm2u98kDqFnbtARD0YGm78
         CsIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117377; x=1798722177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IhTfzv9tyWLFuRUZkbO8nZ5UxRgU/MTrMQ+YeiF5kr0=;
        b=KAgotUCl3cEgpZpeRKu6WBFBXcZeYWkWbGQ11GOWlGSVwLI3ntbPkKTsAl5rrd0bMS
         CgJvqWJ3jo5/JHydd2VerxNSn1kNdgot09Z1GvuORSO1nBe1kSFg2NjoNClugoTJvIrG
         x/PnC6zGBr5tP/h8ATIelHxmPEymz6w4wbpAkCTCNXLsKefeC7OzmygQdDfOTQEHr2RP
         OKCVxhwDkzCOufou+6qtOFM/c0JvkDwjhZ8kAf6Ig8q3jyam0HnXlHPnLAEPosMxyB6X
         JHhHrAOoD6PgAhcSqlsuBdEIgAblfBN7D7sm5zIXd8nIdTvyiQhb75WVSOiz3ZhIDkau
         agQA==
X-Gm-Message-State: AB4q+uGrSp5Rm5XDgUr7upjBeHKw9IgyMJfvZLknrlL6rO9G2c7cFR4K
	EldOCu7NFBYaY4Y3HK8r84YEfvfAsuhP6tn7tNZe0GB6N8SxuL1BeZEH
X-Gm-Gg: AZFdTZdda0Am9Xbv9UOvQHsJgpnLGsZ4nvhA2Frlyz0jfh03wcR0rf745wck675iWRD
	ao4b/Yg/gw/gd1kybW0ZkVgwr/czmO5iA29EP75dx49o5Hclw2GJyYkuccVmvB39NX3SCpsDJwd
	9vz857r0JYPCaI4JMsD+QJboliWj8mTMsspGkRiG50GKZfsjEQNAD6eCyt31bU339jmzvhY6sc5
	+/sH7uKhR2EI2e41x3GBqnbpWCEX7pa28s7PQQ9WzIPHrReo/1ZiG/JtWmRpyhynnl+SgWeZTok
	8/nntc5zy5q312Mdbql8uP+iznBMvTqdhO8mYAvjh/P6fxdOYA/ZOOjA1akNDqPJnSLwLsJ3E9G
	+jg4MOsbkOftp++UghqAORdF2dXjbUsm7ESl3i6evuNUo7zzQ5URnP4Q4omUQWRinzUFgOTMtjh
	C1+UJc5a+tmVv0rDXe4T/IiFHjaKGRqX1gqnTyelsk8MezWNsXcvgGo5drfzfCaXEv5Gh3XbuTR
	EwzYVh9s2qHHsOyUhxDScrUfcq3yz2OnG/ivIBz/hwYqQV8JoVcadNiEsnCPInU2Go8wnAIzhj+
	8i+wo9Vj+oR/LuwCmJry5FYkNFVh6bw86gHEXe5By6jMdf2hARna7jkfmMD9YU2xzRLnsrhzfEe
	T6vO5q57SZoX6hsh0Nmm3XZg=
X-Received: by 2002:a05:7300:72c8:b0:386:688:7f25 with SMTP id 5a478bee46e88-38b182df476mr11959363eec.18.1798117376525;
        Thu, 24 Dec 2026 05:02:56 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm7110923eec.12.2026.12.24.05.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:02:56 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] udp: derive tunnel GSO outer header length from entry mac_header
Date: Thu, 24 Dec 2026 05:02:29 -0800
Message-ID: <20261224130228.2545831-2-bestswngs@gmail.com>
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
Content-Transfer-Encoding: 8bit

__skb_udp_tunnel_segment() calculates the outer header length to push back
onto each segment after inner segmentation returns, measuring from the
outermost frame start to the parent skb's current MAC header.

When a UDP tunnel (e.g. VXLAN-GPE or Geneve) is stacked with NSH in either
order, that span includes the NSH header too, even though NSH GSO already
restores its own header on each segment. Pushing the NSH length a second
time can underflow skb->head and wrap the 16-bit MAC header offset, causing
out-of-bounds header writes.

Calculate this tunnel's outer header length from its entry MAC offset
before running inner segmentation.

Discovered by Sashiko while reviewing the matching GRE GSO fix [1], and
compile-tested only.

Fixes: c411ed854584 ("nsh: add GSO support")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/netdev/179809259157.179043.1785032580392231265@kernel.org/ # [1]
Signed-off-by: Weiming Shi <bestswngs@gmail.com> 
---
 net/ipv4/udp_offload.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95fb1..f6d29e82370d 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -241,6 +241,9 @@ static struct sk_buff *__skb_udp_tunnel_segment(struct sk_buff *skb,
 			features |= NETIF_F_HW_CSUM;
 	}
 
+	outer_hlen = skb->mac_header - mac_offset;
+	udp_offset = outer_hlen - tnl_hlen;
+
 	/* segment inner packet. */
 	segs = gso_inner_segment(skb, features);
 	if (IS_ERR_OR_NULL(segs)) {
@@ -251,8 +254,6 @@ static struct sk_buff *__skb_udp_tunnel_segment(struct sk_buff *skb,
 
 	gso_partial = !!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL);
 
-	outer_hlen = skb_tnl_header_len(skb);
-	udp_offset = outer_hlen - tnl_hlen;
 	skb = segs;
 	do {
 		unsigned int len;

base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
-- 
2.56.1

