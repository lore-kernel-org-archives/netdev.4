Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387750;
	b=XMV4ZbczqhdeXAmDd3tLJfCUB0F3f0/r8tR/LMyCSXDHvu60OskVrhumu14+4A35tYN9
	 yAqKFak4BphQic4RLSFwyofuswariwWe1q/cmSwgxU3/pBMQg3pigkzR61f9TqxmP1eyQ
	 M1NYGaCabHKK2iZTqt+9bbHPf6/zz7NZTXpmLxKWaGs6o5KFGoIDydqj+nI52/7uH+BBg
	 RdnA54ckh+PR0Rnw3Nowajb7uLqx6ivobHrcxMhKEbWU8mf91KDtAgoCMpfG+25XwYaRG
	 76LM+T2hxQP8bOACGHXO4LiySGsfvtmQwYD/ycuu0nkm00vW899+ig2pr7l/IF89PZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387750;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer;
	bh=NRT3IunVELiHuEXBxS2zbo0lOxtlB0DS0vPbzMa4q1A=;
	b=MAEGHHaySvM3iqJL7X+tr9JnXuXZk1aAOmW7LzylLzj1EG7wT+PtS5x0p1afomrlYadT
	 bSc3VgWCRI8ovhO7ZKIRwz0fbRGiGlEn+uzMlKZ2tXPZVh795lVQMXlTtsZRAy4McmNBf
	 QHfnPGRfcaU5UPn0XnW4Ba3ONNyW3OvTy3cl4UCeCAwalkhvdeczji4rdM/qCuDlTWy0S
	 1bIB8JYexm7dGaCaC9oLGfddW0DX8VIFdpCGOFAF4sPK3nDdyidsOobVy/B6Qkoxju8U5
	 nwODaWrw+fQhBJqyJhw6L3DVtVbYRSXyRTf4J7qSRx1zBRggDRXjFD6laTsAC7ATCyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=at3MvIDb;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC139606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC139606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=at3MvIDb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796387750; x=1827923750;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=u+Keb/r8bgnygwXiR535YJad9qh6CdbtMNp2xMCxhs8=;
  b=at3MvIDbzZL36wGZjQ/1s/U356qkHUwd+OwBKSjH+8zJc65AE1uVbu/q
   QkgUN/TmbcHuXA6DOYmmcqvAcbKePtvApdTygUkGIeVfzYkfnCXr9sqV1
   6z75fLDtt+R/TOSMSmTjn4wAoKAWX5yr7U3mQAG8nMgXcVlbNu7IBKno1
   aH/ovhClfrm+e1AfSSaUkNhIqIv8NGZS0LkbIfPD6Rlq7diKq6EzfLsrb
   g5swWa9uOxjeOR5dYyUxALphFOIoj+4+Pv3wm/nyNgTltB330H0xzv7Mx
   Xg052wXAmdeeoq+l9/OXlJYNcFyJWuvMLHI8J4IY8PGT6zmcpdG+kR8Dt
   w==;
X-CSE-ConnectionGUID: ulbPJsX5QF2jfIhUjS/stg==
X-CSE-MsgGUID: wzBnb36iS0+CSK/CxUyF3w==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="298872375"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 05:35:49 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 4 Dec 2026 05:35:48 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 4 Dec 2026 05:35:46 -0700
From: Daniel Machon <daniel.machon@microchip.com>
Date: Fri, 4 Dec 2026 13:35:45 +0100
Subject: [PATCH net-next] net: sparx5/lan969x: hold mact_lock while using a
 MAC table entry
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-sparx5-mact-entry-lock-v1-1-2a438292ba56@microchip.com>
X-B4-Tracking: v=1; b=H4sIAKCzEmsC/x3MQQrCMBBG4auUWTuQpNWKVxEXIf2rgzotkyCR0
 rsbXH6L9zbKMEGmS7eR4SNZFm3wh47SI+odLFMzBRdOPrie8xqtHvkdU2FosS+/lvTkcUiD66d
 5PHtQi1fDLPU/vpKisKIWuu37D7lD/A1yAAAA
X-Change-ID: 20261203-sparx5-mact-entry-lock-74c403df781e
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Steen Hegelund
	<Steen.Hegelund@microchip.com>, <UNGLinuxDriver@microchip.com>
CC: <netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>, "Kees
 Cook" <kees+treewide@kernel.org>
X-Mailer: b4 0.14.3

sparx5_add_mact_entry() looks up or adds a software MAC table entry
under mact_lock, drops the lock, programs the hardware, and only then
sets MAC_ENT_LOCK in the entry's flags. sparx5_mact_handle_entry() also
drops the lock after its list walk, and then reads MAC_ENT_MOVED from
the entry it found.

In the first gap, the MAC table pull can reap the entry as aged,
because MAC_ENT_LOCK is not set yet. In the second, the FDB work can
delete it through sparx5_del_mact_entry(). For a host entry, whose port
is a PGID, the reap also indexes sparx5->ports[] out of bounds.

Hold mact_lock in sparx5_add_mact_entry() from the lookup until the
flags are set, and in sparx5_mact_handle_entry() until it is done with
the entry. find_mact_entry() now expects the lock to be held.

The lock is now also held while the hardware entry is written and while
the bridge is notified with SWITCHDEV_FDB_ADD_TO_BRIDGE.
sparx5_del_mact_entry() already writes the hardware, and the reap
already notifies the bridge, with the lock held. The lock is only taken
by the FDB work and the MAC table pull, neither of which is on the
datapath.

This is in preparation for LAG support, which follows in a later
series.

Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
---
This does not fix a regression, so it is targeted at net-next.
---
 .../ethernet/microchip/sparx5/sparx5_mactable.c    | 25 ++++++++++++----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c b/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
index 57c58a3544714..023039270e2ba 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
@@ -261,7 +261,8 @@ static struct sparx5_mact_entry *find_mact_entry(struct sparx5 *sparx5,
 	struct sparx5_mact_entry *mact_entry;
 	struct sparx5_mact_entry *res = NULL;
 
-	mutex_lock(&sparx5->mact_lock);
+	lockdep_assert_held(&sparx5->mact_lock);
+
 	list_for_each_entry(mact_entry, &sparx5->mact_entries, list) {
 		if (mact_entry->vid == vid &&
 		    ether_addr_equal(mac, mact_entry->mac) &&
@@ -270,7 +271,6 @@ static struct sparx5_mact_entry *find_mact_entry(struct sparx5 *sparx5,
 			break;
 		}
 	}
-	mutex_unlock(&sparx5->mact_lock);
 
 	return res;
 }
@@ -306,6 +306,7 @@ int sparx5_add_mact_entry(struct sparx5 *sparx5,
 	 * mact thread to start the frame will reach CPU and the CPU will
 	 * add the entry but without the extern_learn flag.
 	 */
+	mutex_lock(&sparx5->mact_lock);
 	mact_entry = find_mact_entry(sparx5, addr, vid, portno);
 	if (mact_entry)
 		goto update_hw;
@@ -314,12 +315,12 @@ int sparx5_add_mact_entry(struct sparx5 *sparx5,
 	 * SW is pulling again
 	 */
 	mact_entry = alloc_mact_entry(sparx5, addr, vid, portno);
-	if (!mact_entry)
-		return -ENOMEM;
+	if (!mact_entry) {
+		ret = -ENOMEM;
+		goto out;
+	}
 
-	mutex_lock(&sparx5->mact_lock);
 	list_add_tail(&mact_entry->list, &sparx5->mact_entries);
-	mutex_unlock(&sparx5->mact_lock);
 
 update_hw:
 	ret = sparx5_mact_learn(sparx5, portno, addr, vid);
@@ -331,6 +332,9 @@ int sparx5_add_mact_entry(struct sparx5 *sparx5,
 					  dev, true);
 	}
 
+out:
+	mutex_unlock(&sparx5->mact_lock);
+
 	return ret;
 }
 
@@ -394,28 +398,27 @@ static void sparx5_mact_handle_entry(struct sparx5 *sparx5,
 			break;
 		}
 	}
-	mutex_unlock(&sparx5->mact_lock);
 
 	if (found && !(mact_entry->flags & MAC_ENT_MOVED))
 		/* Present, not moved */
-		return;
+		goto out;
 
 	if (!found) {
 		/* Entry not found - now add */
 		mact_entry = alloc_mact_entry(sparx5, mac, vid, port);
 		if (!mact_entry)
-			return;
+			goto out;
 
 		mact_entry->flags |= MAC_ENT_ALIVE;
-		mutex_lock(&sparx5->mact_lock);
 		list_add_tail(&mact_entry->list, &sparx5->mact_entries);
-		mutex_unlock(&sparx5->mact_lock);
 	}
 
 	/* New or moved entry - notify bridge */
 	sparx5_fdb_call_notifiers(SWITCHDEV_FDB_ADD_TO_BRIDGE,
 				  mac, vid, sparx5->ports[port]->ndev,
 				  true);
+out:
+	mutex_unlock(&sparx5->mact_lock);
 }
 
 static void sparx5_mact_pull_work(struct work_struct *work)

---
base-commit: ffd713dc373629317dc374f71690dae61060ead0
change-id: 20261203-sparx5-mact-entry-lock-74c403df781e

Best regards,
-- 
Daniel Machon <daniel.machon@microchip.com>

