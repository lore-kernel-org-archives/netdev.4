Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190990;
	b=Krm9MliFFyV1NMgX1JzP0oJDOnl++ZQovR3nusWhD/YK0j6dR6b+5bnYYePYl/jhUMDh
	 EGqP4NsQgOdleu9ISueZfWrqDb1i/++oY5J4xhYsGrcSPSNuKNdxXQ1VsFsymrtl35vPG
	 +gwyMHCGk8cQWcR3ZaWKGADmyQXjJHWJrqrmL/zVbaPou1Eu8ccl29BlHx6LWtddvO5MO
	 Jb2uTzXQa0prH8SYwxhoCZkpgkU26Va/i4Bf6NwZgflYhZlWKHdeNh3DGMWJcmO1+0Z0N
	 eAIWpa9zY/hlYUQrFUlV+QAN1ZELjeHvBDbAm+1Zk+zJXaD4+xvu/lNCMrHq1i37Sug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TURs0pbwX+fXwDaDzV7dTxLStoyRQLk86RRUyerQMT8=;
	b=pN27v+Z7WRS/J5LBnQqJFDU72s0oCqNna6FX5YRJA90WOp+nRwXZZb4cYx4cwI5gNevI
	 Wr3MSh7AsHy0e+Iq926wvIp/2ERLhUSwPfDyq222luCWyGCHqv778/4eUT0pPCWjFZV9U
	 L+aKeYRD5HDbaLJROsOq5FK9NN/MP/3CwV/Z6o9aZXagimZD3HeQskiqXAHDoSUgK/5u2
	 AHEVgwD7g4qxe8ACkbb5TvJNzJJ1LFCoDB2DeLVdTMde/Oibt7Ox1F5GNrQHAx1iGVVyz
	 rQr/M8g7O4c76Z0BSHXnRIJs9TTTQe3Nb4iG5vmiQQAtjAEo4OJ2RDdAHRb2pIl6f0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogGHPaLP;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E2D606A336
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E2D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogGHPaLP
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so5758248eec.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190989; x=1797795789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TURs0pbwX+fXwDaDzV7dTxLStoyRQLk86RRUyerQMT8=;
        b=ogGHPaLP9w5nt3FAPJf4famDVj8AmqNyYMohNXLWU3xVcs3h8u17VrEnsyH+/rdPRj
         Mq6qYz5EVe2UvnNY9KRJZIYI2IzJ4ZojRdieU6LefEgsuChz6cX4yYx/auwiMtNH1tpU
         97tney5iYmLyEC0bcheBFayWorIR40emovg5+xcSqPZYeKj7pA+VP/jXPUdBOLsRO6Lf
         Jty2+zoqKupi/WR6P7nQaf1kHA40dRpPeVEcpLE+J8VdJ9iYud9z3bc5ygalDemPf1DW
         qHb81gLPYmE+0CTvyf3e1SjTmwRJsMe+1bnjFT4dCdpXZ/evpf7WxhwO7+AAQU5nWRfL
         gb3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190989; x=1797795789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TURs0pbwX+fXwDaDzV7dTxLStoyRQLk86RRUyerQMT8=;
        b=J0ky8IRQUzLjwFFoqA22whUl2v6akW3VeKA2seSsLvmtkKElhFPVfovi9XlI8gIP3v
         LvXnmSxQ3ysjpSkT6YkZ5HDmPwotHr6xXZ2sXCIdyBeAXC6NAysQh/byoGYk5dK4Vz61
         /cV35FPKdHcEa7cD94geS174PNYCuSs2EQTrN3NBqm7LQrO4/7ZuNZJWkEF5jrxrAUEw
         tY3XZTViGFbQ5mQ4WENJcprE5YVmoEaB0vNqZvc8dpnhoMAyI2ysSGdMKTo2VI+LLSOi
         +tV8Sp/uuaVgIwN70Z7w26jgfrrUng1iz1GkGPQ9vQ016J7udK0IolECOuSPeXiRjzYP
         N8Cg==
X-Forwarded-Encrypted: i=1; AL+hErHqxh6CJ6PwuTidyxzKE1IwMZN7B1kr4lBwpYpsBceayyy/rfULdhpnQiFEs4IN55nPYst4M3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdMEed+yNKst35GwmFykKsnploMv0LG5EkTe0GCyP0UZ1xJdre
	CvipHbnrnt9YqdH8u1SX37iYzJ/nFs3bAiAUd0k0WPnrtHCUc0E2Gu6E
X-Gm-Gg: AZFdTZfRLYEjRW+W4XLvavHA5aBlDFQR57Cgfaze51X+K5Y2GI57OW2hzSpoW006bfx
	hmqYPFyw9r/hfzLbB6AOZ7/2DBPu4X0pbgQnHtFoOmR40kSmqIuqRk486caqfuzcc1X89rqS0c0
	EFOORZTrrwYR3Vc0KARV/xbeD2LOLqme5LavP95ju89k3QqGh2c1YPOIy6MnCvqogOgH3wkHnEN
	WGMBfBbWHlljWZfeyJuJ0DcRRfL3Y+BGjhFgJQRUlBlB2GzyjRe70k2O/qeJYNBj4pLQvSxBxiD
	2vxW5lS8kfVSnISFWvZjubXO5zfT0AhOVVNe8i++i4qJ9kGJF/nt2cGSjqO8nJZBWCtiQAYJATL
	13kj297XaQfJyR4aL5dbCff/OXZhq+cI9q5WQqoCaJF4OZFkJHhu/dYrQ6OXccwlCynarO1xb3J
	jwj0ukbJ8TwELxfwOKpnkLW32Ryq4dYy04CVPBQLzewqr0sUGWTgXzvl3dvUr3sViNXGrfGczEb
	ONN8iGH8bCjlf1kniyM3xMNzQ4vnI0ZJIbaWJm7l58bbTWx39t7HKS4sF06DpU1KhotgrHoiEjp
	HdAYi5hVymujPuVX0DpLPSggdWkMOg8RtkNX9wtn4ybQ3bVTRkDdGI+BjVZ2jOiPLLO2AslmeWi
	2AjsnQEn91On3HDNbhyqgiA==
X-Received: by 2002:a05:7300:7315:b0:381:c532:3d88 with SMTP id 5a478bee46e88-389fc95358emr6157190eec.23.1797190988988;
        Sun, 13 Dec 2026 11:43:08 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm19839283eec.12.2026.12.13.11.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:43:08 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: Vladimir Oltean <vladimir.oltean@nxp.com>,
	UNGLinuxDriver@microchip.com,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	netdev@vger.kernel.org,
	Koral Ilgun <koral.ilgun@adtran.com>
Subject: [PATCH net 5/6] net: mscc: ocelot: free the number of a bridge that no port uses
Date: Sun, 13 Dec 2026 11:43:00 -0800
Message-ID: <20261213194301.3216915-6-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213194301.3216915-1-koralilgun@gmail.com>
References: <20261213194301.3216915-1-koralilgun@gmail.com>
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

From: Koral Ilgun <koral.ilgun@adtran.com>

ocelot_bridge_num_put() must free the number of a bridge when no ocelot
port uses the bridge any more. It tests !ocelot_bridge_num_find(), but
ocelot_bridge_num_find() returns -1 for a bridge with no ocelot port and
the number of the bridge otherwise. So:

- When the last ocelot port leaves a bridge, the number of the bridge
  stays set. Once all bits below num_phys_ports are set,
  find_first_zero_bit() in ocelot_bridge_num_get() returns
  num_phys_ports, and each later bridge gets that same number.
- When a port leaves bridge number 0 and another ocelot port stays in
  it, the function clears bit 0, and the next new bridge also gets
  number 0.

The ports under a VLAN-unaware bridge use the pvid
VLAN_N_VID - bridge_num - 1, from ocelot_vlan_unaware_pvid(). Two
VLAN-unaware bridges with the same number share that VID, so the FDB
isolation of the commit in the Fixes tag fails between them. For a
frame in one bridge to an address that the other bridge learned, the
MAC table gives a port of the other bridge as the destination. The
forwarding mask of the ingress port does not include that port, so the
switch does not forward the frame.

Test for a negative number, as ocelot_bridge_num_get() does.

This needs three earlier patches, because each one stops a bridge leave
of a port that did not join the bridge:

- "net: mscc: ocelot: skip the lowers of a LAG that do not offload
  it". Without it, an ocelot port after a lower of another driver does
  not join the bridge with the LAG, but leaves the bridge when it leaves
  the LAG.
- "net: mscc: ocelot: walk all ports of a bridged LAG and pass on
  errors". Without it, only the first ocelot port of a LAG joins the
  bridge when the LAG joins it, and no port after an ocelot port with
  another bond joins, but each port leaves the bridge when it leaves the
  LAG.
- "net: mscc: ocelot: leave the bridge of a LAG only for a port that
  offloads it". Without it, a port in a LAG with a TX type that is not
  hash, or a port whose bond is another LAG, leaves the bridge when it
  leaves the LAG.

In each case, ocelot_bridge_num_put() gets a number that
ocelot_bridge_num_get() never gave the port for that bridge: 0 or -1,
or in a nested LAG the number of another bridge. If no ocelot port uses
the bridge, this patch then clears that bit, which another bridge can
use, or calls clear_bit(-1).

Found by reading the source with Claude Code. Not triggered and not
reproduced. Compiled only (x86_64, W=1, sparse); no ocelot hardware.
Claude Code wrote the change and this changelog under my direction;
I reviewed both.

Fixes: 54c319846086 ("net: mscc: ocelot: enforce FDB isolation when VLAN-unaware")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 0b5ee33011fe..26290b0745c9 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1373,7 +1373,7 @@ static void ocelot_bridge_num_put(struct ocelot *ocelot,
 	/* Check if the bridge is still in use, otherwise it is time
 	 * to clean it up so we can reuse this bridge_num later.
 	 */
-	if (!ocelot_bridge_num_find(ocelot, bridge_dev))
+	if (ocelot_bridge_num_find(ocelot, bridge_dev) < 0)
 		clear_bit(bridge_num, &ocelot->bridges);
 }
 
-- 
2.43.0

