Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888017;
	b=1EXEG56xfJZRx3J1vC2N51Yhbl/DCI/6gspQHbr2eHMJDLLEUHljEjpMg+MtqDTwFROS
	 Lk1Fv0Mdr5MX3Miw9IfHw3vvRbIP2iMAjHzG3w1RtQunwV/ld3xow2IKmibSyYPnoLHD6
	 6F83PJ85EL8mg/NsqF4pLnNJUmh8zZMudgwKwvbNceIKge279BZmE7dreGQZl3WlUEMIQ
	 mYl1R4VuBe2sI1lIgpzcaN8cfFvtfmYZ6Oml6/f4mpfzhqwBgWj/3jhoxfiswwcIqaKgQ
	 pc75xuXV5Ca3A3pZojWRtEW5pSxz2l3V8Wyhp51EYdFkokcFzHnGZsgn+HC5hWEjObA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=adsyBDamErWniF8dq2eLqUPbTtlDhmKCtITQd278GWM=;
	b=gBXN6i8H3B19JiyOCXrcnRHv2McwTb+tJsl0qYRU7rvIz8+nglVo6UfuPpqHVLvZpIs8
	 9rvcFzugKvgUm2SFZ0OTT/RQS1BWxqUq3lg2pEBiZfaKr6wPlmWtd0dXDm8QgMbSrnzJR
	 hVnXUSuYyRyM7MhF7BCkrUUjHusvVyG/9Hq2judHE/HVli0fCwlxSGRuHavQSEWa2TNHo
	 DCJzXaU9OrZdBD0FecInVESJy4CB3sy0W8hH/+1iW0xKIM/lCj+mcy8nj/pQoMQ/tslXO
	 OdDz8N1hvomJYQvPEzY7R+2lcXBkkw4UWYOBvnx0C4a4shnqBpJc1hkW1Ke1eqF051w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkMlBrb8;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538CE606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 11:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkMlBrb8
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5399390f8f.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 03:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888016; x=1799492816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=adsyBDamErWniF8dq2eLqUPbTtlDhmKCtITQd278GWM=;
        b=jkMlBrb87b5b0IFEtVF/0zbJjXkMijcJwIqR5LaE5Wf0YW7GSfkKlSscv1zyI+5Z/i
         RuawblBgDu0dqpvqT2g0dMLCgJ1/bAhVVOCSs0CTagxMU7MoRsi8llHoY5QdPEfgs3PR
         LNG5W6Rm0AiSO13agwS1bHNGIFkri1mTvz7Yw59J/UQ6/ICcMIf4r1BHPAjkgWySxlz6
         DO6LSDETCDALjegEW0iQadt2VN4hgW8YxgNs1UXU4pTrGfec0ufATvBw+NpEo2Vzo2SR
         BASNNxdq57NFJ/WvRY/Fslqily3uoeo2X0rPzJdLp4B4XJQERQ8/SlWj3YUNzgrf6hmq
         loeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888016; x=1799492816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=adsyBDamErWniF8dq2eLqUPbTtlDhmKCtITQd278GWM=;
        b=CZfgcUATB87NuZDHB1lS3SX3S4dCp1QLo7I24KcmmbI+WViSgaEx4OPFfkSeA8vPI+
         Iz5VwHhokNHvdRH6WCLP1GNvDnqZF+EnpPdF2Xi9YVUnt0ONM0uCw9olluJzcd7jiB5X
         /NTw3twXty1iehept7IPLRZt+hJqyA3IGO9hU0oxMvqO46/vtSgdEsNpC47AfmxLtRU8
         8msrbnDYxyiHUIpD7VuDMpYNk4DGsjVF7gkxgQCT7iS5N+yamzRmgqyTSddp7DRTMxB6
         SL/QuzXi81OjP7Ci9+h+eEixTB7UnP0IUVP1+DtrlHdJwTKDgBgKkMRt/dk2cXD2P3cf
         yczQ==
X-Gm-Message-State: AB4q+uFwSVri0JlUv1873p80QTtLJ7+Y88hcsDQ8gfRWAGbQaBkjGOZY
	9W0tWbsbzmIOwSralyesVdNf2/H+Os0F8Ru5T61vTd+Wgo5vNLXWmX0sgpG+IQ==
X-Gm-Gg: AZFdTZchFQBXN0owT/OgK+UUf001r+x9NntnT2H4PsLsHXv4xnhUC4uuj5hEvszJ5at
	cW8eTCYaqeYORDU3wNj25fP6U7xcznu4atIsdCtw2ZSZgX5p/nd2yvCJ5HQEu2YPMuDcwQWlcjb
	Z4oMr+bAAm+TGXzZhFZ9q6JWb9ycJ/pPrq5SM6LiFegw4f5c0RiI2lvVnLqkKrwqCs892f80C6s
	A2yRD2ZHkK1wRpn5mCiNu4nHvPjFH6Zi8Oo2zmzLZliG5nhZERvZwqiU1p/aN49iPdU291JI0p6
	qXHRo3DUxGyH6sIAzP5FKuJ73XqE9SfwlzaVz6BL+NKqLr4mR3hmJaTRc2j1Ijbi94BH/Fh8SPs
	AyQWcqwT59ZL6Ps23H9AtrqwRmEamIQEztz66gUBo9Eg9dDcLBbYMAQoTQpiX35SOuzu3vmORNg
	CUnps2rQUbdOtZrt3akHsGnCr3gTiTtdcGr5Vz/nDG0WbJ4t6MEW7iQnueHq88yt2vK8fk7pM/b
	es2MAGDB3IK8MVjeSOsA+IFK8IpmcZ9by3hGRUYZaB95U/fhlWdo0YhHYyvzJGUrEg4PGEn8TmP
	T1AFJUFZSzblXjvYyUoldzQkUBxHLdQsctxp2bF941qDVkLuvqD+cTxD01ICNgYxUBtHw5e1zWn
	WOb/RpfnJbYnVGovf0WoDlQDbP9X1IILRZQyhqW6LkNd509+SAYz15Dc05pcWNNQGWDpJqopTYO
	fJtJqNcB64VSjo8yK8o59HLhdj+oF0KQ7IjU6j93iWPg==
X-Received: by 2002:a05:6000:18a7:b0:4f1:51f8:c48e with SMTP id ffacd0b85a97d-4f151f8c75cmr44711131f8f.14.1798888015481;
        Sat, 02 Jan 2027 03:06:55 -0800 (PST)
Received: from localhost ([2a0d:6fc2:4f8b:e900:7a8c:2814:6712:6d48])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4eff4c22bf5sm77118855f8f.54.2027.01.02.03.06.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 02 Jan 2027 03:06:54 -0800 (PST)
From: Rani Hod <rani.hod@gmail.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Rani Hod <rani.hod@gmail.com>
Subject: [PATCH net] net: ibm: emac: don't crash on multicast changes during close
Date: Sat,  2 Jan 2027 13:06:33 +0200
Message-ID: <20270102110632.278-2-rani.hod@gmail.com>
X-Mailer: git-send-email 2.47.3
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

emac_set_multicast_list() has a BUG_ON() for a device that isn't running.
This was safe as long as all callers held RTNL. Since v6.17, IPv6 sockets
join and leave multicast groups without it, so they can do that while
__dev_close_many() sleeps. At that point __LINK_STATE_START is already
cleared, but IFF_UP is still set, and __dev_set_rx_mode() calls the
driver.

On a WD My Book Live (APM82181) with Linux 6.18, this crashed the kernel
on reboot, when a daemon left its group while the interface went down:

  Kernel BUG at emac_set_multicast_list+0x7c/0x80
  CPU: 0 UID: 0 PID: 2378 Comm: wsdd2
  NIP emac_set_multicast_list+0x7c/0x80
  LR __dev_mc_del+0x90/0xbc
  Call Trace:
   igmp6_group_dropped+0x12c/0x290
   __ipv6_dev_mc_dec+0xb8/0x1a0
   ipv6_sock_mc_drop+0xe8/0x104

Return instead. Nothing is lost, because __dev_open() calls
dev_set_rx_mode() when the device is opened again.

The crash was reproduced in QEMU with a delay added to emac_close(), and
is gone with this patch. The My Book Live has been rebooted many times
with it without a crash.

This patch was written with the help of an AI coding assistant (Claude
Opus 5.6).

Fixes: 1767bb2d47b7 ("ipv6: mcast: Don't hold RTNL for IPV6_ADD_MEMBERSHIP and MCAST_JOIN_GROUP.")
Signed-off-by: Rani Hod <rani.hod@gmail.com>
---
 drivers/net/ethernet/ibm/emac/core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/ibm/emac/core.c b/drivers/net/ethernet/ibm/emac/core.c
index 612961ef2..1756c56a7 100644
--- a/drivers/net/ethernet/ibm/emac/core.c
+++ b/drivers/net/ethernet/ibm/emac/core.c
@@ -988,7 +988,11 @@ static void emac_set_multicast_list(struct net_device *ndev)
 
 	DBG(dev, "multicast" NL);
 
-	BUG_ON(!netif_running(dev->ndev));
+	/* IPv6 sockets can change the list without RTNL while the device is
+	 * being closed. __dev_open() programs it again.
+	 */
+	if (!netif_running(ndev))
+		return;
 
 	if (dev->no_mcast) {
 		dev->mcast_pending = 1;

base-commit: 8666f51d72f4bd0908994ab12eb4d3e011b8f480
-- 
2.47.3

