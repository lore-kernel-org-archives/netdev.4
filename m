Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416329;
	b=eWNUkhMj42LTAQewrN3ZnPfqR5eDTzm5kx0U6G+rWF32U8KsBTnaI9kBjKAcRMpd6wmU
	 mYBL/natT0QQxCot6O/pvQlOPVJkRibcZf4F6dosy3dabEAwoP9k/4c+mzvzV6pJl2hpj
	 uwK8E0irv/fRJkNbjd6rYDjBobNV4MqNAmigb6HTSn8naI/shOhyJDzV6AuPqlzKX95Uu
	 PC61f0CxeEOr5GE3JJEW5RoN4mOJ+s2kxScO824k2YXag4FfujqhWuRaYsNiqoYSw7r1S
	 lSlqQjUN+TUjbUrqa+WzpLFmQnTEmIdKE02cml/QhbNqwzfTDMn/QyUJ4VQheJZhSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416329;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=;
	b=OVys1Vl+5pj0MWjwsyFgZoXPi/k2KDb3cIRmTO7HR5J9Y517lvRzpPeUwpgtLYBvjgbR
	 HXMk0FDgl0Ff0/JBvVv/zAK0TK7edvE2wxBPNIFFYC2+kBVQdzxWnc9MrHdjfrqJuzYdH
	 HdGPcd8bu6Gu7m1CezYRz6guRiud88+4dx6nWuVI6FvD9kOreLKIMdu6UDWYkXU67AUUz
	 nwPHFeTHpYmBfDcsOTQ5i7vWQu+aujkxqWfq2dhUG/z5GnvYTn1dEiuwP3eCbrzCilXmo
	 9ZSB2b3BuIsgW3zE1vhAcGXjeC3EUJMB/RQpXdzcgrcqV4072p4AMRM3CsZO8+qaTSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=c127.dev;
	spf=pass smtp.mailfrom=c127.dev;
	dkim=pass header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=XMcBVKQa;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=lH266G2b;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A67606A685
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 20:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A67606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=c127.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=c127.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=XMcBVKQa;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=lH266G2b
DKIM-Signature: a=rsa-sha256; b=XMcBVKQaywc48AhI9TkUPXtK/WaXk/EVDgQz/onfcMx5D0tBSKMV4JQRjC0M6ZAom2izD3rLO+M1jX2auO2Zh7iKWqvaZQpYqH4xOcKzicsWjkxVemBUtufMKId/dARIN6qqxXV2Jw8czcnKZgR3Yt9TX/T7UoAFh2JXDDXJcvu3D61L5gH8sQoPMKXFiU+/R9hfSl8tEk3N8j189q4/x4/7Eql9AQ8hQmUNuW3iW7Exn7uJfLS0WqfwKxD4OVO1jEBVrwzOrm1XrE70EBRMgG0YCLRb9roChs0XKLzpJ4pfmkOch5+oaHgX/hoQWEE/Axoff2GmV/izgjtQja9HSA==; s=purelymail1; d=c127.dev; v=1; bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=lH266G2b+y3A6VTthAOLK4jU5g0ZsDnHtO595L65N0/Ah8sgGETARGwTuxc+moSzKBf+iAHnKTMXrM3gyNsdJ8aYdt38ZecdZPBmhpDNFwx1nIZ/r4m4PuBTJWf3ZZKy1X3KfL3LooE2ZUf7DrDPoPp1igKBxc8jLPgXGx6TH215sFLr3aGw5b/23UOG3DnGPWQpNYjZBUeglXOMxEskFjuDY3kz67JiwQWcKuISO+3AdXkfYFLOzShsE3thdDXN/Tp1GlVIuD0IDFtoIE1L/7lua8i1bt7cGYI9k6E3jg4cORGbf+7NeTL863GG1AV34UHQXlh1td+UmyIVWS3gvg==; s=purelymail1; d=purelymail.com; v=1; bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: netdev@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1451670068;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 20:31:42 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Yao Zi <me@ziyao.cc>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Johan Alvarado <contact@c127.dev>,
	Pengfei Zhang <zhangfeionline@gmail.com>
Subject: [PATCH net-next 1/3] net: stmmac: dwmac4: do not treat TBU as a TX event
Date: Fri,  4 Dec 2026 15:31:28 -0500
Message-ID: <20261204203130.287919-2-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204203130.287919-1-contact@c127.dev>
References: <20261204203130.287919-1-contact@c127.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Commit 1103d3a5531c ("net: stmmac: dwmac4: Also use TBU interrupt to
clean TX path") made dwmac4_dma_interrupt() report TBU as TX work.
TBUE is not in the default DMA interrupt mask and only enabled bits
are cleared, so TBU stays set on every idle TX channel.

With a shared interrupt, stmmac_dma_interrupt() checks all channels.
Every interrupt then schedules TX NAPI on every idle TX channel.

Only use TI to trigger TX processing, as commit 305deb54c6c2 ("net:
stmmac: xgmac: do not treat TBU as a TX event") did for xgmac. The
author of that commit pointed out that dwmac4 has the same problem [1].

On a YT6801 forced to a single MSI, throughput, ping and interrupt rate
did not change (5 runs each).

Link: https://lore.kernel.org/netdev/20261014045607.3421104-1-zhangfeionlin=
e@gmail.com/ [1]
Signed-off-by: Johan Alvarado <contact@c127.dev>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac4_lib.c
index 02aa1a3dd1e2..55ca17233234 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c
@@ -188,8 +188,6 @@ int dwmac4_dma_interrupt(struct stmmac_priv *priv, void=
 __iomem *ioaddr,
 =09=09ret |=3D handle_tx;
 =09}
=20
-=09if (unlikely(intr_status & DMA_CHAN_STATUS_TBU))
-=09=09ret |=3D handle_tx;
 =09if (unlikely(intr_status & DMA_CHAN_STATUS_ERI))
 =09=09x->rx_early_irq++;
=20
--=20
2.56.1

