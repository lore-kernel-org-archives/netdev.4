Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575208;
	b=dn8+64aTif+QWhZUXPJJkxA8/2RqVLWxjd1GBiVpAq7pLKWYBMjKOzLjxIRDWM8gOhPs
	 MhgEF+yTeWDAQxkost7b3pkCwkJDuD6v6U5wcHnOWsh/T9ubtdYF75ku4UiaPi7mRyXof
	 LmtItLgFGK7uiJmev2Gy07LTRoklu2+ZeRDExaCJNBNZAA9n4F79RwTJQc1Bof6KQxKD8
	 oFU/H+bS8REo0Aaross3JB41V+kqQZsc3ZtG3EIFlW9gk4iawa3Aia6ib14jiGUE1Nkh3
	 dpVpR/xkrwicjlyjuur9E1IPEGg38DyCwk9dy66GNKRx2CeDv5InulSyF0YlPCj5phw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575208;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DsBId3V/+Pj2kfGv/BchrIl3Qhet3AYcIW9FQQfjXVI=;
	b=yu1TFHjcx456rK/w8E/f39RagzJaWnyUJfCK0Lk/i1HM5ONaMzGoUdk0B8i3iDWa0xCU
	 8mzm/8BBEZ4kU5AZBKRJWvLmGyQykfqGQHDpQkJ5ReUoFB1BNm+S0cz97KkxtuQFv973H
	 0b/2HMEwSJix7eSKctrbeOzDU/e8Or8ZWx2A0Oy8Rui7eu5DgwqdmgczRqmWRFObxVXpf
	 lhqj3j6Uk9CKa8OcjLTaS/MsIq+qFmqzPfYzULYrUqBd50Cs9eu8OV6UusvGCBF8Yqmdo
	 W1S2CurLRzIKzOhJV44GOW+R7Z0qU7rl40IMCLq91bjDkNvW6KH2l+AGdsnGTgQRBEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=NmAW498+;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 38D2E606A69E
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D2E606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=NmAW498+
Received: from kero.packetmixer.de (p200300fA272FFF8092F7DFc00a5AA0EB.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id E6B06FA2F0;
	Sun, 06 Dec 2026 17:40:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DsBId3V/+Pj2kfGv/BchrIl3Qhet3AYcIW9FQQfjXVI=;
	b=NmAW498+j7g+GOL95o9o+NPLfUmeo9zLOq/5ID1LMjrR+sQFIOHE5on9MhPhL6tAT4V8z1
	/nmU1FrnBGlPO58RDPk98c2WhHi1dHhRwDOvOGY4HttJROGoY3TYetK3GsGVJTEMdKlO5a
	2InE8/af+Lv+NJgZn5hWztd6P42wDPV4S04DmSpiMHtCJfnzME55ue7XsVEelUDhC0fSSX
	SXGik/8onStHIBaLaNkjV6soSqBSDzkpSU4xOYMgpoWvLIBeLMqTTkAXaWPj5tn23Ccv4+
	G4+zuaoCUonGTTPdQT7zcnvd3uEDa0VRsSE+6URsvxfLMtvqzXNKG3wGvOJ1jg==
From: Simon Wunderlich <sw@simonwunderlich.de>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	b.a.t.m.a.n@lists.open-mesh.org,
	Sven Eckelmann <sven@narfation.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Simon Wunderlich <sw@simonwunderlich.de>
Subject: [PATCH net-next 12/15] batman-adv: tt: mention purge of pending clients as concurrent removal
Date: Sun,  6 Dec 2026 17:39:51 +0100
Message-ID: <20261206163954.1957972-13-sw@simonwunderlich.de>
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

The kernel-doc of batadv_tt_local_remove_entry() only names
batadv_tt_local_commit_change() as concurrent context which can remove
the entry. But batadv_tt_local_purge_pending_clients() removes
BATADV_TT_CLIENT_PENDING entries too. It is called by
batadv_tt_local_resize_to_mtu() under the commit_lock. This lock is not
taken by batadv_tt_local_remove_entry().

Both removals are only kept away by the hash bucket list_lock and the
flags_lock of the entry. Mention batadv_tt_local_purge_pending_clients()
in the kernel-doc as well.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123171827.3294525-2-sw%40simonwunderlich.de?part=13
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 252ca1306873..e2275edaa40a 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1946,8 +1946,9 @@ batadv_tt_local_set_pending(struct batadv_priv *bat_priv,
  *
  * All checks and modifications happen under the hash bucket list_lock and the
  * flags_lock of the entry. This prevents a concurrent
- * batadv_tt_local_commit_change() from removing the entry and
- * batadv_tt_local_refresh() from modifying it after it was checked.
+ * batadv_tt_local_commit_change() or batadv_tt_local_purge_pending_clients()
+ * from removing the entry and batadv_tt_local_refresh() from modifying it after
+ * it was checked.
  */
 static void
 batadv_tt_local_remove_entry(struct batadv_priv *bat_priv,
-- 
2.47.3

