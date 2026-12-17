Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531443;
	b=5m42hcUiYTndR1KpqUa7bTrhtWoMti0id39PeQfdmwvSWC8iY0rQSDbV5j7apa3sjOGy
	 QJokDKLp0CJqSsbRQZcBU+G4V4gSujyMbwBPCRm1CRCnyNL5J7Zry696/yoR7nb6VP7wK
	 aosns9017UNye2EZZDH0a0uXIaPB3KJwYBUCHOJhRTIkkxFU8U+/LfrM4AvyrPabte6Rr
	 vHBSUHiTkRRx4+JekX+HgvRopMkD3ZhR/gUa6JcboRfOlUqDA1ujZSLDXS/HRJTd0tSnP
	 K+oRlWpUYfuYl28s+8HLESrIIjIdw1YiYD+pbSTIlxZBaEbC9PCqgLg97gfdUW17NKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GtqdiWuPPmGIc/c63OH1ZHeuIloWJnZKRweTrR9ZK/s=;
	b=MaNIAEfgfgI9GexOPo5ph+9K1R0LFy8KddeZuG4CVqQGW5RlVlIoRDptfqh4v6AaPVzf
	 tbCf3ZMVN2t2jRDNJC890Bif+koaYQxaRwxtd6ocINxx4l3fukDMFY1nAzvoM7YyDMuMh
	 P7Kha/TIQneup2GBnDFr7xrNSAaQfuycwujbINZTIiuxhVjewuVny416kOQyMW9P8ixeU
	 +I950ZwtlCRK0NPXdpY5g9cdkiGmoJQ37WQc3iFl5FesXYXRVmrd88qDni9LoiEy2LYe8
	 rb1Hkry81wfT/mlpzg3jyC8lEg8uuKbJ9P0RY+M9rWc0ntcf6w859aLBQSfEuQLrHtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=edvC8wij;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E76C606A32E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E76C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=edvC8wij
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso486835a91.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797531442; x=1798136242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtqdiWuPPmGIc/c63OH1ZHeuIloWJnZKRweTrR9ZK/s=;
        b=edvC8wij1iUaL90DItu8XdsJOwM/mC8KvJFmqOZblsrHfs5Avj4Wa/ZpBwbtn8f4RZ
         FK8NYlTIfnkJ7Vldu/hf2MnlY2DI/EqqtstllwkBk/ngwZldR85MFDCaqxTDf4cDVLFs
         p9mMbMbhsGZxMJf321s+TKbeia9PD2i7Rhuuo/711gfYD/Pxbctq8VTXgWxbWXYF5cSb
         7Ov/Xq2k7eavQntiC/MfiTxdlVHMX6H9RzqDLN26UdbZJJ+WOW0SwjBneAYsbvfcPVYB
         Zl9cuYQMM244F21BVsVUfwxdRzp0LR1m5Ts8OYNOVc5z4h+Y+OMfInCzhKk95U5PwHrQ
         Zoig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531442; x=1798136242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtqdiWuPPmGIc/c63OH1ZHeuIloWJnZKRweTrR9ZK/s=;
        b=RwkON0yEPagxeaWTBavwz2MRU9+Gls9yVRoZl3UBinC1W68fXLJCIksE5sLfjtmJQ0
         cZ+v57tzwXUnyWBDouw65Tr7LvYKXa4jnvaOK2sWZf+I/laCafWm2GZ+8zmH8nsmSEEK
         Iy1dBnQNQGH2OAPfiSZrtGfmeWtJaMLL7u0j1r1x0xlehmS1Gu5kvV+kgYtknPtfIydu
         USyxoO4DRQQIbckPRFiIprHALR6MqKPIhh2chmNvJ8FEhD1O/nRQWyHpWIYaJXj+6tRm
         QRRMTNC/r9mhCfisLgZpNQ27i3PzbGRxpnt6wXUL6MggZKPay+Y9ioyddz3XwpomJX0+
         zTOQ==
X-Gm-Message-State: AB4q+uHpGeRNDgeLJ/qQZHDYQ9+0OOOs3dC2Wsip1NhOrfZYZHoT+4zS
	rBO1E3XO04ufMvOgfxaLXmY1cQiT2vKSDGQQo2NKpKXU+Hq6wcv0EKCxcDjx/VV2feyTrlU2u3B
	gppNx
X-Gm-Gg: AZFdTZeGGdv1q+l0RsDibT489gpFncCVbHIh2FJW3IDFYiqQhJrUXD6GZY1KFxVxvye
	uhbrfgovjsKQWXlsilxhtbnZD5AiFwUlujQx/5eCn//3ZVezHN1+r17X7RpT4IcBmterhvEQNum
	sHS37ldi+tPNLBWx5Rn7hi+DpIIeuwOeTa6zoYsuvXCPM6zGS9l2UHX/JlWhvokcAjyfuFbUlyd
	zBhHupDN9lBM9cFdbnslH/fNa2Me/Yq9pta4ns0p1xiB8AOs4F3MaWu1+36iEP7LhB1I6T9b1CO
	/2PMvfst2QzfSuL/6yVmUGcrYEXAiRa9Yeh3UwMv5WaqIRc0bmDsY1AmoH4gqhyWIUKnFB0p/r3
	4tA3sQQeGCmlLqj/jzK+bDatoVcVYBH5GO+BzTIJ3PYHFxkGaiO+re2niW+4H5PFz+o6frUZhid
	NkBWis9TejwcFso3gHXcYIDG4fq/xYmAtZRW4DJv+hZn1ZZau0DeYaTNDEJcz2Yqg+cLMCo5BKJ
	1exzoVbq6HO/ACuYBQOyh62WUgfalg94ETRlOByp45Uhq16rebSvrRYyBcMtDiQTSo5ZYaA3x1A
	EeJPRxJO26DAEX51jBFSbPqm5KYVUW4HJNEHu/t8o1vQa1LQBTc62fzhkpD5I/Lj6a9dsSAnBAt
	PCDWFBqVMB8BvtOM16X0gSbkN0pPKxZj6WAk=
X-Received: by 2002:a17:90b:5246:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b96fe84cf7mr2147993a91.3.1797531441783;
        Thu, 17 Dec 2026 10:17:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b958b0cc91sm9255114a91.12.2026.12.17.10.17.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:21 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 01/10] ip xfrm: JSON and color output for xfrm_selector_print
Date: Thu, 17 Dec 2026 10:15:42 -0800
Message-ID: <20261217181719.309782-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217181719.309782-1-stephen@networkplumber.org>
References: <20261217181719.309782-1-stephen@networkplumber.org>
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

First patch in a series adding JSON support to ip xfrm. Splits
src/dst into separate address and prefix-length keys ("src"/"srclen",
"dst"/"dstlen") to match ip rule. Addresses and dev pick up color.
Text output is unchanged.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipxfrm.c | 58 ++++++++++++++++++++++++++++++-----------------------
 1 file changed, 33 insertions(+), 25 deletions(-)

diff --git a/ip/ipxfrm.c b/ip/ipxfrm.c
index 29b493ef..4374b673 100644
--- a/ip/ipxfrm.c
+++ b/ip/ipxfrm.c
@@ -419,6 +419,7 @@ static void xfrm_lifetime_print(struct xfrm_lifetime_cfg *cfg,
 void xfrm_selector_print(struct xfrm_selector *sel, __u16 family,
 			 FILE *fp, const char *prefix)
 {
+	enum color_attr color;
 	__u16 f;
 
 	f = sel->family;
@@ -427,19 +428,24 @@ void xfrm_selector_print(struct xfrm_selector *sel, __u16 family,
 	if (f == AF_UNSPEC)
 		f = preferred_family;
 
+	color = ifa_family_color(f);
+
 	if (prefix)
-		fputs(prefix, fp);
+		print_string(PRINT_FP, NULL, "%s", prefix);
 
-	fprintf(fp, "src %s/%u ",
-		rt_addr_n2a(f, sizeof(sel->saddr), &sel->saddr),
-		sel->prefixlen_s);
+	print_string(PRINT_FP, NULL, "src ", NULL);
+	print_color_string(PRINT_ANY, color, "src", "%s",
+			   rt_addr_n2a(f, sizeof(sel->saddr), &sel->saddr));
+	print_uint(PRINT_ANY, "srclen", "/%u ", sel->prefixlen_s);
 
-	fprintf(fp, "dst %s/%u ",
-		rt_addr_n2a(f, sizeof(sel->daddr), &sel->daddr),
-		sel->prefixlen_d);
+	print_string(PRINT_FP, NULL, "dst ", NULL);
+	print_color_string(PRINT_ANY, color, "dst", "%s",
+			   rt_addr_n2a(f, sizeof(sel->daddr), &sel->daddr));
+	print_uint(PRINT_ANY, "dstlen", "/%u ", sel->prefixlen_d);
 
 	if (sel->proto)
-		fprintf(fp, "proto %s ", strxf_proto(sel->proto));
+		print_string(PRINT_ANY, "proto", "proto %s ",
+			     strxf_proto(sel->proto));
 	switch (sel->proto) {
 	case IPPROTO_TCP:
 	case IPPROTO_UDP:
@@ -447,41 +453,43 @@ void xfrm_selector_print(struct xfrm_selector *sel, __u16 family,
 	case IPPROTO_DCCP:
 	default: /* XXX */
 		if (sel->sport_mask)
-			fprintf(fp, "sport %u ", ntohs(sel->sport));
+			print_uint(PRINT_ANY, "sport", "sport %u ", ntohs(sel->sport));
 		if (sel->dport_mask)
-			fprintf(fp, "dport %u ", ntohs(sel->dport));
+			print_uint(PRINT_ANY, "dport", "dport %u ", ntohs(sel->dport));
 		break;
 	case IPPROTO_ICMP:
 	case IPPROTO_ICMPV6:
 		/* type/code is stored at sport/dport in selector */
 		if (sel->sport_mask)
-			fprintf(fp, "type %u ", ntohs(sel->sport));
+			print_uint(PRINT_ANY, "type", "type %u ", ntohs(sel->sport));
 		if (sel->dport_mask)
-			fprintf(fp, "code %u ", ntohs(sel->dport));
+			print_uint(PRINT_ANY, "code", "code %u ", ntohs(sel->dport));
 		break;
 	case IPPROTO_GRE:
-		if (sel->sport_mask || sel->dport_mask)
-			fprintf(fp, "key %u ",
-				(((__u32)ntohs(sel->sport)) << 16) +
-				ntohs(sel->dport));
+		if (sel->sport_mask || sel->dport_mask) {
+			__u32 key = ((__u32)ntohs(sel->sport) << 16) + ntohs(sel->dport);
+
+			print_uint(PRINT_ANY, "key", "key %u ", key);
+		}
 		break;
 	case IPPROTO_MH:
 		if (sel->sport_mask)
-			fprintf(fp, "type %u ", ntohs(sel->sport));
-		if (sel->dport_mask) {
-			if (show_stats > 0)
-				fprintf(fp, "(dport) 0x%.4x ", sel->dport);
-		}
+			print_uint(PRINT_ANY, "type", "type %u ", ntohs(sel->sport));
+		if (sel->dport_mask && show_stats > 0)
+			print_0xhex(PRINT_ANY, "dport", "(dport) 0x%.4x ", sel->dport);
 		break;
 	}
 
-	if (sel->ifindex > 0)
-		fprintf(fp, "dev %s ", ll_index_to_name(sel->ifindex));
+	if (sel->ifindex > 0) {
+		print_string(PRINT_FP, NULL, "dev ", NULL);
+		print_color_string(PRINT_ANY, COLOR_IFNAME, "dev", "%s ",
+				   ll_index_to_name(sel->ifindex));
+	}
 
 	if (show_stats > 0)
-		fprintf(fp, "uid %u", sel->user);
+		print_uint(PRINT_ANY, "uid", "uid %u", sel->user);
 
-	fprintf(fp, "%s", _SL_);
+	print_nl();
 }
 
 static void __xfrm_algo_print(struct xfrm_algo *algo, int type, int len,
-- 
2.53.0

