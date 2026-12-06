Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575207;
	b=jVg6dADERY6lsm+RSkeeveIAVoaxpKszKbXcMUptmshShSm3ySHgRHe3sNh2FSCM/FO+
	 isdCGtZJ64H2UrTnOfDpGysElFiiyOXdAayUWA+4YC4WtNssffz4DEd61npH/eufo32C4
	 zYIqgTJgOPVFDXlUn1J2+5TSHTmdsjsAVomzNPWETBKx4rbUjGM0T8NTUQpKzB5QVOJ9L
	 ILD0Eqj6hh1OX54gO5TRorPRSeIZVDNM/ZP3qBPQFILgmrv23AazsSShJDFLsrQG+NFDA
	 hXCZV4BaV3Vop+IA4BEshTnzqI4bRhmAYWPhCRk8MRK38DlHs9Y8Qtqkhp6wCRLf1ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575207;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3xlQt3T9TwImqixliofmJPWzpXXUsRc/nodOtyuTllg=;
	b=fe7xSTwgGWaELIRqs3ZSme5LYGMLtWHBWaLCcrxNo1Dduv2s0B6m4FFLnURRXfcYrdqY
	 0rw764+v+xkKPcM5cjXlNg+NaL6A1CnPoZ/m+yRW6v+P4drG52OVxtI9cBrfgtQjNDq/a
	 nsksBWW5Licf53klNEZOp3iwtIpXm0dKajiSl1CXGphqfslV4CLXu1zEGus7WH6HOUUgI
	 Qm78RQe0Q+cpujDAPnxIFwYo62acwuMeoFpwpR6cH4kViGK3Hz13osqGwTOZpqXtAK9q0
	 XkDyBe3S6oJO1bFi6+Nq5T3ioTAg37V6ufFZ32lKN6FP8MLg5FbjvaywJ5022uSlUAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=MKUqjr9D;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2E693606A336
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E693606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=MKUqjr9D
Received: from kero.packetmixer.de (p200300fA272fff8092F7DFC00A5aa0eb.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 01FB8FA115;
	Sun, 06 Dec 2026 17:39:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575198;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3xlQt3T9TwImqixliofmJPWzpXXUsRc/nodOtyuTllg=;
	b=MKUqjr9DVh1i7MH9Q7mJCsiISvAYTp+LD/2Be//oadmIXeAIIlCDwd+Qh69k+cVp+EE/61
	EVa8ub6dRnnfMAqtvEbj5wzNYjDeZP0G0/1Cwf0Q++zUgMVVAR63YKTaTdi9uttNsHp4Eq
	Asqd99PoV67xxcwKMQFFK+rO4kWTuwWiFsM53CArPCDlQHDP8slsl50SdyxwaBpe71No7c
	S3qWijKluAxsB/yxyz+eWRDzpIkQ+aCKvkuEAaF4+YwQvSBelyEAr3ra61FgkHuetxW1cm
	qqq45Fuj0KOF+iTflveegMBfup3+OmLjgDB+W5uP44BfE65tDrRfE9yDuEABwQ==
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
Subject: [PATCH net-next 03/15] batman-adv: tt: don't allocate for updates of queued local changes
Date: Sun,  6 Dec 2026 17:39:42 +0100
Message-ID: <20261206163954.1957972-4-sw@simonwunderlich.de>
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

__batadv_tt_local_event() allocates the new change before it searches
changes_list for an already queued change of the same client. But the
new change is only needed when no such change was found. For ADD+ADD,
DEL+DEL, DEL+ADD and ADD+DEL, only the flags of the queued change are
replaced and the just allocated change is freed again.

A failed allocation therefore also drops events which don't need any
memory. The queued change then keeps its outdated flags.

Search for the queued change first and only allocate a new one when the
client has no queued change. The update of a queued change can then no
longer fail.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123171827.3294525-2-sw%40simonwunderlich.de?part=11
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 35 +++++++++++++++---------------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 998c7f285e1d..37ccd5464dda 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -678,22 +678,14 @@ static bool __batadv_tt_local_event(struct batadv_priv *bat_priv,
 	__must_hold(&common->flags_lock)
 {
 	struct batadv_tt_change_node *tt_change_node;
+	__be16 vid = htons(common->key.vid);
 	struct batadv_tt_change_node *entry;
-	struct batadv_tt_change_node *safe;
 	bool del_op_requested;
+	bool queued = true;
 	size_t changes;
 
 	lockdep_assert_held(&common->flags_lock);
 
-	tt_change_node = kmem_cache_alloc(batadv_tt_change_cache, GFP_ATOMIC);
-	if (!tt_change_node)
-		return false;
-
-	memset(tt_change_node->change.reserved, 0,
-	       sizeof(tt_change_node->change.reserved));
-	ether_addr_copy(tt_change_node->change.addr, common->key.addr);
-	tt_change_node->change.vid = htons(common->key.vid);
-
 	del_op_requested = flags & BATADV_TT_CLIENT_DEL;
 
 	/* the ROAM flag is only meaningful for the receiver in combination
@@ -703,17 +695,14 @@ static bool __batadv_tt_local_event(struct batadv_priv *bat_priv,
 	if (!del_op_requested)
 		flags &= ~BATADV_TT_CLIENT_ROAM;
 
-	tt_change_node->change.flags = flags;
-
 	/* check for ADD+DEL, DEL+ADD, ADD+ADD or DEL+DEL events */
 	spin_lock_bh(&bat_priv->tt.changes_list_lock);
 	changes = READ_ONCE(bat_priv->tt.local_changes);
-	list_for_each_entry_safe(entry, safe, &bat_priv->tt.changes_list,
-				 list) {
+	list_for_each_entry(entry, &bat_priv->tt.changes_list, list) {
 		if (!batadv_compare_eth(entry->change.addr, common->key.addr))
 			continue;
 
-		if (entry->change.vid != tt_change_node->change.vid)
+		if (entry->change.vid != vid)
 			continue;
 
 		/* the other nodes may know the client with different
@@ -723,19 +712,31 @@ static bool __batadv_tt_local_event(struct batadv_priv *bat_priv,
 		 */
 		entry->change.flags = flags;
 
-		kmem_cache_free(batadv_tt_change_cache, tt_change_node);
 		goto update_changes;
 	}
 
+	tt_change_node = kmem_cache_alloc(batadv_tt_change_cache, GFP_ATOMIC);
+	if (!tt_change_node) {
+		queued = false;
+		goto unlock;
+	}
+
+	memset(tt_change_node->change.reserved, 0,
+	       sizeof(tt_change_node->change.reserved));
+	ether_addr_copy(tt_change_node->change.addr, common->key.addr);
+	tt_change_node->change.vid = vid;
+	tt_change_node->change.flags = flags;
+
 	/* track the change in the OGMinterval list */
 	list_add_tail(&tt_change_node->list, &bat_priv->tt.changes_list);
 	changes++;
 
 update_changes:
 	WRITE_ONCE(bat_priv->tt.local_changes, changes);
+unlock:
 	spin_unlock_bh(&bat_priv->tt.changes_list_lock);
 
-	return true;
+	return queued;
 }
 
 /**
-- 
2.47.3

