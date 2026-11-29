Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957399;
	b=3k/sF76lMckAwST3ZUnWFDJXl+qYjGvOhQ0kMdqb0Eg2HTyAYAoSURudhdMZvWq/MSKW
	 NFkOKgBNKA2t8x06ewuoYXhe3kHL887l9x+GbLCBIqQwaomq2520pXFklK6EvsokcVlGA
	 //bpXFxwTKEvi1IwHfppYH+bsct5+3ALG9Puqgv4KUbKknFTQ9Z4Gs6Q8rV7G0obLkwHo
	 IyoWDTGSA4JxmfvHhgKKX5wtMnarx7FNtRL9/n9maAgVuWonEvyYa0rBE+wkuZCee47HD
	 m5VI/fkSbOKgQ7nVcwMnFLT1WTX9iuo5gWLBItbRDh0Ia5cGK9BDtMKtUELMM0J2CCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957399;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V4hAEtFh3pM3UInC8YGBEWyG3/gZXdMMNx4v59GTCKc=;
	b=CGdqb6RYsrOQ3efdbKnBk/iEdoPOQGvns2SqvnBmrP/NICCzQjcCsHMe8u2mkEE2BcXf
	 kdmBwTl4a1PXgDETtOwIQPNnvQD5qosKjPI9SdRFYFOnlIBtnyNOzeHfbZAfAIF79Pagt
	 5Q4WdLRVi2aVCEdl3FFP4ksCd6SxjE9RDlHjCeGt85wrQHxyYekF/KTFHORFkXDSHTSL/
	 tOMpP0yaB/LgjpzZNgCcrxcgT53u9SHbLGImM4M7JAfVLnwnN6ML62ImjbhOkHUtVgQq5
	 oyYIAKExoidCx21Ygv/2dW/wsVXV2SwQc6lW5URKp9sztkqzakMZkd9+KuBSEl566/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="W/zvBhlC";
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE8E606A323
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 13:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE8E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=W/zvBhlC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1795957395; x=1796216595;
	bh=V4hAEtFh3pM3UInC8YGBEWyG3/gZXdMMNx4v59GTCKc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=W/zvBhlC8+xCcmTQs5/pCxIxZXI5Pqz79XznFy9hXOviB7tby+L7zuLuZ+Yh7hT6q
	 KZ6gVAiqfoyfgaXIkxlNZk90kHOTS6Z8eARkJPTKfey7XAkU75PRLMDk1VEWrn8/OB
	 l7z0HMKF5jinvLpvvktWbSi5ybKk+VWdnCBhNtOq4f5yQ7uoElyPD88usNqRD0S4uu
	 27NBIfYGyksv7Kjy2S0jp3G2Rc1SchTSMDw6EzmdOelzvrnvVBZKIa1IwnAYgHGeQZ
	 tXzBMNqpx7HWVhu7ILZYUWHJZ/aKm7GUW9VxJj50D9Og4V5kShQl/0X/XqSmEqyPUm
	 k/kYvVh251FHg==
Date: Sun, 29 Nov 2026 13:03:09 +0000
To: miquel.raynal@bootlin.com, alex.aring@gmail.com, stefan@datenfreihafen.org
From: leegun25@proton.me
Cc: linux-wpan@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net v2 1/2] mac802154: free the skb when MLME TX is rejected
Message-ID: <179595738440.2351517.6900122072700162037@proton.me>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: cb45b2daf4e2f0724be60aca0a2d53cd5296a55a
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

>From 0fb563b521939707808b720d3e5801b3370c97f2 Mon Sep 17 00:00:00 2001
From: Lee Keon-Hyeong <leegun25@proton.me>
Date: Fri, 27 Nov 2026 11:42:37 +0900
Subject: [PATCH net v2 1/2] mac802154: free the skb when MLME TX is rejecte=
d

ieee802154_mlme_tx_locked() returns -ENETDOWN on two paths before
passing the skb to ieee802154_tx(). Its callers expect it to consume
the skb, so both paths leak it. Free the skb before returning.

I found this during an LLM-assisted review of the MLME TX error
paths. An earlier review of beacon TX also noted the leak.

The association tests exercised only successful transmissions. I did
not test either error path or run the in-tree selftests.

Link: https://lore.kernel.org/linux-wpan/179370015236.488856.90621354054915=
25675@kernel.org/
Fixes: ddd9ee7cda12 ("net: mac802154: Introduce a synchronous API for MLME =
commands")
Fixes: 4f790184139b ("net: mac802154: Add a warning in the slow path")
Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
---
 net/mac802154/tx.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/mac802154/tx.c b/net/mac802154/tx.c
index 4d13f18f6..af5003b93 100644
--- a/net/mac802154/tx.c
+++ b/net/mac802154/tx.c
@@ -147,14 +147,18 @@ int ieee802154_mlme_tx_locked(struct ieee802154_local=
 *local,
 =09ASSERT_RTNL();
=20
 =09/* Ensure the device was not stopped, otherwise error out */
-=09if (!local->open_count)
+=09if (!local->open_count) {
+=09=09kfree_skb(skb);
 =09=09return -ENETDOWN;
+=09}
=20
 =09/* Warn if the ieee802154 core thinks MLME frames can be sent while the
 =09 * net interface expects this cannot happen.
 =09 */
-=09if (WARN_ON_ONCE(!netif_running(sdata->dev)))
+=09if (WARN_ON_ONCE(!netif_running(sdata->dev))) {
+=09=09kfree_skb(skb);
 =09=09return -ENETDOWN;
+=09}
=20
 =09ieee802154_tx(local, skb);
 =09return ieee802154_sync_queue(local);
--=20
2.56.0


