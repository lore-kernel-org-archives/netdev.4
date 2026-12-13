Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141188;
	b=gZXFU80XZpF63lcUP4oDE2CXMY8PAg9lEwzh4ZEQYQLtsEFf62TMh/ksTDI5OuLpTHsx
	 53tM8cWJUkLX3LKawfjkOx4HxTkDI/38cQF34BjIHnl/iveVZQdZc1Rs8Pzxkkp3vLHLX
	 NrvhIa7zZv6+PMMMRt5JYppjCf05l//NkFtBWGOdDsTQBLNF1iExfK73GPgynLQcf1JUY
	 DMRYbwxm0G1RGk0frkPVAK3F3Aar+3YIoBzg25JB8EOB2Lr/MiH6zdtnUyitTuKc9eTz9
	 rQZZvvE9cHLAp+0WqSe8xj7n+x88+3e3+gfeqXBWpboeEpsOnRL0cN8N0cmCtyBjw/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3cMzFRBnVLDzEUP2m3FDJWW9twZmmCTnqd7Uxta8yTE=;
	b=Jo+wpE0bcSfMXt1TABOS6Fi9fqKEnbb/lZLsnYcEE4s5X0Tuzz9tjiNtK8xj/Dw1fEJB
	 VPFT1qb5FCFaQKxkGsudqpOaRdvYcclB7Ctaf/MYg7qPJmjFQQT20rKQ3AixpibRsQPbd
	 ugiX5qAlvSiflIbio+5B8JL+kMrNcU8n9JxxqxwxONcoh1CJECrCXMkqGTI/vHMb8wv1u
	 neXmBtci5zCBpGPHytgPKddvHBc5mQgHl4caa8Kcc4YbtnEaGQJm0jGf7S2aX84ogTMf2
	 BRzPVRZaw/13seqcUMW70gFeBHz9d4DRKMVmecnrQPqsxGHiwYmXJ+QLCNWKJ93yDIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mq5WK6ti;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D81606A33C
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 05:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D81606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mq5WK6ti
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386d1859e1cso1806382eec.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 21:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797141187; x=1797745987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3cMzFRBnVLDzEUP2m3FDJWW9twZmmCTnqd7Uxta8yTE=;
        b=Mq5WK6ti1vdQv5sptpiaCS4FmNfpt1ft9Uv8Vuz8/WRJjyxpvhlu7fp5Rc86uk6HoH
         IUh9ObnxkPfGm43qhL9f1qwHMS6A61n4GYTCX2FA3J3ljntd8s6u3+N6je0/DQKlthEF
         joYwyZWPIhjYtdWTVS4RwephTOsyxy17lJHWvyPgVrwmGxavoiO08b4ewQfyjiQNvFxD
         sdDkh7f7ahberSihIxyjg0nBQRr3Qg7A4/xV/a89kxe7AERDDKAk2xv2ntGkdwFoqnHH
         XVwen7Z/qTHNmmwXpawoweN1wYM029xsQEHp2GiMRTBCuNphC5MmTtwQmho7i/QVamsh
         5PDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797141187; x=1797745987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3cMzFRBnVLDzEUP2m3FDJWW9twZmmCTnqd7Uxta8yTE=;
        b=qBzPL/ngknzKoBDhDeAP7RkZIeGRmIWtns9GshqQnbgH5lMjDd4OrpbIkGz7d8txSS
         xMwjFB3QSGkczlDoScWDnTd1w8cHLH/EV/v7GXEwx7EYA7Q/iVzhYHGUZz50wZIS9GPs
         nuvyMI5yOFGY+5HqGOhfoK2G6Cp7VA48R1MO2xtkYL4fyyVcJyDNCSX5KYqMG9Dp95MK
         6/S741oDp9hXuTxDmwWCWleBR1UaBU7eGOsZq+w1fiSX+MjgJDfq01Lwmwy4HxepXCSc
         2LsNOIlt3niOOWYdXA4UjM642f7orfeEhsEze35eK69PdV39FR77/UAP9H1wVbC5r+w4
         U79Q==
X-Gm-Message-State: AB4q+uFZhodOWfDPNyDah+TKUNuERyCYEvlnRFdlibCBAiA2XxXiJfu+
	KcF9HvKQHfhuCnY29zMdxKiq9shNl/mXc9nVVbWryvmgg4yt6RYBFzws
X-Gm-Gg: AZFdTZcDmbZ/lyS7HKJo0a/HlnlChRtD7c6WgyUEU/YuI33IOVQ1n9sB7iVKDdg8oCL
	b7Z6b+zHEapmOlmpUuzBWDPGk+ozNdo+ruh00VIo+G6I8zp4YXULUX0QEwPBtPuMHmDeHVw4az7
	nb/2DmUiY6VtmTPStXK0IOtUcZkbmt5V3zxFqd8xk2sIQwU7BxEH7WTckXrpBw0fkAR8vtFHvG1
	/hiJLmH6617W0ps3b70hgieQHXRwFqaa+RyUK9AhcQT1Q+TEJ9SQnkYe37Q8MJpjH5JyPUL6B7j
	olwsOmBR6ZbXqFfUwq0wmNV4jxs+/IZAHEtcj/p74gsmThWjQWVunKpwt/pMIpzZdJPiMCkCjmf
	T0V2EGb3JD9FHqz6M9wkUebqxoEK4eL6a4rHc1riVSO2e3aZ32FoS0Igr6a9yFAuNSgSc46gdFa
	CwWxzp6fOQbmhEC8gpsBWew3J9ZG02BNk70JphBvXKeDajbAQ4zxhA7oo0FrDlaFQw83i4shYkM
	jFXF9/BcjA/TRuOHosdnXIYo7onOolX6lVJ/SrGFCA9epzYUWNifgc791Y+JdUhvOq0PoS2QgrQ
	Ng4LlwyBgJLFGJjHgw68zZKV/3j1x3PkuokKWCgWSaboDOI0NeYe7KXpbbYBeqXQ1R2lx96IY+b
	mhk8X9bABwtQ1FQbyItbCpOIASOQ6Ef6NbkM9xkJKptc4iAp+ipDOryYT8cInkSF8/Vri958lFp
	u/MxjUSvnmYFqnoxVWnwdSXa5pRTpbYMUXd+1nFeGi0R1MAVShtvJiMU0Q7eI=
X-Received: by 2002:a05:7300:a90:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-389f46cbe14mr3380614eec.3.1797141187090;
        Sat, 12 Dec 2026 21:53:07 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm21837777eec.15.2026.12.12.21.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:53:06 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jeff Garzik <jeff@garzik.org>,
	David Gibson <david@gibson.dropbear.id.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 2/2] net: ibm: emac: mal: fix poll list races with NAPI
Date: Sat, 12 Dec 2026 21:52:59 -0800
Message-ID: <20261213055259.3238452-3-rosenp@gmail.com>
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

mal_poll() walks mal->poll_list without mal->lock, while
mal_poll_add() and mal_poll_del() modify it from emac_open() and
emac_close(). The MAL NAPI instance is shared by every EMAC on the MAL
and can be scheduled at any time by EOB interrupts or by another EMAC,
so on SMP:

- list_del() poisons the next pointer of the entry that a concurrent
  mal_poll() may be on, which it then dereferences.
- list_add_tail() can publish a new entry before its next pointer is
  set.
- emac_close() cleans the TX ring right after mal_poll_del(), while
  emac_poll_tx() for the same EMAC may still be running. A cleaned
  descriptor reads as completed, so the skb can be freed twice.

Make the poll list RCU protected and wait for running polls in
mal_poll_del(). NAPI polls run with BHs disabled, which is an RCU
read-side critical section, so once synchronize_net() returns no poll
can reach the removed commac.

Fixes: 1d3bb996481e ("Device tree aware EMAC driver")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/ethernet/ibm/emac/mal.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/ibm/emac/mal.c b/drivers/net/ethernet/ibm/emac/mal.c
index dc2154a8077b..5b0ae4a21df8 100644
--- a/drivers/net/ethernet/ibm/emac/mal.c
+++ b/drivers/net/ethernet/ibm/emac/mal.c
@@ -25,6 +25,7 @@
 #include <linux/of.h>
 #include <linux/of_irq.h>
 #include <linux/platform_device.h>
+#include <linux/rculist.h>
 
 #include "core.h"
 #include <asm/dcr-regs.h>
@@ -186,7 +187,7 @@ void mal_poll_add(struct mal_instance *mal, struct mal_commac *commac)
 	/* starts disabled */
 	set_bit(MAL_COMMAC_POLL_DISABLED, &commac->flags);
 
-	list_add_tail(&commac->poll_list, &mal->poll_list);
+	list_add_tail_rcu(&commac->poll_list, &mal->poll_list);
 
 	spin_unlock_irqrestore(&mal->lock, flags);
 }
@@ -199,9 +200,15 @@ void mal_poll_del(struct mal_instance *mal, struct mal_commac *commac)
 
 	MAL_DBG(mal, "poll_del(%p)" NL, commac);
 
-	list_del(&commac->poll_list);
+	list_del_rcu(&commac->poll_list);
 
 	spin_unlock_irqrestore(&mal->lock, flags);
+
+	/* mal_poll() walks the list without mal->lock. Wait for a poll that
+	 * may still be running for this commac, so the caller can free its
+	 * TX and RX rings.
+	 */
+	synchronize_net();
 }
 
 /* synchronized by mal_poll() */
@@ -401,28 +408,24 @@ void mal_poll_enable(struct mal_instance *mal, struct mal_commac *commac)
 static int mal_poll(struct napi_struct *napi, int budget)
 {
 	struct mal_instance *mal = container_of(napi, struct mal_instance, napi);
-	struct list_head *l;
+	struct mal_commac *mc;
 	int received = 0;
 	unsigned long flags;
 
 	MAL_DBG2(mal, "poll(%d)" NL, budget);
 
 	/* Process TX skbs */
-	list_for_each(l, &mal->poll_list) {
-		struct mal_commac *mc =
-			list_entry(l, struct mal_commac, poll_list);
+	list_for_each_entry_rcu(mc, &mal->poll_list, poll_list)
 		mc->ops->poll_tx(mc->dev);
-	}
 
 	/* Process RX skbs.
 	 *
 	 * We _might_ need something more smart here to enforce polling
 	 * fairness.
 	 */
-	list_for_each(l, &mal->poll_list) {
-		struct mal_commac *mc =
-			list_entry(l, struct mal_commac, poll_list);
+	list_for_each_entry_rcu(mc, &mal->poll_list, poll_list) {
 		int n;
+
 		if (unlikely(test_bit(MAL_COMMAC_POLL_DISABLED, &mc->flags)))
 			continue;
 		n = mc->ops->poll_rx(mc->dev, budget - received);
@@ -441,9 +444,7 @@ static int mal_poll(struct napi_struct *napi, int budget)
 	}
 
 	/* Check for "rotting" packet(s) */
-	list_for_each(l, &mal->poll_list) {
-		struct mal_commac *mc =
-			list_entry(l, struct mal_commac, poll_list);
+	list_for_each_entry_rcu(mc, &mal->poll_list, poll_list) {
 		if (unlikely(test_bit(MAL_COMMAC_POLL_DISABLED, &mc->flags)))
 			continue;
 		if (unlikely(mc->ops->peek_rx(mc->dev) ||
-- 
2.56.1

