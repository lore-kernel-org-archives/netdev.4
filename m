Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046388;
	b=0nuMhU9W+HqilX6ZTAMnQJmmPrFHsGq+U5iWs2ribDHVeazAa8nI2z80+iPGXetzWg8Y
	 S3+ninQAL4gUpt2DM0903Mb0QMgD15d1aIz10/3Xp/+7o8x4gE0jqYqwEqpWKp3VPmhME
	 iSFajAfnaGlgAOHkbEy50w3KBJOylDJPNq0dgF3er8qS5VS4G1VrmZT2PONT26ex5g8Kt
	 NnyYrdktmgW1yfb7eaFIED4qiC2BFF3ct4KYPW9bT3oP0Hr56wvdQju6q8ZfAaPK0W1kH
	 8Rf/qVlQLtE8+wbCV/tBT5ltgVoq97u5Hm4OS2IOf9DWkbUQ5zpnSA8UJOwMJvx8AXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Gvad1aYZf+DkhXmCiP4u0FKo6VnSiYVYmyoPXVVGB8=;
	b=PW6PJOO+PtkE2QHLW039uhmffWmVCyNlLbB8ZghxLFo+tkaz5pKKG10ufkqve4cyj5Nf
	 bhXsuaCQhEsWplkPMxn1EN+jN1e9P5owoMnW3UWYslRHKeHEFeLuQxUY6uj8fPK4cW1za
	 x2DTNSUvABqudgHTtRc37vs29ROo01t23yJ1OHRtn2V4U2e1EkgsJhKsuWwtnscLetRTH
	 gT7nr1j6ctvGJ6UqXDdGRZn6UwQovygkycYMPaUWTtH+o/GSQkOG3N+GKPHXa8X2NENlm
	 FVwlLrQc+/uoswW/vpXPfG2iaVfjtbUzehP3/OT+f6QtrYH1zdc3OrHcp3K9bFLZPvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oH+NSPPk;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F99606A336
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3F99606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oH+NSPPk
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso20239195e9.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046386; x=1798651186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Gvad1aYZf+DkhXmCiP4u0FKo6VnSiYVYmyoPXVVGB8=;
        b=oH+NSPPkCkHPXgqBeN0HnycwKYvf9/LGI4N3fAWOFquIx5/u4pEldoOou3t/TUdx+x
         /hAnB85PgCwfHM2SQn6E3ko3/krVzLz0cU5Wn6MGa6IkUURSW+bw2biPEzVP4Z1evsFa
         0gGJcn1dB32jp9idX1Fg/8Y3FoN0UgP2/fmNGiVT3zq1+Ub5w7m4gcb9DbLPOE/h4/Zq
         SYi/1cnfahU+xIv5OHQnMKJtDqyAgUOUpPub8l49Ra9ZrnvQ+YFx25+HC+vjZxnJTRu8
         w/0nNAAOQo/8ZNEXl364E4QnLDoV1rWS8o4/tL1NqJ2xr1uRC9NM+npgWq5HkP0WoD4f
         ErFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046386; x=1798651186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Gvad1aYZf+DkhXmCiP4u0FKo6VnSiYVYmyoPXVVGB8=;
        b=zhsXSTxiM04Rwne6pwMN8Rt087lCRBUvM2RQ1TH++Q2H1A3+gRMNRdyq+e5Mm/vdGw
         8oCcYknH9MxZ4nB049r8W/J3j8mSAqOidqcvQlTp1jK/C8eMcAp4vTXFrK2co0kiqVWm
         Nt1TpCdAFuzgOstnGev0kHDC8tamgGou7P8pb2Bbj6MiwjKEAncsWfF0yS2MQFNGVdgI
         AuloVChGpFMmnQgQSjER2IOBe2EBE4rR7Nxq3SliOiJOTzowdqwwy4ZOn/u3lwc9kLyJ
         PhRDC5habp1zSnDTr0Eirv/PnGukfJIsvUBEgacU1wxB2VECUtUwq0Wpe5g1TptSGCl+
         jpxA==
X-Gm-Message-State: AB4q+uH2bkTGVG9hmvOR04YhPgPserxuXFy95LSg2BTG468kcoF8onyL
	8WWu2Shyr8S8lAaHMCPjAMmndBkjAUqDd+u/MmfErkybKtPWuzOnhwH+sRj9vA==
X-Gm-Gg: AZFdTZdodOc11n9AhkoYbYQ9JFVhsx1nX2qhuu74GI2ZdoYMxa3E1yJO8zU7c/4YkJj
	3Vw263d5smVLILh4TEL2ozZjtupT9MPVi+fVgSKHqGjnPgQ5PLMR3BL0Dj+GY7y/rPF3FaezbOh
	LMJD+cCvw7Tv+3v06VgP6tXlz8XmwXB8kN4fMbrDwT5BKYN9mZCvLLy4BKnjOh0uZUdMebDVumb
	cTXqQEvoicBNGRUrCKvGuNUv/RbfKpGYva8kujc7Gx9bGh5+iPmNjytmj6LFsjNK+xDW4ErVs3C
	K6pYwc48kscuq+5MctoHByz0Inqd/TvNhBYYfrPz+VlACQdSowZBIjcrXA1uCPT207sBMr937Jr
	E3PjN2vpqlHd1XlvyUA1PLqZHi8rZFtqeEO3eayF602MgsR8JKluftID/nZVP857Glifacf17vg
	PLYPAYkluCQJo2nW24ySQvVFXEp5xczAuZD9mpeGIgF8E/xxrxVI+HEJyOtep6TQdz7P6vSLpmH
	SWEQH/DhMkSc47dXRJg4M7GJIRO3tqO7bFZPKzAKixgdQMpB0ZN90xwUC8U9nm6XMbyGMoL437m
	WkQgz87TK3fSdLh2vhhLdXgB7i2VQ1ojyS5QN+n/cKa897+SVhgh5Vwq
X-Received: by 2002:a05:600d:650f:10b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bdcf80da83mr79554235e9.0.1798046385967;
        Wed, 23 Dec 2026 09:19:45 -0800 (PST)
Received: from ubuntu.home ([2a02:a03f:a75e:9a00:698a:72fd:a24:cdd2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm356277315e9.14.2026.12.23.09.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:19:45 -0800 (PST)
From: Justin Iurman <justin.iurman@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrea.mayer@uniroma2.it,
	justin.iurman@gmail.com,
	liuhangbin@kylinos.cn
Subject: [PATCH net v4 1/2] ioam6: drop the packet if no outer source address is available
Date: Wed, 23 Dec 2026 18:19:29 +0100
Message-Id: <20261223171930.7695-2-justin.iurman@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223171930.7695-1-justin.iurman@gmail.com>
References: <20261223171930.7695-1-justin.iurman@gmail.com>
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

When no tunnel source is configured, ioam6_do_encap() ignores the
return value of ipv6_dev_get_saddr(). On failure, the outer header
keeps the source address copied from the inner header, so the packet
is sent with an address that may not belong to this node.

Drop the packet instead. As a result, a local sender now gets
-EADDRNOTAVAIL from sendmsg() in that case, where the send used to
succeed.

Fixes: 8cb3bf8bff3c ("ipv6: ioam: Add support for the ip6ip6 encapsulation")
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>
Signed-off-by: Justin Iurman <justin.iurman@gmail.com>
---
 net/ipv6/ioam6_iptunnel.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/ioam6_iptunnel.c b/net/ipv6/ioam6_iptunnel.c
index bc72dc7284cd..2681cd641e04 100644
--- a/net/ipv6/ioam6_iptunnel.c
+++ b/net/ipv6/ioam6_iptunnel.c
@@ -328,11 +328,14 @@ static int ioam6_do_encap(struct net *net, struct sk_buff *skb,
 	hdr->payload_len = cpu_to_be16(skb->len - sizeof(*hdr));
 	hdr->daddr = *tundst;
 
-	if (has_tunsrc)
+	if (has_tunsrc) {
 		memcpy(&hdr->saddr, tunsrc, sizeof(*tunsrc));
-	else
-		ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr,
-				   IPV6_PREFER_SRC_PUBLIC, &hdr->saddr);
+	} else {
+		err = ipv6_dev_get_saddr(net, dst_dev(dst), &hdr->daddr,
+					 IPV6_PREFER_SRC_PUBLIC, &hdr->saddr);
+		if (unlikely(err))
+			return err;
+	}
 
 	skb_postpush_rcsum(skb, hdr, len);
 
-- 
2.34.1

