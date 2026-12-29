Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533975;
	b=h0mLNX+iBnUZWnUGA5DCXnI8auw9IHEi5irEtu3zPY/OuSfN99XqILb+us4nCgZAA1KX
	 tkXii2avb0Q6+VVgryhKWgE0NGpd+uNjruO4rozaww8Vgo7UXmM5r0iE4rMqLTByk7aQv
	 boQyALWMFLs4jjQRFng/T2JipD+jKeB5vg6b30dDhxaNx2KA3jljo9CYI78DtKU5eAVul
	 6MuXWuBQgIXWyAljs+nkaWumMtOopPgRkat37+5qRVYVRTXcb1txSm5d9TsZiC8Mt3FpJ
	 14YysauRMNipM37ow97Acd0gUV4yGhVnm2Pp7k909YNb5DKnKquRisnd+HITdyM6jlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MDEgoPepVd9ih3nUNExmKfHnJwrNRTiwVopGVjGuam4=;
	b=EhN6HA17f3d5cV+Mm31j7HI/4Sgk94O9A8AuFsRXBBV3TQsSZIwah2kRz9BDDG6wVUUb
	 yOPypZmopD/oBI80Rfl/QRXsXDIi9fKQ7wZGJo2XOa1Pa2qRGA/iXz5lqA4CpVwcnaUDv
	 /wn2cVQo4eeqPmAAqYCi3sqwGCHMWVkW90k8x2O//dr3LIw0IGug7jpN1f+XUZL/q96td
	 Vu01XCc9ictl6GX4gt2ni+rM9HGJMqpcDhfMd3pG0YQOn936QSvhHOG/CZ8P1xrXpiALN
	 pvG8xkDLltZImbCvv6AAsWBFD0ahS9LcONTos+uMFfWQ0PDNTN+SyNmaOK1DkjDrZ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adKYqUTn;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E99B606A330
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E99B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adKYqUTn
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso11416354eec.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 00:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533974; x=1799138774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDEgoPepVd9ih3nUNExmKfHnJwrNRTiwVopGVjGuam4=;
        b=adKYqUTnvYoFx4AOGgHY3QOEwhuOpmUl/cUy0xV9Hs1QV/feAlaLJylttSQ/jZ8d8r
         JPQdPk3UebWL6IjQQkjAhKMcMIumkI6P47FnkW5dcY+d45WQqa4+fNfENchfIzihxOKg
         gXgXVwczDYLa6J0FRK3LOlzJckc9tDfcdG3vegigoJ6VakEvP5+IcctTNtGqok3Yt0/o
         JGuj3efVm5LjT4GLD3rbQW/LFYeNt8lmn9QU9Efk30tYK3C0iWTu+5rUCOAEQBtQpgqj
         c6Gn6kSORjkABPeu6doDKObXb2zwu3DS3QwtVdMjj8Cucjbx5gdcapDloun10X88Gbmt
         fJYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533974; x=1799138774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDEgoPepVd9ih3nUNExmKfHnJwrNRTiwVopGVjGuam4=;
        b=Lfrgu5C3viO2+Gh3eSEY22w21bLss1TYu96wN1SmLtwWHrgn8G2xvn6r5Fxj7mdf3m
         /msaX2eeYINECvjRCcF+O8J8XWjg4ezKKpw+Geasbb7+yQ2KUKRUoKVb/I4EBXYx/3am
         TR0JycGcjmehQI0/PuLspQZ/ImQDNYrfo+1SHnN14kmEccEhC24csiG6gipIAXFMVhYR
         ar6hZ0NECx75+1Y+nFsc3zxd70fHE1K1s1JburBFa33JMAtmkHVko9ndqqPb0Dfi8PFg
         PBCt/1BZkdJIjEsGu78pf+rZACsYGwwBCIjnTnQ7jLDhPnsvYbZQp8bLVO0Mcw66QsWg
         JYTg==
X-Forwarded-Encrypted: i=1; AL+hErHfvUHHiPr9DVgkARma1lPOMLXxvT9awYZkRhQvs52BEof/f0lxJKA2iOCT5BfzeWB7pO1RNPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmpL7HQY5zBz5gJCGyDTfLtFEnzbiuvrP7i00cDz4cuBtVQpfq
	rVcUxYc3vSMvnj3QU8fJB4GTTUB9sJVMvU3SxQ3Nxnke2JYJYT5nckNn
X-Gm-Gg: AZFdTZe6M2rpYH2fZ5AFqLQoFjRTkAhR//17SZZ8ZH343r3j+ix9wI7k1dRU9TbbYLu
	vqXRoxzxqNLmYLkrUI9ecESDQf6KpHaF3yeLUZ0EMogw2Mq3rYK/ezZq8r4jpLv/n9N+zxrOpzu
	HLXgF0ZSmCdL9xS4Ia6yL2qTDW8c7U9uwxIPE1P/fT6efmYJgj273dUwUBiNsE3AUWxiE407y1B
	qBQecVvB5CDF00dLnt4nVeWTlq0xhq4AGn8KhN/+rL2SpmbGuuMge8fbHiUKNXsrFn2BEIa00/y
	7VNQGU0LqAGg0whVNDfO5ZMf3FB12XLFPTPbkQQs+ZABvspqkB/pnacBMwCwr/KKqzIvVQtIITJ
	U3HrpPTb32mMYGjC1Vef9FO2fRUTb+caymykd18PQYOxMIjr74lv8ponuNfHzObt16Fu8V8FdU7
	9z0XR4H5yvTgUwuBxPy1x86/dGhttGBDVr+JEmYdNUHATMiEYGqFR2HmzLgNv4hSASUktBTbL+t
	kFtQUB5R1LaA4cexRCn5OBSb7MaTwaS4cDZSY2ZTtP52Wk6/eddZrQeW3KXwX4SrvrWfX+sLqMS
	d/a7tz8FwWctZYixNz7mFQC+ocp0xidN+1y02rHKzCVxW9a0cebNFa0=
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-38b27880f0dmr31991455eec.31.1798533974064;
        Tue, 29 Dec 2026 00:46:14 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm73427816eec.3.2026.12.29.00.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:46:13 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH nf] netfilter: flowtable: trim packets to declared IP length
Date: Tue, 29 Dec 2026 00:46:07 -0800
Message-ID: <20261229084607.887461-1-yyh94306@gmail.com>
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

The ordinary IPv4 and IPv6 receive paths (ip_rcv_core() and
ip6_rcv_core()) validate the declared IP length against skb->len and
strip trailing link-layer padding via pskb_trim_rcsum(). The software
flowtable ingress hooks nf_flow_offload_ip_hook() and
nf_flow_offload_ipv6_hook() bypass those receive paths and forward skbs
without trimming.

This was discovered at runtime when forwarding wired LAN traffic through
an nftables flowtable to an ARPHRD_NONE TUN device used by EasyTier
v2.7.2 on Linux 6.18.68. With the 14-byte Ethernet header removed from
60-byte minimum Ethernet frames (excluding FCS), 40-byte IPv4 TCP ACKs
without TCP options arrived with skb->len == 46 (an IPv4 total length of
40 bytes plus 6 trailing zero bytes) and were delivered untrimmed to the
TUN device once offloaded. Because EasyTier v2.7.2 rejects packets whose
buffer length differs from the IPv4 total length, it dropped the padded
ACKs in the affected transfers and stalled TCP downloads after ~50-110 KB.
By code inspection, the same omission can also affect 44-byte IPv6/GRE
packets over Ethernet when CONFIG_NF_CT_PROTO_GRE is enabled, and
untrimmed trailing bytes can also be included in outer header lengths
written by nf_flow_pppoe_push(), nf_flow_tunnel_ip_push(), and
nf_flow_tunnel_ip6_push().

Validate the IPv4 total length or IPv6 payload length of the IP header
selected for forwarding (accounting for encapsulation headers in
ctx->offset) before pulling transport headers in nf_flow_tuple_ip() and
nf_flow_tuple_ipv6(). Keep the full skb when the length field is zero on
a TCP GSO skb, and fall back to the slow path for invalid lengths or
other GSO length mismatches. Trim the skb with pskb_trim_rcsum() after
the forwarding eligibility checks and before skb_ensure_writable() and
flow_offload_refresh().

Runtime-tested on hardware running Linux 6.18.68 with the equivalent fix
and software/hardware flowtable offload enabled: packet captures on tun0
showed 40-byte IPv4 TCP ACKs instead of 46-byte padded packets, and
previously stalled EasyTier v2.7.2 TCP transfers completed cleanly.

Fixes: 97add9f0d66d ("netfilter: flow table support for IPv4")
Fixes: 0995210753a2 ("netfilter: flow table support for IPv6")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
Notes:
- Rebased onto netfilter/nf main (commit 4fce10a18a46, where
  net/netfilter/nf_flow_table_ip.c also matches netdev/net main
  commit 38541e187605).
- This rebased nf patch was compile-tested with W=1 KCFLAGS="-Werror"
  under both CONFIG_IPV6=y/CONFIG_NF_CT_PROTO_GRE=y and
  CONFIG_IPV6=n/CONFIG_NF_CT_PROTO_GRE=n; runtime hardware testing was
  performed with the equivalent fix on Linux 6.18.68 (not directly on
  an nf.git kernel).

 net/netfilter/nf_flow_table_ip.c | 34 ++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index f120de02e..8ff2e8364 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -150,6 +150,7 @@ struct nf_flowtable_ctx {
 	__be16			ether_type;
 	u32			offset;
 	u32			hdrsize;
+	u32			pkt_len;
 	struct {
 		/* Tunnel IP header size */
 		u32 hdr_size;
@@ -213,6 +214,27 @@ static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 	}
 }
 
+static bool nf_flow_may_pull_l4(struct nf_flowtable_ctx *ctx,
+				struct sk_buff *skb, unsigned int base,
+				__be16 len, unsigned int needed)
+{
+	unsigned int end = base + ntohs(len);
+
+	if (unlikely(end != skb->len)) {
+		if (skb_is_gso(skb)) {
+			/* BIG TCP may leave the IP length field zero. */
+			if (len || !skb_is_gso_tcp(skb))
+				return false;
+			end = skb->len;
+		} else if (end < needed || end > skb->len) {
+			return false;
+		}
+	}
+
+	ctx->pkt_len = end;
+	return pskb_may_pull(skb, needed);
+}
+
 static int nf_flow_tuple_ip(struct nf_flowtable_ctx *ctx, struct sk_buff *skb,
 			    struct flow_offload_tuple *tuple)
 {
@@ -253,7 +275,8 @@ static int nf_flow_tuple_ip(struct nf_flowtable_ctx *ctx, struct sk_buff *skb,
 	if (iph->ttl <= 1)
 		return -1;
 
-	if (!pskb_may_pull(skb, thoff + ctx->hdrsize))
+	if (!nf_flow_may_pull_l4(ctx, skb, ctx->offset, iph->tot_len,
+				 thoff + ctx->hdrsize))
 		return -1;
 
 	switch (ipproto) {
@@ -502,6 +525,9 @@ static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 		return 0;
 	}
 
+	if (pskb_trim_rcsum(skb, ctx->pkt_len))
+		return -1;
+
 	if (skb_ensure_writable(skb, thoff + ctx->hdrsize))
 		return -1;
 
@@ -1065,7 +1091,8 @@ static int nf_flow_tuple_ipv6(struct nf_flowtable_ctx *ctx, struct sk_buff *skb,
 	if (ip6h->hop_limit <= 1)
 		return -1;
 
-	if (!pskb_may_pull(skb, thoff + ctx->hdrsize))
+	if (!nf_flow_may_pull_l4(ctx, skb, thoff, ip6h->payload_len,
+				 thoff + ctx->hdrsize))
 		return -1;
 
 	switch (nexthdr) {
@@ -1127,6 +1154,9 @@ static int nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
 		return 0;
 	}
 
+	if (pskb_trim_rcsum(skb, ctx->pkt_len))
+		return -1;
+
 	if (skb_ensure_writable(skb, thoff + ctx->hdrsize))
 		return -1;
 
-- 
2.43.0

