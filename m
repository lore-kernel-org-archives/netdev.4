Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604254;
	b=IhyuDiCk/CitHsy8O0HMfpkczNhhHbdmVVAl6rjFcDRIFXeyoVP4fksbcfDMOmIY/n4N
	 624wR85uB7fZAxwfrMRs3wtppcCv5B7KVT1O6+p1B3Fr1IdK+kUkEl0ircM2ek5ObitpP
	 BCSCIzZZa0RUThDVrkwmCBPaaYrTzQOsy6rf6pW8oYVvKrwxRZYk9C2KE1UFbt3KcfGNx
	 Src8s2XZ7iLR/N9Vf19Ua92iEmyrU0ZlDalLO5vT2+SlPuXVWUlZ4HZiUJ8EHO/GVxHKt
	 Gakrr8KLJuwGDOj0QDb8/KB0ZMO04yhPvMSiIss8oQA2IAIV6IkfX+3F0ZKYQB92QDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604254;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=s1SsOFzrNOWx/tdS90+pffqyt/HZtQjRjcxBl6cvG4A=;
	b=ov3hp2CnGWifty+sKwC+aAx8BDMgy6uvwHd4BPbcX7D4XYQGdXzYL1WSrfuZfYq52wOd
	 wxjlFm0dsopzaE8jmrWPHF8CFnMAXzt3BGyAErxZWuDArdNXjM2vxg4cAs3rjauBSXQTN
	 VcZYzoG1G2n3rJNzCaTcuoBNjnshAlrH8D3qMHqg5slfi78nMaplRM9QJrZ5p6UK8PMtI
	 GmrqIGrRl31pYKK2z0s62P3VJOlDLETfOB4FEmm9G8TQvlo4BYlM50hI64xGkk1HdLDkj
	 Y3eM8h3H+yciXMgdepW+OKGmzbK7naI/B7YDvVJNmnlXSObYFUTNWS+o+io0L5lBDzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mEL5tWtl;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4193606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 14:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4193606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mEL5tWtl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=s1
	SsOFzrNOWx/tdS90+pffqyt/HZtQjRjcxBl6cvG4A=; b=mEL5tWtlGf3WLdBtM9
	Okh/5lA1UBqsCqjI2Y/wecRnWgGqIKxHY0WfzVAZIcvTVWBrbOdv/lDNo/lxNKDp
	e8nd6jc0Q9yUg8T5u+bM8rV6mmWYsmypBWELG1G2k+tp52VwmxBJCA/3f1+lXP44
	EaZlxWKcXGpWuxLtReZadhO7c=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnz6tYQyVrFrDMPw--.58054S2;
	Fri, 18 Dec 2026 22:29:45 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: Forest Huang <foresthhys@163.com>,
	Harald Welte <laforge@gnumonks.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	osmocom-net-gprs@lists.osmocom.org,
	netdev@vger.kernel.org
Subject: [PATCH] gtp: unclone received skbs before building echo responses
Date: Fri, 18 Dec 2026 22:29:44 +0800
Message-ID: <20261218142944.157934-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wDnz6tYQyVrFrDMPw--.58054S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJFyruF4DWF4Duw17Ar47urg_yoW5XFyxpF
	Z5C3WrJrWqvr4jgrWqqa18Za1Yyrn3Xay7JFykK3yY9FnYgr1rXFWvyFyF9F9IqF47CF1a
	qa1vqw4DZr4DX3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U7GYJUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC0BoLEmslQ1oZzAAA3R

gtp: unclone received skbs before building echo responses

GTP0 and GTP1-U echo handlers transform an incoming Echo Request
into an Echo Response in place.  If an AF_PACKET tap cloned and
queued the receive skb first, the same data buffer still belongs
to that capture and its queued packet is changed into the response
headers.

Obtain a private skb head before the echo-response paths pull,
rewrite, and transmit received data.  Drop the request if the copy
cannot be allocated.

Fixes: 9af41cc33471 ("gtp: Implement GTP echo response")

Signed-off-by: Forest Huang <foresthhys@163.com>

---
Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
- Kernel: Linux 7.4.0-rc7, x86-64.
- Compiler: GCC 14.2.0.

Testing:
- Unpatched: queued GTP0 and GTP1-U captures changed into response headers.
- Patched: both queued captures retained the original requests.

Reproducer and logs:
https://gist.github.com/ForestHYS/b76733cd99956d769ececde73c4dac3d

The patch was prepared with assistance from DeepSeek.

diff --git a/drivers/net/gtp.c b/drivers/net/gtp.c
index f84a4f3..c576a6c 100644
--- a/drivers/net/gtp.c
+++ b/drivers/net/gtp.c
@@ -479,8 +479,16 @@ static int gtp0_send_echo_resp(struct gtp_dev *gtp, struct sk_buff *skb)
 
 	seq = gtp0->seq;
 
+	/* Make sure we have a private writable head and enough headroom for
+	 * the new IPv4 and UDP headers as well as the larger echo response.
+	 */
+	if (skb_cow(skb, sizeof(struct iphdr) + sizeof(struct gtp_ie)))
+		return -1;
+
 	/* pull GTP and UDP headers */
-	skb_pull_data(skb, sizeof(struct gtp0_header) + sizeof(struct udphdr));
+	if (!skb_pull_data(skb, sizeof(struct gtp0_header) +
+				sizeof(struct udphdr)))
+		return -1;
 
 	gtp_pkt = skb_push(skb, sizeof(struct gtp0_packet));
 	memset(gtp_pkt, 0, sizeof(struct gtp0_packet));
@@ -675,6 +683,10 @@ static int gtp1u_send_echo_resp(struct gtp_dev *gtp, struct sk_buff *skb)
 	struct flowi4 fl4;
 	struct iphdr *iph;
 
+	if (!pskb_may_pull(skb, sizeof(struct udphdr) +
+				sizeof(struct gtp1_header_long)))
+		return -1;
+
 	gtp1u = (struct gtp1_header_long *)(skb->data + sizeof(struct udphdr));
 
 	/* 3GPP TS 29.281 5.1 - For the Echo Request, Echo Response,
@@ -684,6 +696,12 @@ static int gtp1u_send_echo_resp(struct gtp_dev *gtp, struct sk_buff *skb)
 	if (!(gtp1u->flags & GTP1_F_SEQ) || gtp1u->tid)
 		return -1;
 
+	/* Make sure we have a private writable head and enough headroom for
+	 * the new IPv4 and UDP headers as well as the larger echo response.
+	 */
+	if (skb_cow(skb, sizeof(struct iphdr) + sizeof(struct gtp_ie)))
+		return -1;
+
 	/* pull GTP and UDP headers */
 	if (!skb_pull_data(skb, sizeof(struct gtp1_header_long) +
 				sizeof(struct udphdr)))

