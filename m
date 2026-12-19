Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673005;
	b=z42l21Eo6bL+YxANtQlHju169saxnsgSYxMHZ6veEKnULA1c6xL0z8YiyGoFqDuHjtoJ
	 Y3bqG8Yw1L6eAePp1ZL7U+e5qZTObPnFwl+GzidMowfkM4ZLt1pOVeOqf75YzOi33cRSz
	 /J95nXF5jVG9WkG5zjiIDpcsruz8yXWAMfBRDzvuQENiNzOiboGX3BluoyhZKoem9XzPM
	 V8v4Bt9d667HJ2gzYyb7SOwogggPTDF2Gor332vjSI74I21tlFJMFJbYssQS4RjBCWA0r
	 D5O7Iot33M8aN/uX4kFLfUldNTGXZhHDQAtPmV6IfDUKzzwkS9iztZi2bRRnj+UdR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673005;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SVHdYZDX7ODLR5mRV5w/9OuerGWfo5Q0t/CwSOswvqA=;
	b=ACq6xVEg11U6KY+283/g9YFZ4qfuda10Xf0Uf15aL7gok1FhiYbCq8JC/wAZsRt4YBbw
	 ZHlkmduroU30UZHNxCVrr9mpMyp2auLtWvB5CjjaZA+nZCXuExh0yrwTjndi6lKxrwMsp
	 r5ImsSiQR/4OveENDf5Gi4b77TxIKT6PaB7NIuRfQAEvECldwIthD/fOeAezmZXpqV00E
	 D0CV1FHzXFcDdm2oAAVSHfOR8aZ6xCH9EFp+SniXvrGTU9CM6cWmt5Dz/8SuhSWLL+cT9
	 NM7Swg/TtpdK24mLdcEjHEobQfmRhnIGHWBCJLxsfMs2/C4HKdohWbj/0m45svajnEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BDknF6cE;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A752606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A752606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BDknF6cE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797672995; bh=SVHdYZDX7ODLR5mRV5w/9OuerGWfo5Q0t/CwSOswvqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BDknF6cEwGX4fOevnyY0xvw0EmkMq8AR1eLBEjKIjWATWYiXvllVy5VgkBzMmN67A
	 rV1OCZgacpQsCEh8Pm5b9TgwwxYViY5Uv0ojoxLfNI+LbRoJnxnLittVQ+1UodutTx
	 96+++8HPepWjWv1hA4ai06Spd0OX5Lma0VpA0AKY=
Received: from gb-prod-gpu4091.shzhisuan.com ([220.203.246.123])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 920B32E8; Sat, 19 Dec 2026 17:36:32 +0800
X-QQ-mid: xmsmtpt1797672993tzd3813gf
Message-ID: <tencent_542041B32001187FB9B1859D84C39E934E05@qq.com>
X-QQ-XMAILINFO: NAuAIaytDrXpdLHziE8JtBLAdEqLn6fwfvoT3V+opjSC7XvF22s0ExBQK8B4B/
	 xIzLia+IbikNEnllaRrxYhVlyCNMn4uB65zFw4CU1TCkuetNreLUaX3ZIFZxY1BOqvLx9DIMv2SB
	 Qrdu5KkPDoraHUAKk+RUn1w2y7Veft3IxAKVTlhDBUpQjn9Yq/zYINQr6d7JfH/05AI7xCuGkLoT
	 IcprL8rPAukj0yLEc27cAVk8eyIq/b83C3sFitnmhmjZzLfsPLVfNO9hJM8yJOrUiMWMXuBC4Dd0
	 mw8uhDtQxp31Mr3S1sVNVSyBVKjP3nI3HU3EV/VzVE3+k7n4Rn4oaCW/oPSXvGejy+NtZn8zR9jN
	 nvpNYuwH9h+p8bq2BKyCL/KYYoQI5CK4MlilKl499Saw46q70e1+zbhrNUoV9oXydAYTTG4RNj7C
	 bIqEuhuUltdfFwd1e8u2YwKNyFcey+EZ5H8MhU6+SJlT9Mm4JUZ9tB0y+alschfLosmFwpb9BZIE
	 DAHK+xNcHYzzAVGFk74pe5eTYE0/GbQmygWVOKdLO5rlrQiBCoeSpij8t2durj2dJDic3jEnGzU3
	 J6HVK8LsxKhsJwgiT4QWhPjq5bQZoFdqK5mhfGy/uPhfJyiacpg/wnlRl+zvoB6/2++7AuJhTerY
	 RpVgbHsrqgxg8AaeBHvGWNBnIMVcLSeD5hrL1nZJxIpata3J9kx6KnZK9vjWfiynAUjj9zRtG22W
	 vFjY7l8GLrKUR7X0hchSqgiwirTaNHp8NXkF4x6syM86+0GY4r+4L5+lrX4gpb4vTfZgGBtZpP4O
	 801Z7kDwILd/c1usgOarvaFBq0/M/h6vKxQMaKaMUBCpmpTw0HZWWSV047ZyRAbqxQLjwd1MtKBG
	 EWN19qSFDIvWshTRdwAZWSYN6VVK0EO3hCtJeJ1DDDlAbcNQFTbEMHS3SII+uehO8kHyvajG+QoR
	 rHr5LZVEMMazsuUg+JmalZOFX7EO114rqjk2gSwhPYdMw9iu+X/9XyqDxDD86a78QNrBnIt1A=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Yunzhi Ke <1578597627@qq.com>
To: netdev@vger.kernel.org
Cc: Andrea Mayer <andrea.mayer@uniroma2.it>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net 1/2] seg6: reject malformed SRH during decapsulation
Date: Sat, 19 Dec 2026 09:36:31 +0000
X-OQ-MSGID: <20261219093632.4045943-2-1578597627@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219093632.4045943-1-1578597627@qq.com>
References: <20261219093632.4045943-1-1578597627@qq.com>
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

seg6_get_srh() returns NULL both when the packet has no Routing Header
and when a Routing Header is present but cannot be parsed or validated
(truncated SRH, seg6_validate_srh() failure, ...).

decap_and_validate() treats a NULL SRH as "no SRH" and continues with the
decapsulation, so a malformed SRH bypasses both the Segments Left check
and the HMAC validation required by seg6_require_hmac.

Return an error pointer from seg6_get_srh() when a Routing Header was
found but is invalid, while keeping NULL for -ENOENT (no Routing Header).
Update the seg6local callers (decap_and_validate, get_and_validate_srh and
end_flv8986_core) to reject such packets, while seg6_icmp_srh() and the
BPF LWT seg6 helper in net/core/filter.c treat error pointers as "no valid
SRH" so they never dereference an ERR_PTR and preserve existing behaviour.
Packets that do not carry a Routing Header keep the current behaviour, and
seg6_icmp_srh() still ignores a Routing Header that is not type 4 because
seg6_validate_srh() rejects it identically to the previous code path.

This fix was developed with AI assistance (DeepSeek
deepseek-v4-1-flash-261017): the model analyzed the code path, wrote the
reproducer and the initial patch, and the human submitter reviewed,
built it and ran the A/B/C/D reproducer plus the SRv6 selftests on
v7.4-rc7.

Fixes: 5829d70b0b6c ("ipv6: sr: fix get_srh() to comply with IPv6 standard "RFC 8200"")
Assisted-by: DeepSeek LLM <noreply@deepseek.com>
Signed-off-by: Yunzhi Ke <1578597627@qq.com>
---
 net/core/filter.c     |  2 ++
 net/ipv6/seg6.c       | 15 +++++++++------
 net/ipv6/seg6_local.c |  8 +++++++-
 3 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b710..9d122366f 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -7128,6 +7128,8 @@ static void bpf_update_srh_state(struct sk_buff *skb)
 
 	/* Behind a decapsulation this is a header that nobody has looked at */
 	srh_state->srh = seg6_get_srh(skb, 0);
+	if (IS_ERR(srh_state->srh))
+		srh_state->srh = NULL;
 	if (srh_state->srh) {
 		srh_state->hdrlen = srh_state->srh->hdrlen << 3;
 		srh_state->valid = true;
diff --git a/net/ipv6/seg6.c b/net/ipv6/seg6.c
index 8c2b156c2..2c694bd63 100644
--- a/net/ipv6/seg6.c
+++ b/net/ipv6/seg6.c
@@ -79,20 +79,23 @@ bool seg6_validate_srh(struct ipv6_sr_hdr *srh, int len, bool reduced)
 struct ipv6_sr_hdr *seg6_get_srh(struct sk_buff *skb, int flags)
 {
 	struct ipv6_sr_hdr *srh;
-	int len, srhoff = 0;
+	int len, ret, srhoff = 0;
 
-	if (ipv6_find_hdr(skb, &srhoff, IPPROTO_ROUTING, NULL, &flags) < 0)
+	ret = ipv6_find_hdr(skb, &srhoff, IPPROTO_ROUTING, NULL, &flags);
+	if (ret == -ENOENT)
 		return NULL;
+	if (ret < 0)
+		return ERR_PTR(ret);
 
 	if (!pskb_may_pull(skb, srhoff + sizeof(*srh)))
-		return NULL;
+		return ERR_PTR(-EINVAL);
 
 	srh = (struct ipv6_sr_hdr *)(skb->data + srhoff);
 
 	len = (srh->hdrlen + 1) << 3;
 
 	if (!pskb_may_pull(skb, srhoff + len))
-		return NULL;
+		return ERR_PTR(-EINVAL);
 
 	/* note that pskb_may_pull may change pointers in header;
 	 * for this reason it is necessary to reload them when needed.
@@ -100,7 +103,7 @@ struct ipv6_sr_hdr *seg6_get_srh(struct sk_buff *skb, int flags)
 	srh = (struct ipv6_sr_hdr *)(skb->data + srhoff);
 
 	if (!seg6_validate_srh(srh, len, true))
-		return NULL;
+		return ERR_PTR(-EINVAL);
 
 	return srh;
 }
@@ -121,7 +124,7 @@ void seg6_icmp_srh(struct sk_buff *skb, struct inet6_skb_parm *opt)
 	skb_reset_network_header(skb);
 
 	srh = seg6_get_srh(skb, 0);
-	if (!srh)
+	if (IS_ERR_OR_NULL(srh))
 		goto out;
 
 	if (srh->type != IPV6_SRCRT_TYPE_4)
diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index 27157a445..b76e98eff 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -232,7 +232,7 @@ static struct ipv6_sr_hdr *get_and_validate_srh(struct sk_buff *skb)
 	struct ipv6_sr_hdr *srh;
 
 	srh = seg6_get_srh(skb, IP6_FH_F_SKIP_RH);
-	if (!srh)
+	if (IS_ERR_OR_NULL(srh))
 		return NULL;
 
 	/* IP6_FH_F_SKIP_RH makes ipv6_find_hdr() check segments_left in place,
@@ -256,6 +256,8 @@ static bool decap_and_validate(struct sk_buff *skb, int proto)
 	unsigned int off = 0;
 
 	srh = seg6_get_srh(skb, 0);
+	if (IS_ERR(srh))
+		return false;
 	if (srh && srh->segments_left > 0)
 		return false;
 
@@ -859,6 +861,10 @@ static int end_flv8986_core(struct sk_buff *skb, struct seg6_local_lwt *slwt)
 	int srhoff;
 
 	srh = seg6_get_srh(skb, 0);
+	if (IS_ERR(srh)) {
+		err = PTR_ERR(srh);
+		goto drop;
+	}
 	srhoff = srh ? ((unsigned char *)srh - skb->data) : 0;
 	pinfo = seg6_get_srh_pktinfo(srh);
 #ifdef CONFIG_IPV6_SEG6_HMAC

