Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673005;
	b=OQhSFfNkyNxhBt8TMsgCbRDQ/vD5+1Ep/cR1OsUSOq+dI7nvmHASlfOklgvpjMAR1GTX
	 etpnbIQtlWzKy03kR52GOqvhLQDBj8XMhODj+W4CDTzIDlspUtq4tbhqkbmdrN5s5+z44
	 trQKkU9tQsdRTFjvuA9i6XI/py19pRtxVviNHpQRYNCS9RqA3qsF/tHnW7KD5ij5e6jJH
	 8xzcY2Xa4liXm5hkyRxY7mLntOtQWNOCHIsrK2I5a/fn7YDZVDmZmLtGo2Ray6YTkjab5
	 1oxir5XD7vzPc5/qwZasV5Vu5/46rgXdZ4/dRoErS/Jo6HhYvRGpN0nMqwqh/AuRRew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673005;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e6yBKxeAp1+e9EPfgxn6mzNBuNHeOyYrGP4TW1rzZl8=;
	b=kCnOMF1IIq6o1bUDqwgAjdLM7Jmue6syP2phjvYvBa34oW8lTQBSOhOYfAFm/ewKiMfy
	 tvqGaSiytXpVqyQJ7ObWHN7ssnpMwOB7HsBtF4KyjhHqgHCksd9LsEfSgxs6TGzTmLYKM
	 acpqrC2OQ8Qjr1HV2nx8KvQep/DJ86RsUI7W8M3Rc3b6+qV++AHqFKJIfxK43lbn5XbMv
	 +YJcD53e0YbVtWdIG/rVwTgSoIdxzqhZCWd+KyE7uIHPBrQ5xNwpnoFUkSQfpX+tT7YTE
	 g9Mg+DWk40qY7LG3rqn/1qWd4gy6eF4zAodnI/D6begKTDlYo2EKDUo6t1L3PMtx46w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fiIXiJMP;
	arc=none smtp.remote-ip=203.205.221.235
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D56F606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D56F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fiIXiJMP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797672996; bh=e6yBKxeAp1+e9EPfgxn6mzNBuNHeOyYrGP4TW1rzZl8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fiIXiJMPYUdKa7z+4reEb0ZHAFBSmM0qH3zTHrUCjwLMSV9ORBTyLZUEsqwBMZQxU
	 Hea80E5XDHzIZ7Lm1oYsPjS4jscs6koP8FV1jU9OruHL/CFX8nuk7OAET75tG2oq+R
	 a6tGsbjNYU3pSjpL1AKqrbsbHZHIl+zUR+suNlzQ=
Received: from gb-prod-gpu4091.shzhisuan.com ([220.203.246.123])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 920B32E8; Sat, 19 Dec 2026 17:36:32 +0800
X-QQ-mid: xmsmtpt1797672994t26446a7q
Message-ID: <tencent_3346098C6B72260CE197344EB1FF7224700A@qq.com>
X-QQ-XMAILINFO: NPa98HB0c72Nm1wZGuajglb7xo0fqAajYYByfGc11y4bx/OlFQIjIUKnyNnils
	 hYvFrYECPky4Yn6vN31dioqani3tj6j35K4vQLDz3AYKaYmqD/47TYzt2vDYBZlSQH5k6SBVKKh7
	 i8Ua3iV45uEOXccp+NSgR73TPJQI5yiON3apf/aKTW3VWI9Lyjyi2y3A56iwqpBs77Hro7VTTQ3i
	 YmNOz7EX0QURZUfeFplGPP2+doozhPli5ab5LX2CqbzoECXygu6wtjAIW58ID6A22ZB3nGwkOk1M
	 bU7uO1X5vKRx7iDgt93D9fp2rat0ZnO0YBgCUsKB/heUPz7vr14imdZgHsYynlMAEd5gTZkuFG4H
	 Iczozm7G9IiGyhbckDTSdCcyUIlTSC+SNCB6jCLLx6aNLofFzaRMfdK/I7tRfGmI+yphpwZxTbfZ
	 QNM0q9wH7eOLoFk8H2BrkReiZrbiZjNv+ko4vi4xhMtG4Dw/BZLgpKMOIgaZ2kb6nYOjEYuvRRtZ
	 SKRPv7OKX+NxIIM8zOIjsTw9Yr/ysMNLFUDlnC8SqOKHiyV/JsV4bfHQfmf34UQoT9kMe8e11ZI8
	 1RcilCdugsYPNxg6haBzPL8Q41HBAUUj36ytmFvho3Cnr3EN0URvWtKuUK1BFZhoVDvTNOBkWUaD
	 vT5O1ME5wTwNAv0sG7pEpsp9tygZJ/OwjGqXjrtbZX8jZUMUqty22tb0PlTrr48IRsX7mxTrP1Ou
	 Y6i+A9+wh3BncjY1Cf2MUrGZz1zIoQ9nufXbe139z5hDsLKXrspe4fGozyTpUUnDRL0Et8M87xiP
	 u2SYvmmv4TZQk62iMZPyphcHZGB89W45paXL47cENo8snOHWdznqlAZaus5Ja8zogk2/6dk2KXmx
	 A6nETYkJZKDeHFVfRpTBpDL31Hl9mnzctJtKY6trZ64LGUiFMODbrgsGWKifec50i1QWEz8VGIDU
	 /VSPSG+1qXLjs9JLV44dlzZzzIOEYCI+8SAHMQUzmS5IaiFPn2D64/W/fKH7SV2zsUnnifoCTpdj
	 Ab0IcDmFEHOZ1vMs1A
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Yunzhi Ke <1578597627@qq.com>
To: netdev@vger.kernel.org
Cc: Andrea Mayer <andrea.mayer@uniroma2.it>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net 2/2] seg6: enforce seg6_require_hmac on decapsulation without SRH
Date: Sat, 19 Dec 2026 09:36:32 +0000
X-OQ-MSGID: <20261219093632.4045943-3-1578597627@qq.com>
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

When seg6_require_hmac is set to 1, a node must not decapsulate an SRv6
packet unless it carries a valid HMAC TLV. However, a packet without any
Routing Header is decapsulated by End.DT4/End.DT6/End.DT46 without any
check, so the HMAC requirement can be bypassed by simply omitting the
SRH. The same applies to the RFC 8986 End flavors path.

Reject such packets in decap_and_validate() and end_flv8986_core() when
the ingress interface has seg6_require_hmac > 0, using READ_ONCE() and
failing closed when the inet6_dev cannot be found. The checks are inside
CONFIG_IPV6_SEG6_HMAC, so kernels without HMAC support are unchanged.
The existing SRv6 selftests do not enable this sysctl and are unaffected.

This fix was developed with AI assistance (DeepSeek
deepseek-v4-1-flash-261017): the model analyzed the code path, wrote the
reproducer and the initial patch, and the human submitter reviewed,
built it and ran the A/B/C/D reproducer plus the SRv6 selftests on
v7.4-rc7.

Fixes: 140f04c33bbc ("ipv6: sr: implement several seg6local actions")
Assisted-by: DeepSeek LLM <noreply@deepseek.com>
Signed-off-by: Yunzhi Ke <1578597627@qq.com>
---
 net/ipv6/seg6_local.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index b76e98eff..0bd71e245 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -262,6 +262,12 @@ static bool decap_and_validate(struct sk_buff *skb, int proto)
 		return false;
 
 #ifdef CONFIG_IPV6_SEG6_HMAC
-	if (srh && !seg6_hmac_validate_skb(skb, srh))
+	if (!srh) {
+		struct inet6_dev *idev = __in6_dev_get(skb->dev);
+
+		if (!idev || READ_ONCE(idev->cnf.seg6_require_hmac) > 0)
+			return false;
+	} else if (!seg6_hmac_validate_skb(skb, srh)) {
 		return false;
+	}
 #endif
@@ -868,8 +874,14 @@ static int end_flv8986_core(struct sk_buff *skb, struct seg6_local_lwt *slwt)
 	srhoff = srh ? ((unsigned char *)srh - skb->data) : 0;
 	pinfo = seg6_get_srh_pktinfo(srh);
 #ifdef CONFIG_IPV6_SEG6_HMAC
-	if (srh && !seg6_hmac_validate_skb(skb, srh))
+	if (!srh) {
+		struct inet6_dev *idev = __in6_dev_get(skb->dev);
+
+		if (!idev || READ_ONCE(idev->cnf.seg6_require_hmac) > 0)
+			goto drop;
+	} else if (!seg6_hmac_validate_skb(skb, srh)) {
 		goto drop;
+	}
 #endif
 	flvmask = finfo->flv_ops;
 	if (unlikely(flvmask & ~SEG6_LOCAL_FLV8986_SUPP_OPS)) {

