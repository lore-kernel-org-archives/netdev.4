Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575206;
	b=x4eEos3Htc1c1xXXCVX6Z0M42QVdnw0cpfm/L+9POWslV3HqAlhQHHn+WLGrxHLCMAVw
	 gAdfPjVfdvx5KZC3UjYv/vPI9+loIcidZGbJ63jD6m5rxuXsiyTwiBM4HnjaljCH0ovlY
	 pvXnSg5xZGfgw1Uba/cBEOlJik90cNo2iO2hH6yxGakJsap5iLCQu5xglRVTHc/F0L32o
	 u6Ph3ORFc8d673ioPU0WBmlZBjaO0SpLwTrp4q7FUSZnR40Dq3mqNUsv9TloZbNRnrcgJ
	 Ljde8PYlA88Vjo/DGVEZeTBsIPFN1+Jx7YkaoalNTVJbnLx3G2DJ7xQGhORp+X+TIEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575206;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jedCa4LErrVCXzLJezawS4BvB02+dybAfaebETStMNk=;
	b=pwKLMDFtqnU+2eKXBaiEPiWEBKLyMua8dbBvV5cKn2lflvZV/6y1VUenrdrHOMoXWwEb
	 uPpgCKUap4nrGVJKEwmS5CXkHrWh00zhZVdyJQ5ViYg3ivzicLCl0L9Wz93haih+Os+Vu
	 WZaZRdYYnRPinUPttEgJ6uVPFFPH/tGaSRnkAUQyXuqsmeNLvijKET662/VFJVB8RhxNB
	 VElZT7AYBl8Ezr60GPhrTa45Pkh6dGCWi2M5LOnImOx5TvTXJN9lrhLVS8fdmrrh+k0bV
	 8iz+zO03pqn3B6IwwRDPvtt9rnxJmREpQjTKAgcxGoTDLvsPjeE5DZRdZnxRMr7bs4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=ps0LaeUS;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2E659606A335
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E659606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=ps0LaeUS
Received: from kero.packetmixer.de (p200300Fa272fFf8092f7DFc00a5aa0eB.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id ECB8DFA116;
	Sun, 06 Dec 2026 17:39:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575199;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jedCa4LErrVCXzLJezawS4BvB02+dybAfaebETStMNk=;
	b=ps0LaeUS5PBHDDsFGBfui93npVfFLJ4geFsZsVCNbn12oHuG50tiVSDOojNEsyiGO2IwK5
	NM+1G+LNMBKz0rFbai1MtkkV3ibaJ6BSB7dGdfG9kYD2xRiRBV3GSmIfyz+yvskfWIVV5F
	7h/BObQ1zIqnLn7HwkTA9VgxDB7MipfcEkF5LVq45nd8UXrDkBrIi04r4MERt8H+bxehIu
	T297y+oGDqNS3v6x+y3h63/IEwGp8q27rrUEeV0LKkbdMArjgPvN5ZcSNim6nt/bKjdccN
	9kp7Xhgpl8kkLDmonBm+S5uAsG3C4m/FTwDrdUxJ6aNn6QA4iKU+9wjSxfwl5A==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Sven Eckelmann <sven@narfation.org>,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net-next 04/15] batman-adv: tt: fix return value of batadv_tt_init
Date: Sun,  6 Dec 2026 17:39:43 +0100
Message-ID: <20261206163954.1957972-5-sw@simonwunderlich.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163954.1957972-1-sw@simonwunderlich.de>
References: <20261206163954.1957972-1-sw@simonwunderlich.de>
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

The kernel-doc document a return value of 0 on success - which the code
contradicts because it returns a 1 on success. This doesn't change the
overall behavior because batadv_mesh_init() only checks for negative error
values to detect problems.

Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 37ccd5464dda..49e60cc0e475 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -5342,7 +5342,7 @@ int batadv_tt_init(struct batadv_priv *bat_priv)
 	queue_delayed_work(batadv_event_workqueue, &bat_priv->tt.work,
 			   msecs_to_jiffies(BATADV_TT_WORK_PERIOD));
 
-	return 1;
+	return 0;
 }
 
 /**
-- 
2.47.3

