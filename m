Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532378;
	b=vSLRl0iUB639p+5j84gO2zRN0/WzLMLcNaCfjmaPfz89Op6oC5J9Bf6PZy3NG65+Rp9W
	 pH+vCHK5NyuqTUNYm1YifFxdcrpDtyjw82XdS8V/+aZIPGb1VXy3OOHQtxzDv4zc4J4FA
	 +tHyf+AVwsjWCp5bBbeH5q3F52CgPRRlAjr1GCMQFC37u7WGZT7pjHB89uvoqPCDXrp/q
	 TYoTRfmVXZHcJkFHnGwitlNVbYb3d/cecflvN+p1YluzAmnBF5nGU+iCLUbcQUtARUL5J
	 8MqyopImcNGD+Q4DbYSBJ9uDg+SyYq0cuXc3TrRcVReO73szcZa3iw83Q7z4aowxPCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532378;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jy+ciRACOvShA3g2bEK9PhNYTeyjwnFAi/q6MM22kDs=;
	b=BNGNuyc/taHtquFfoFyunYIS3vemU5yZhXJ5ws9o1D+qKHXZzQ87hDH5ZaFfrw2rYMsz
	 7XThOuioajn9SQ8IFHQi0UEvZVd0znDohUYW4OzJMSOe/Xe/YackHglT8F0UAEZRfNt1l
	 iA6odkSk2V3W8i3u35IhMo1oPpVaRwOZthFqbUi0IE8nl8MCyFDTCRsaYyiBHFItVJ2Kx
	 ej8kbQpsJr19XXIr+dS3ODE4VwC2BSyfgXn/nIA7Axk5uXhsnB/go9a87mbCY+6uQvWVr
	 mB7QBXBK6XmiCt5UtfyIXYYajwRWhoPD1CaaQC0B9jSWl21p+cudOLgyKAea1KRlUYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Ll26v02J;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=bDtLE3LJ;
	arc=none smtp.remote-ip=125.209.209.46
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A40606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 04:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Ll26v02J;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=bDtLE3LJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796532368;
	bh=phsFNKfJE718j9TmxASOv/Ec93ftpN8fPk/mo3OOOOY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Ll26v02JHEAE9SEr0vFVRUwizij280hfPdABLrVFAEfTFiwOrcJ5P5TjpHNHCOw3I
	 kWRG7MFBQ1GGjef/FS3iKZUhnCB41bhXbPtt0Fzp4eZBX5bU6GNdwKAkVpOncQpQO6
	 /uO26cCzdRGM1raJk+t5ZqHxflQRQ9fPlXjKZGQxMs8wMIzlNdN8Xe0ofNz1d4y2U7
	 Qsq/WvCAL0O0ZQdnOi+mcYpmkHrw3/kdRvwpe6qLR49TyqEcaTIFyt39QIXMLfkGyh
	 Q5FBZTjPlkNbISd4rQ4wQCcJ3Z7t7X8Z3WXd9iosaXYHe8nDiAYrFZjFN91w5v3rPs
	 JHUmisTOaI4WQ==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id znwAQudYQAKAWOCxauEkcg
  for <netdev@vger.kernel.org>;
  Sun, 06 Dec 2026 04:46:08 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796532368; bh=phsFNKfJE718j9TmxASOv/Ec93ftpN8fPk/mo3OOOOY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=bDtLE3LJbcknFAdT3SEYNBErbBlgM0BQGSjM1PfIgn2UFbiccgYwRSjVcuNkNCKhu
	 7Ch/FLtTTTarKiiYeRv6kJjZKgQVwP3kxDchwLUBBbvYuLe6ZDlj7HS1T7tusBsWii
	 dwtRtgA11Rs73Aewpm5TtvqHHPCM2Mb3hle7jc57fBg3sBlaOdewc9jBy3n8UqI2pb
	 DJFJAxuQKgJnKK7g4NsTmmN3Ze7cugXkUXg1GzqlZV8nMx7lXN8jJScDk3h8fWuGVx
	 bTtmfB4h7otTbXtwp/LHLcVoLUXzo6zkaY3UqPb9ADwqo+QpdgFyGvSTKAzFUObE9A
	 BgeEvl5o7oAPQ==
X-Session-ID: bH88XbwgQsytFCdq0L0jRg
X-Works-Send-Opt: wdbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAuqjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: uXKlFAMlFqJZ+Hm/Fovl+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id bH88XbwgQsytFCdq0L0jRg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 06 Dec 2026 04:46:08 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Jiri Pirko <jiri@resnulli.us>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Yossi Kuperman <yossiku@mellanox.com>,
	Paul Blakey <paulb@mellanox.com>,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v2] macvlan: reset conntrack on broadcast delivery
Date: Sun,  6 Dec 2026 13:46:07 +0900
Message-ID: <179650126445.3819839.1650251654907234826@skku.edu>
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

macvlan_broadcast_one() forwards received broadcast and multicast
traffic to macvlan devices. Receive-side flooding passes a mode mask,
so bridge-mode receive clones take the same non-local path as private,
VEPA, and passthru clones. Only bridge-mode transmit flooding takes the
local __dev_forward_skb() path, which scrubs the skb.

The source-MAC receive path can also hand the original skb to
macvlan_broadcast_one(). In every non-local case, an unconfirmed
conntrack entry attached by tc act_ct can remain shared with another
delivery. Concurrent netfilter processing may then reallocate or free
conntrack extensions while another skb accesses them.

Reset conntrack state on every non-local broadcast delivery before
passing the skb to the macvlan device.

Fixes: b57dc7c13ea9 ("net/sched: Introduce action ct")
Reviewed-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Tested-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This issue was found by an LLM-guided test generator.
A reproducer is available on request.

Changes in v2:
- Rename the patch to cover every broadcast delivery, not only clones.
- Explain the receive mode mask, bridge transmit path, and original-skb
  source-MAC path. The code is unchanged.

Links:
- v1: https://lore.kernel.org/all/179607207068.562302.5326868635249894085@skku.edu/
- Sashiko review: https://lore.kernel.org/all/179646040307.3146.69323079833219430@kernel.org/
- Juan's source-mode v2: https://lore.kernel.org/all/20261204152345.9806-2-juanagusnicco@gmail.com/

 drivers/net/macvlan.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index 4f8416bb5169..237744d6bfc2 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -237,6 +237,7 @@ static int macvlan_broadcast_one(struct sk_buff *skb,
 	if (local)
 		return __dev_forward_skb(dev, skb);
 
+	nf_reset_ct(skb);
 	skb->dev = dev;
 	if (ether_addr_equal_64bits(eth->h_dest, dev->broadcast))
 		skb->pkt_type = PACKET_BROADCAST;
-- 
2.43.0

