Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190988;
	b=E5J72G2Z1CvHzJgtlmNwwjvPmebEylo9RSY1CAIQLdU1ZxxI7jPW9mp7XpOEOqh3O8AZ
	 XMRhDRissKKTIGnyeic+KsZSJahI2ggJ7WcaGhgEY+TUqh1RsAU1oenm+kJlmSAVrbJ8R
	 5uZIfpYJOemzUMppp6cjvqjqTaRGEuoeSo3lSoYwdRWDEMLER8sLlci4fNp9DF5/q27l/
	 d4CYMQxExR33k3gifVYuXPevMtTbpGZBX6Xz7IBGiClzgO9MmfSpEldQkvdRilhrvEA2V
	 Cd+PQctsZ4Y5nzT2qTkUtyf1Um/9fg9rIEnLxy0P7hsnIQJRLz9Dn9niN4sm1864klw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UaTnLYoOuKVMAAqjIS1Og1rMaJc0Pmvkp5lcQPTejOc=;
	b=qQqXd+UF4dGbONoYkNpZ0CGt2+6vHTYUNJt+jZnISvg9OCRt8Vj0IlcsCaJnvn7RpnK4
	 EhqulO5s8VGwSIIwSm+vQ5Az1VJ3GvbzcwqDV2VWe66xL0U+uteTTmaJt+a+15jQlkh18
	 /0PBK8J471k1kjN+LkcxZuLnk3SrQN9D5pjch762mQBq4kog+c7lH0oqJbsaw3hyVlyab
	 dVwCyzC3UUYdbHUFneBRH4YwRK/ELcWSgHk1yfTCj1GDQ3ccoaVpEnmdGQCCrWRbloRVx
	 j0TSX/Zwn0/22cmkqkqOjKGglBsrwL19If/in8Tt9Rf3yEGD6TIsRerhjUUzmalxegA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GICiXGqZ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD538606A33B
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 19:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD538606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GICiXGqZ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-389abda70cbso3443587eec.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797190987; x=1797795787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UaTnLYoOuKVMAAqjIS1Og1rMaJc0Pmvkp5lcQPTejOc=;
        b=GICiXGqZHAZvi2jpgZtwf5odEYpPoDrdHV3wY9Rmhbe0JrPLmMq3Uv0CWoL1ZIIUy+
         wm1nh9pcMiCV0XWkC5mn9i6HuOluJnJ8aa0FugXHDvUa/Y4btXThbZcMaPGff6xGLQDN
         xe5QHwu4PCwe6idpzY/8d4+mL41T/DObp66YdykqsHBteEORIaBpfJeIsAgfAevOTllj
         fadFjbi9BJ0UCrFVAWYWCaaGJxG14MBe9E2Dt8RU3R78Ds9p7UfcmlGKtfswuukOR4E+
         LM2iQhUpsyfZbQutvGSQnfezl7ERLX61Ghu6SodowSB8cDDWH2GCw37K9pujyXV/rd9E
         BxfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190987; x=1797795787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UaTnLYoOuKVMAAqjIS1Og1rMaJc0Pmvkp5lcQPTejOc=;
        b=JATqSN0RZu2AVzM24z++ZtlM8GazN83CtSO9IV88L/2vOBlODMUNs/5VQ0UoHTTCC+
         Umu9NGxvpSWYFU+LaPG7Xl8ZV/KrFaNVYYGT5eurJXqb7UayvSUmTKDiK9PtagSNGn12
         0HgeTGoeZBgp7ra7axixTXbqSPy26sLc5GpOSwAftVWx87CRtSNQKhW/wHZ1msQHv1PE
         4NGs2B9UXmPhugLjwKsXYwDFn2wMBkowkdJb7ouQxfNyuYAbxRcIe4qiKEQr4HCeAOhq
         NhDRWb+gK8HGhRNiCpYuFBQWYYXX//51C1wj6L3u6oqkdaX67sCR+4tsGVmHFUQb6s8Y
         9PIQ==
X-Forwarded-Encrypted: i=1; AL+hErFKjYkdSZBgws2AGg71XbzEuu+vxgr7MUSujAVOMDYqLjHRN69aCvdDx49+Llotr9Dy7rvI4RM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1Tve//GRy6pTk3sWHD6UJKJZAjLah5rl5EBdCZr0VXF5apuV/
	k/n9AZcR4EVefx5oDCzt4K0AmdtdEI7iCJBCe0AvvgJNFF5E4Mj2IHe0
X-Gm-Gg: AZFdTZdQr49vAhO5f++WoJXGolM+RZ/btXyrrHBEgDYmUvkWdDir147E0a0ypF7EvxA
	Q4oQQBgH3UizimXsG4SXdJhb3+CeOGigTa2AggffKKRCFsTBWdeGbEQApPq/no4uTcD2QVBiDTd
	mVkK/diariIpnWc5Mo6G2iiDDrHMavBjhivZuoGXb8Mb5hya3Jls6Wor6aCMEpc3x2JQyqbnY0a
	KH+IZXVqA8pWU6z47/VCjNdxosbDwJEwf0Lku4oBA/b5MclYSfCL4nlVIFal8pSsbSfTEkQcQDH
	JRNDSF4Lt1rFO9RSTnfx/nhlT9rwtxzEHhpOz6OxA90wgKx2j1wnl62x0gtiQyz+Nggc+ZULQmQ
	TeJOcqUO8C07XBKTXKu6nd5KnxxTBHmITwJH2zjMIvoiaYm4VcA+RW5NY8a5F3q4XX55jkQHJFL
	cAGvoQ+QAOitVEDPSvx7ZVt6SrcDTG+CqwrSa1tRxB0AcnY48pBVupckckbc+y/tLgLZoyBAaYC
	94QZ9niP3LN0Z2ABa7bh4mQ6MIx9EvPN2Fna4s5G3IEmj0pT96M0SohXOXpBuTx4dwb7P6dNFrK
	YNk+imrBRXKPHOwJo/1J5Cuqd8X7oE2SEeGqWMR/9KalMcbiAS9LSD1of2S4MflEZZ3/+hQjM8Y
	VHwtCY9+qgd4ObibcOdQr8g==
X-Received: by 2002:a05:7300:220d:b0:387:7161:6326 with SMTP id 5a478bee46e88-389f63caeaamr6012579eec.18.1797190986759;
        Sun, 13 Dec 2026 11:43:06 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm19839283eec.12.2026.12.13.11.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:43:06 -0800 (PST)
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
Subject: [PATCH net 3/6] net: mscc: ocelot: leave the bridge of a LAG only for a port that offloads it
Date: Sun, 13 Dec 2026 11:42:58 -0800
Message-ID: <20261213194301.3216915-4-koralilgun@gmail.com>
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

When the TX type of a LAG is not hash, ocelot_port_lag_join() returns
-EOPNOTSUPP, and ocelot_netdevice_lag_join() returns 0 before
ocelot_netdevice_bridge_join(), so the port stays in the LAG in
software and its bond stays NULL. ocelot_netdevice_lag_changeupper()
also skips such a port when the LAG joins a bridge. But when the port
leaves a LAG that is a bridge port, ocelot_netdevice_lag_leave() calls
ocelot_netdevice_bridge_leave() for a bridge that the port never
joined:

- For a VLAN-unaware bridge with no ocelot port,
  ocelot_port_bridge_leave() hits WARN_ON(bridge_num < 0) in
  ocelot_vlan_unaware_pvid().
- ocelot_bridge_num_put() gets the bridge_num of the port: 0 if the
  port was in no bridge since probe, because alloc_etherdev() zeroes
  the private data, and -1 after an earlier bridge leave. If the bridge
  has number 0 and another ocelot port is in it, the test in
  ocelot_bridge_num_put() is true. The function then clears bit 0 of
  ocelot->bridges while the bridge uses it, or calls clear_bit(-1). On
  32-bit MIPS, the architecture of VSC7514, a read of the bitops source
  shows that clear_bit(-1) does an atomic write 0x1ffffffc bytes past
  ocelot->bridges.

Leave the bridge only if the bond of the port is the LAG that it
leaves. ocelot_netdevice_lag_leave() still calls ocelot_port_lag_leave()
for each port. In a nested LAG, ocelot_netdevice_lag_changeupper() of
the inner LAG sets the bond of its ocelot ports to the outer LAG, and a
port that leaves the inner LAG must still clear it. For a port with no
bond, ocelot_port_lag_leave() computes the same port IDs and masks
again.

ocelot_netdevice_pre_lag_leave() also unoffloads the LAG for such a
port. "net: mscc: ocelot: unoffload a LAG only for the ports that
offload it" adds the same test there, because that test needs the
argument order that the patch fixes.

The Fixes tag names the commit that added the bridge leave to
ocelot_netdevice_lag_leave(). That commit kept the software LAG fallback
and returned before the bridge join for it, but called the bridge leave
for each port. The two effects above come from the bridge numbers and
ocelot_vlan_unaware_pvid(), which came later with commit 54c319846086
("net: mscc: ocelot: enforce FDB isolation when VLAN-unaware").

Found by reading the source with Claude Code. Not triggered and not
reproduced. Compiled only (x86_64, W=1, sparse); no ocelot hardware.
Claude Code wrote the change and this changelog under my direction;
I reviewed both.

Fixes: 81ef35e7619a ("net: ocelot: call ocelot_netdevice_bridge_join when joining a bridged LAG")
Signed-off-by: Koral Ilgun <koral.ilgun@adtran.com>
---
 drivers/net/ethernet/mscc/ocelot_net.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/mscc/ocelot_net.c b/drivers/net/ethernet/mscc/ocelot_net.c
index 85339fafd0e1..e681a37ec9e5 100644
--- a/drivers/net/ethernet/mscc/ocelot_net.c
+++ b/drivers/net/ethernet/mscc/ocelot_net.c
@@ -1500,11 +1500,18 @@ static int ocelot_netdevice_lag_leave(struct net_device *dev,
 	struct ocelot_port_private *priv = netdev_priv(dev);
 	struct ocelot_port *ocelot_port = &priv->port;
 	struct ocelot *ocelot = ocelot_port->ocelot;
+	bool offloaded = ocelot_port->bond == bond;
 	struct net_device *bridge_dev;
 	int port = priv->port.index;
 
+	/* In a nested LAG, the bond of a port is the outer LAG, and the
+	 * port must clear it too when it leaves the inner LAG.
+	 */
 	ocelot_port_lag_leave(ocelot, port, bond);
 
+	if (!offloaded)
+		return 0;
+
 	bridge_dev = netdev_master_upper_dev_get(bond);
 	if (!bridge_dev || !netif_is_bridge_master(bridge_dev))
 		return 0;
-- 
2.43.0

