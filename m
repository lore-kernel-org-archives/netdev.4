Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013147;
	b=rhMFG66cNfn3nu9+js8E7tfMGPxLgXzt9mFO73Nfkn7ArhsT58bAnIJU1PhnRkvPWUHm
	 bz2MiofVDsDLWp3ZR9teEbqfNpajFVjSdYIL3UXY+dYVboV7sFGnTbOU4jdUyiHYLFRY6
	 TqwXZ2W+uLJEEfGdYfVA3ALmjQfs7Moq/yhslt7t7uBp3HVgvPT9CC2jovBfH2FG746ZP
	 iC/a36IYTae/4Nvn6a/fqZK6b3oJDyms8kf0xKEzvwnWUwpj6z8D8cuQmdZXijc1BqCIY
	 vUI7s8DOI2hiXqr5Cie4e+4IWlDiD6e4dXaYxsgEr00G7Rwt+cwodbnLwg9kcXeiJAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013147;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:
	 X-Rspamd-Queue-Id;
	bh=FBHhKRluIJP6cim3DOsr7mRB3n79S5N6hJZjNZUXnS4=;
	b=5mhE9r3E3JQwvWre/nerKO48f8maOzsMqHBzpHAPqR/HexeXro6u+Nxqiqw0+YY4sc93
	 5Hlaadp1WI5re+Sw99/ZsCnQv+JjyJMdGScrTFur8MQXOLBIjDsO4AoVngWZ5ZgXRAfMW
	 v7WrYDWbNwfOPBD2lCf3VeGLJYjL8YLHRCumHjlVbya2riA46XwZL3Lo8hs3cUIGm8vNA
	 9OuYdSByZW0tLOhM+NJe4bidjFQneJwVGF8XAbAse/YvmZih8/0Uz6q3H64Nv/LGg4eXN
	 GIEQonIpXKx+h+bcCVvBY23ml1tUAVrNM9JUq9Ee9Kvg088BhuKHGAbcVJxX2LR5qFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="x/rAW0Bw";
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B33A606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 08:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B33A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=x/rAW0Bw
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jvPgj1hRWzMm4x;
	Wed, 23 Dec 2026 09:05:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798013143;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FBHhKRluIJP6cim3DOsr7mRB3n79S5N6hJZjNZUXnS4=;
	b=x/rAW0BwVs/AX8RPbA+PWeM8iKB6TTKZwt1dm0dhL5Z3yLv2mzDRNgjaVFL1/9Gd4MTScb
	NiF+i9dMjWAvB/LKKJ6/cdj/SstZUXpj5WsusZuFkr/1eSV/sjVEDjsrBMsoCft1ZJ0M4c
	HNmcn9Ut/L2lD4wYTs7ESsEav0HjGLYs4gKdlIBZ0Vr0QtzqbJ1/o5vZyou75be48uvI84
	XSZ2RprkhLNE+E+khwjDQ/880YJGZNAFknH12s5ydZJ1wiwoT4NWItocJBK+sdVkhxknr0
	Wa+WOgTQCCqh8AuB9yHuwd69jE2Ml779ZBqj2ftrY0P/+eWO0LYlA24Ve/NOcg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of a0yami@mailbox.org designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=a0yami@mailbox.org
From: Qing Ming <a0yami@mailbox.org>
To: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	alex.aring@gmail.com,
	benquike@gmail.com,
	a0yami@mailbox.org,
	netdev@vger.kernel.org
Subject: [PATCH net v3 2/2] ipv6: rpl: fix the MAC header overlap during the SRH rebase
Date: Wed, 23 Dec 2026 15:50:54 +0800
Message-Id: <20261223075054.406709-3-a0yami@mailbox.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223075054.406709-1-a0yami@mailbox.org>
References: <20261223075054.406709-1-a0yami@mailbox.org>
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
X-MBO-RS-ID: 44bcda3aa83a5daf5a0
X-MBO-RS-META: kgsmky4toyrqux86nb4irfnhr4mkcwa4
X-Rspamd-Queue-Id: 4jvPgj1hRWzMm4x

skb_mac_header_rebuild() moves the MAC header to just before the new
network header, and ipv6_rpl_srh_rcv() moves the IPv6 and extension
header chain to the new network header.  When RPL header recompression
shortens the header, the new network header lies after the old one:
the MAC header moves forward and the MAC write overwrites bytes that
the header-chain copy still has to read.  When recompression lengthens
the RPL header, the new network header lies before the old one and
copying the header chain first overwrites the old MAC header before it
can be moved.

Order the two copies according to the direction of the move.  If the
new network header lies before the old one, rebuild the MAC header
first; otherwise copy the header chain first.  This keeps the source
of each copy intact.

With IPv6 + RPL SRH and no preceding extension headers, the old code
corrupts 14 bytes of the source address and increments
Udp6InCsumErrors.  The patched kernel delivers the UDP payload in this
case and when the recompressed RPL header grows.

The growing case was identified by a local AI-assisted Sashiko review;
both cases were verified by packet delivery tests.

Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Reported-by: Hui Peng <benquike@gmail.com>
Link: https://lore.kernel.org/20260919210618.3028986-1-benquike@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Qing Ming <a0yami@mailbox.org>
---
 net/ipv6/exthdrs.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index a93fb0f31f9a..9ed98dfcc6c6 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -605,10 +605,15 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 	skb_push(skb, chdr_len);
 	skb_reset_network_header(skb);
-	skb_mac_header_rebuild(skb);
 	skb_set_transport_header(skb, nhlen);
 
-	memmove(ipv6_hdr(skb), oldhdr, nhlen);
+	if (ipv6_hdr(skb) < oldhdr) {
+		skb_mac_header_rebuild(skb);
+		memmove(ipv6_hdr(skb), oldhdr, nhlen);
+	} else {
+		memmove(ipv6_hdr(skb), oldhdr, nhlen);
+		skb_mac_header_rebuild(skb);
+	}
 	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
 
 	ipv6_hdr(skb)->daddr = addr;
-- 
2.34.1

