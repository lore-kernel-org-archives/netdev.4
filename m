Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141187;
	b=tw3oEKE6MaLl0CAoMFfoSroEE5RFlJrnM/6lK5w197yO9SXfaSrV3RCoJbo+bMf76Qm3
	 pYf051Pp0JsEm7/EojjdyM/K92BakTuhNxRIyLf9A0vKcQZVQRdfeO5KyzncGlE+qk56E
	 Bu7Ofpe5RZ3Wc/YOEF2TLZmCmLXXpv63hGG+hAqygYuX77zsEt368crEz7t1ySecwydOA
	 BsFD7TRiTVA62sWEFcyxcWhIk59k1b4ZyR8kaEEJto4mmSGm5lpOn0yCQ16HVHU4n3B7T
	 /sshPNOBFwezOd79TZmB1msCCgNumPqBL508E3dlEstz6jOkwYob0kDcisVmZFBDnlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xCqpOwgpTW+vf6PUhYFGla4Jau91s/28LYy5IXPGKhw=;
	b=LZfqr40tBlPnMAUaJbwQe0flZWZAnqWXvOk5BCRNJFSXUwD63qGTn3X25qe41TbdRHU7
	 OBsw1OVXkoTKUFPCbIjtXcTaC23U+w1UObKpjEuQqNvW8en3HQFg2EOKTY1zMi30Sdnfy
	 MheK362sHervdMdvC5jdiinUk9TS5fork2RKcJcgO7x2+bZW970UxfzqZfduuBkWF4NTf
	 xiBYgxdfI6oK0t7O9PelxHbEK4TOpK1zq74b2rRDxpLUfAo5tWCrubyzCbJ+bXHo4sk8q
	 gKkXcfCl0od/w9B7j9IOKumjAsM9ssPIZOfbA4YkTa07RWRKoIv7fzyPxrEl0t47mtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbAHySD5;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E433606A32F
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E433606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbAHySD5
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-389b2887035so2420014eec.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797141186; x=1797745986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCqpOwgpTW+vf6PUhYFGla4Jau91s/28LYy5IXPGKhw=;
        b=CbAHySD5EH4/k3UaRYqiW61pqlYEUzfoM5o8dntV0Ke9uhCKSQsu6w/rB92cQQSt5b
         wZtkRUf9XP3AfCk/XIzVKhlmQulArSfMmVG4iviNmgOCRXSpFaeuKUdi/5NBc42qBc5S
         XhRSqF6aDzVe87t6T5cgvG0iIaeHSuEZAPWWjyGEDE7p6dBOPjao0W/h8kklbd2WaQ9j
         jCTPYedrCpEwLUog02vzA11+riHfdIMhcWcZcVhTu7xdDNqIW3GZvJm3jlClajgqCa8y
         Lo46eDh80E83JSLB0/9GXmFS04wZHIvJSunnwyZvm8Th4Gj12JeA2lSgGoHCMD2zxkNe
         W/GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797141186; x=1797745986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCqpOwgpTW+vf6PUhYFGla4Jau91s/28LYy5IXPGKhw=;
        b=VmS3bUzFQe/2nZ4KpHlxK7IMaojKpEl9ZVLW+CVBZO/3NWuA2frI++xcD37UXZHax7
         F3ZvhvgDvcBgxPTDM2U+iXqqdZUH75nWUaJrrkys9e5EcVecDhH80nHQkprZd2MCHNmV
         ZosuNIHBITbb6N14qbjeMvSg1Dl55LqaefnmuMbzDA5He4eaTrnAhkpVobXE9g1WyxBi
         veyEFI4a8wp1LduvX5AlngX5oX0MlayAP3O+t8dnxJjQfH1lsWYHXWcCWSjP9YezSDv6
         pilMwPvoKfE0CncPv5IYf1uF4AO5I60BK3M0AbpwFLSziE7mpUk25KkX/+Q7/qRerO+z
         2Kxw==
X-Gm-Message-State: APuU4Z9lxBE9T3cKg0mHklJXJgrNUP+eYBuoUWHwPqoTEuhPJv+nOLvH
	mm5l5IOsEygM19ff+c76kh3udPGTt1PcmxM8T7o4fRBE1YwkPIjKrzxS
X-Gm-Gg: AZFdTZfi3Ep/I276SwrOylRTJFTTotH36RDMKFiL2IggVWMsZonwsAUv8m44H9GAm9z
	4sVTJvOvUVYHVpBz5ee3S4Y29iXwUKWd80aIdc4mW/vG6kPhJg3HJRATamidGEjk+f9z9dSZCaH
	/j45fly67ef79x43xtqqATfvFeH4s1MG2T24g2smDBe++AILuj77AOU+2In870s+ToRdRIq00rB
	WX3aZv9w4F07vPTeowIxYZdTQeCKBVIb8Vv+fPiW5h6zfxkKrRS7JUjbD1SA7yiDMEoQ+KlKmr1
	YW70rQcpwrOaWKv4/dwRjoQ8ES93mwcaFYrz7QvdMTh4xP1hZlbnPJGUU/RU96dMJKy34mijpPO
	dZUjzeK4weKgJcgCprnKO+Nfx+4mtiY++VDrZGC5lMWPuKVONQmNa6b2et9SvFfzj9hnxxk/3/R
	pk+gZF8/eR8lEafEKIFi6IQOWdroGIPpSpj5WeZSeoDpRq0cK202jGYoHI1K0/glDV+N83utXpF
	xUd7m94NaWmQ9av6ObbvLb58NwO+ylez8c3bYx4ntApUXn7zIMlz/ueQWuxIB0ICmPee7XT0zjY
	oNLr4Ue2lZ3t9AHBPFkgQ8M5kzDwFGV1KvzpqUsyxmSSorOAJFtpqgjAWtlAOIZFNtWaK9PQciB
	cO3WQozGMsjVmGXX9MEEjVIeB0A9s4Hx/JCISlsb97AsLPXPytL9UHGMaCRI1h/axFD3dKkjjEI
	H1F5XY+wlrdftE+jmoubr1I8qDdMR4nTxJppA/WkYcicP/eIE4dc4cQ7H7Leo=
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr3338868eec.10.1797141185970;
        Sat, 12 Dec 2026 21:53:05 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm21837777eec.15.2026.12.12.21.53.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:53:05 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jeff Garzik <jeff@garzik.org>,
	David Gibson <david@gibson.dropbear.id.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 1/2] net: ibm: emac: fix TX skb double free in emac_full_tx_reset()
Date: Sat, 12 Dec 2026 21:52:58 -0800
Message-ID: <20261213055259.3238452-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213055259.3238452-1-rosenp@gmail.com>
References: <20261213055259.3238452-1-rosenp@gmail.com>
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

emac_full_tx_reset() cleans the TX ring without the TX lock.
emac_netif_stop() only keeps MAL NAPI from polling RX for this EMAC,
mal_poll() still calls emac_poll_tx() for it. A descriptor cleaned by
emac_clean_tx_ring() has MAL_TX_CTRL_READY clear and looks completed,
so emac_poll_tx() can free the same skb a second time and both race on
tx_cnt and ack_slot.

emac_close() has the same problem when it cleans the ring after
mal_poll_del(). The next patch fixes that by making mal_poll_del() wait
for running polls.

On a Cisco Meraki MX60, each MTU change to or from a jumbo MTU does a full
TX reset. Toggling the MTU while forwarding traffic corrupted skbs within
minutes (list_del corruption in GRO). With the ring cleaned under the TX
lock it survived 10 minutes of the same test.

Fixes: 1d3bb996481e ("Device tree aware EMAC driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/ethernet/ibm/emac/core.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/ibm/emac/core.c b/drivers/net/ethernet/ibm/emac/core.c
index 1b95b4d5deff..612961ef25d8 100644
--- a/drivers/net/ethernet/ibm/emac/core.c
+++ b/drivers/net/ethernet/ibm/emac/core.c
@@ -745,8 +745,15 @@ static void emac_full_tx_reset(struct emac_instance *dev)
 
 	emac_tx_disable(dev);
 	mal_disable_tx_channel(dev->mal, dev->mal_tx_chan);
+
+	/* MAL NAPI runs emac_poll_tx() even while polling of this EMAC is
+	 * disabled. A cleaned descriptor reads as completed, so clean the
+	 * ring under the TX lock or emac_poll_tx() frees the skbs again.
+	 */
+	netif_tx_lock_bh(dev->ndev);
 	emac_clean_tx_ring(dev);
 	dev->tx_cnt = dev->tx_slot = dev->ack_slot = 0;
+	netif_tx_unlock_bh(dev->ndev);
 
 	emac_configure(dev);
 
-- 
2.56.1

