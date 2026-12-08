Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712629;
	b=B1qu7CmbnWneZkj+Z/qr4oM0khuEV1X7b/DeNeBdXTYcABfYDRy7IGId3UsPb/1LFX7c
	 i8M62J9+DgmwWYVykGTfLfxS5JM5J9elSO9wCX45CIe19ztWlYxaU5AuYVNH8Dg5XbEfp
	 9DagMafpucBLuswrPXljh7FjGmoHpguxoEkZ6wsOt6yD8zIe/6y82TdLVDZFyr8v8q7HM
	 xGrfMLQeIVeY2JuF4NiwQIzwkc471UmyY7e9eO8EwUAFGZ1Ld1qpkEURnVzBgxeJUIHBg
	 vKcj2LYCmqfVoqa/6035a6PcX7c6UGFwQzPELWyLb5W0PmFT/PmbjY9ErNJxUeuAzXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712629;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VKv17rKnLRnohhkwjJYku7asaklnWLNtVUsP+kthBcQ=;
	b=MCIp7/lHHiUqyhk2Wy17l6SKxcPZLoib8z9xoil5BwnvnFPFz8XsFaDbteCbrhNfl87s
	 FA1m21vFG04o354LvQT/TI+hcltuDgC2j87bxvNix5x3G0EkeNpBR8Cmv8++eQdI8LGQM
	 R7c3R7GRJaXtkoS9HN0+ThmYL9+GTSQdTC7OKgmDaCvUZ9yAuCa087tV2GOe6K/mpAhYS
	 rtOdmuaE0euqHf9tztBsLXrFZJZiSnPM32emdxnDrJaidrJOgjlikEHQP/Kbn0F0JQ86S
	 n9ZqojLLgrfk4tCtPM67/gZ1qNP0m4cdskCKCa0MTUwoTBHfqa2GJukP5SpA8qMo3rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=hsm+5tbS;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1D308606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 06:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D308606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=hsm+5tbS
Received: from kero.packetmixer.de (p200300fA270D42809a8A1462Dc104a4c.dip0.t-ipconnect.de [IPv6:2003:fa:270d:4280:9a8a:1462:dc10:4a4c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 5877AFA0B2;
	Tue, 08 Dec 2026 07:50:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796712620;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VKv17rKnLRnohhkwjJYku7asaklnWLNtVUsP+kthBcQ=;
	b=hsm+5tbSBZ5WH2uiB2sriK5e3PlHZB8IKuEzNEH/POEvSb3KpyHW/i7Tqj9HHBnkYesZ4F
	oFcc1cIPmhYSPQDE3vo/mVVlvqkRofIw2158UqhwY69TOBAJxpPq7YtKVOFyIG4sMX92md
	n0bZDTBeMv7EOO9HxPgY69X3kMpGB/YkqSf7EmWtDUw/FFBdI9UESxuvWBsRf327K54UIQ
	teq979TDmdBOD5ACxTIAOR1xJQcWa35dCXXzdDmtYBJG9+XAytVSoFu1YAMR35qV5a0Qbm
	oJYzoEjA0x2Yf0LyaIelwHx7JCLfb732umcAdTaFmDRn5pkXelsfNu/coeyTFw==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Sven Eckelmann <sven@narfation.org>,
	David Lutz <kpanic@ff3l.net>,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net 1/1] batman-adv: clear skbuff timestamp on send
Date: Tue,  8 Dec 2026 07:50:17 +0100
Message-ID: <20261208065017.2848256-2-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208065017.2848256-1-sw@simonwunderlich.de>
References: <20261208065017.2848256-1-sw@simonwunderlich.de>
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

From: Sven Eckelmann <sven@narfation.org>

When a packet is forwarded, it can contain a tstamp in CLOCK_REALTIME. But
fq's scheduler expects a the CLOCK_MONOTONIC timestamp. If the timestamp
wasn't reset, it will simply drop the packet (horizon_drops).

commit 8203e2d844d3 ("net: clear skb->tstamp in forwarding paths") already
fixed this problem for the IPv(4|6) code base. A similar approach is taken
here with the more skb_clear_tstamp() helper function.

Fixes: fb420d5d91c1 ("tcp/fq: move back to CLOCK_MONOTONIC")
Reported-by: David Lutz <kpanic@ff3l.net>
Closes: https://www.open-mesh.org/issues/489
Tested-by: David Lutz <kpanic@ff3l.net>
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/send.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/batman-adv/send.c b/net/batman-adv/send.c
index 929b6dd34c10..97d5e72a8b59 100644
--- a/net/batman-adv/send.c
+++ b/net/batman-adv/send.c
@@ -92,6 +92,7 @@ int batadv_send_skb_packet(struct sk_buff *skb,
 	skb->protocol = htons(ETH_P_BATMAN);
 
 	skb->dev = hard_iface->net_dev;
+	skb_clear_tstamp(skb);
 
 	/* dev_queue_xmit() returns a negative result on error.	 However on
 	 * congestion and traffic shaping, it drops and returns NET_XMIT_DROP
-- 
2.47.3

