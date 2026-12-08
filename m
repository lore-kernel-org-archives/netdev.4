Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751047;
	b=fRXC/MIzYrn+CegwxRE9ITvJLRvjRyXexUBHGTPJiej4fmYZny6ghBQRWf4DkM8OWxkj
	 OLA33ksqQj1t7oc3K1LM86p3lCrGsv/2tdEXiXuWiGbCu9nDJmwUT9+e5nWtdvgw8TEVe
	 u+c0U2T2B/yEmolvTg7hDci2IkRKH/aqKQbzI8DsEPM5ehXMy30Y3pQ5I8UWnpOWwq7+D
	 Wfl/eRx+IrIxRyRkMKK/qJRUxlYz6xwU0BpBzD23WeAAq/i12sGmMZjVaxqE/r/jTfUWx
	 VEfJPugdXOwZhLCPVYKQA06PIvCxN/G2V9alHke8QSjy/Apqa37WjhM32j8nAxeuKiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751047;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=;
	b=BBsPeVAEidgfKxsbCW3YVHLmyryeAIF4kc6t8Jhk/Y/GjZojLtSCP+TSupaWAHAyQSjA
	 dHVwgiCY3cMSoCIT4x6wNoWeBXWS41n+/vldmdHz4Oc27N1HFdiNsKWbxl5N3h48/bY5t
	 HVjHUS3TRhq0guitCpUdvkJvJbQRPca5owb0XFkQy3eMm9K1HpO/mvEzpG7W6UTZXghy+
	 iLjZ90LDTFYMx/PMRIOlSwo4x9Jl1NaZs7zSrZRJccHm83UrnT0zPwOWzgX7nn7kKoCgu
	 6JpQdR0brMZTvcR2cvo1iKaId5wXqH+Zz+TM2MhazSxspSMg+TvVGHM8zpSrw+oi4lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=c127.dev;
	spf=pass smtp.mailfrom=c127.dev;
	dkim=pass header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=SPYGFUod;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=g6LcWh6R;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA83C606A338
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 17:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA83C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=c127.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=c127.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=SPYGFUod;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=g6LcWh6R
DKIM-Signature: a=rsa-sha256; b=SPYGFUod4KjGMm/bc1ro6kovR8ExlXptDhoawFfptmSdyh6TK2YIkEbuUKVeOrj4IvgR8IYQWjIPaF++ll8gLnKEiakLNhcpesCtnKvIiRaZLGGAE0g5YBjwtO44RSmVivQoMXN2B6StgSdy51inw7aCERL7o3LCMIQOL91VWtOiKhMedIaaumaWKPXqrmLGnZq8ccxQfFVe72eNFfH3YXX6izCzQZM+y20SMXzNAn6hYLCCYlhsogjyXBNJa9wXCJ322BXy11BVEQaw9bPYhIfVr0UhPvqdSZ93L9NVdHZ6KkpgCk/w+vepqAcvShiFBMxU0Y8Qp87iwz4bdtZx7g==; s=purelymail1; d=c127.dev; v=1; bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=g6LcWh6R0PTA/Suj8eOY/N+AM8KGSooWq4m6UFWeqUdtxctP4RFLY1boJI/mUX/WC0hU41rDn2vl2GP8YH/BArNmbK781U1ESmVjDBdJcb82Cy7rf/W+j9EmhjGP175beUq54xqEEi2bnLdcwoy40xbOeGq1b6ZiSrUHbdX47lN7fwq8KFz+mTFjC6b83WyOGoJvTU/lrxjC6mibsWhIdYlRo+dVekCafJY8j5VYP6WzwXAAJ7rS3uIVAFCp8/y/olkf9MUqMdySBP1Cs6iWEUw182TtkexDxEcNZxjutJEEMq3n4wifr4pmBaVa2JEM8ogsWGyDGX8TMniQ7qC2eg==; s=purelymail1; d=purelymail.com; v=1; bh=KP34gLGKMZLoGMCun3evtqyeLuvBRJ3k4xGfTlsd9WE=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: netdev@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 739938292;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 17:30:17 +0000 (UTC)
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
Subject: [PATCH net-next v2 1/3] net: stmmac: dwmac4: do not treat TBU as a TX event
Date: Tue,  8 Dec 2026 12:30:09 -0500
Message-ID: <20261208173011.28240-2-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208173011.28240-1-contact@c127.dev>
References: <20261208173011.28240-1-contact@c127.dev>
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

