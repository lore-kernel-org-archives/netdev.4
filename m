Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575208;
	b=BGE38gZ+c2MmAySW0zDXF049qh7l1gbotPQWnDdHRQYaBXeAkiQG0fPGEw+A/P6Q4Lyk
	 pde57cGi+YEss1RIf6WRfPW5ko3YZGt7Al4s9fH36rOxpJUaKAkmb3o6Ic/jUrgYVHEGd
	 jWztTVcKSXQ5ffrAp+TuTqEYIw5Owe2bUqxbXr2FsQMnS7nCWDvaQ2VCIRflJoJwOWtlF
	 KkA3meqETiBYdMLMHWahRBYX9XMjjB8LaANetqkbiinDb3+M1r+FacTI85l/stHVzpHyR
	 attf5oA3iaBT36VGeGJGCcwYWpANiz/QfLLNmTO3KQsU8SE79jqc2/3k5LptqFrH5qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575208;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d/ri5Dlt3uQD0ogxzMQ9Ynb6eck1n77X0RmeGxKMPbE=;
	b=v6R5kBfjM5D2buf3AKjQoqdiJiBfEnitkx8GP3CpYFyhyThg1iHxLvZrakw+MHxDMeom
	 1ydyMzMiZBMDQiFU3k2WfiD4iidAchGyW2yogDAkrbIkCHY/nDjYKpcZu3ZgUiV3+SvEK
	 WK0ZaDEXeaey4OQSO57/rD+/GbPNLjqAqvtV4b1mPapZDrye3rYwgO4LkS+AsxfP4/+7o
	 sBmqZ08CoPjNx2PG4XAPluVyRiE5ajV1gaTNPE7Y731XYVhVIuZzda5UqOfbm+BHtZr/s
	 tACgOCfE09tWkzCmxDo7T/GhpKJksgm/VuTe5+Vt9ToicdfmKWkonm/DCEFSyWkrgFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=jpzJ4izx;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5CA24606A68E
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CA24606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=jpzJ4izx
Received: from kero.packetmixer.de (p200300FA272Fff8092f7DFC00A5aA0eB.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 996C0FA129;
	Sun, 06 Dec 2026 17:39:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575199;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d/ri5Dlt3uQD0ogxzMQ9Ynb6eck1n77X0RmeGxKMPbE=;
	b=jpzJ4izxAMJHfs2uCHNwnSV2ykXkUh220dUcXKwRJjsQVMFtjiMM3xFdUNgq82m3VgETvu
	VrJX0lgpwLaCX1ZTiWJQ9VX0VNd2UbtHNuqng5b6dlH6N0KcmZblPnYuswR5RimommHxlt
	PhVAg/bBYikkz6CXAnUN775mEEeVJqyOFm1xKuMvjMX9Vso3u51HZcQ7I1CBPKz8PbZw+8
	kgMSdv3MFEKYKKuvk40L0xkOHqNWOW3x/hooNg8FQdOLe4oCjs5v6zLSc+I4ra2E4eQXS6
	OkKoxGJEQPiigmOjQh1451HgiLABO5Kx74yw32aj5+aa4D+bpc25of+AnJdddw==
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
Subject: [PATCH net-next 05/15] batman-adv: tt: commit sync flags of local entries with their ADD
Date: Sun,  6 Dec 2026 17:39:44 +0100
Message-ID: <20261206163954.1957972-6-sw@simonwunderlich.de>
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

batadv_tt_local_refresh() stores a changed WIFI or ISOLA flag in an already
announced local entry right away. The other nodes only learn about it when
the queued ADD is committed. But the CRC and the full table responses use
the current flags of the entry:

 CPU0 (commit)                          CPU1 (tx)
 batadv_tt_local_commit_changes_nolock()
 |-takes the queued changes
 |                                      batadv_tt_local_add()
 |                                      \-batadv_tt_local_refresh()
 |                                        |-queues ADD for next ttvn
 |                                        \-stores the new flags in
 |                                          the entry
 |-batadv_tt_local_update_crc()
 | CRC contains the new flags
 \-batadv_tt_tvlv_container_update()
   Announced changes don't contain
   the new flags

The CRC of the new ttvn doesn't match the announced changes. The other
nodes detect the mismatch and have to request the full table.

A full table response has the same problem without the race. It contains
the new flags when it is sent before the ADD is committed. But its CRC is
the one of the last commit.

Store the sync flags of the last committed ADD in the local entry. They are
updated by batadv_tt_local_commit_change() and are the only flags used for
the CRC and the full table responses. The current flags of the entry are
still used for everything else.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-36084f3a-b64c-48d0-b7ff-888c96ca5cce
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 89 +++++++++++++++++++-----------
 net/batman-adv/types.h             |  7 +++
 2 files changed, 64 insertions(+), 32 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 49e60cc0e475..e69f8876ef7d 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -965,6 +965,7 @@ batadv_tt_local_create(struct net_device *mesh_iface, const u8 *addr,
 	last_seen = jiffies;
 	WRITE_ONCE(tt_local->last_seen, last_seen);
 	tt_local->del_unqueued = false;
+	tt_local->committed_flags = 0;
 	tt_local->common.added_at = last_seen;
 	tt_local->vlan = vlan;
 	spin_lock_init(&tt_local->common.flags_lock);
@@ -3421,6 +3422,39 @@ static u32 batadv_tt_global_crc(struct batadv_priv *bat_priv,
 	return crc;
 }
 
+/**
+ * batadv_tt_local_announced() - check if local entry is announced and get its
+ *  committed sync flags
+ * @tt_common: local TT entry to check
+ * @flags: a pointer to store the committed BATADV_TT_SYNC_MASK flags to
+ *  (optional). No other flags of the entry are returned
+ *
+ * The flags of an entry can be modified at any time by
+ * batadv_tt_local_refresh(). The other nodes only learn about it when the
+ * queued ADD is committed. The CRC and the full table responses must therefore
+ * use the flags of the last committed ADD and not the current ones.
+ *
+ * Return: true if the entry is part of the announced local table, false if it
+ * is still waiting for the commit of its ADD.
+ */
+static bool batadv_tt_local_announced(struct batadv_tt_common_entry *tt_common,
+				      u8 *flags)
+{
+	struct batadv_tt_local_entry *tt_local;
+	bool announced;
+
+	tt_local = container_of(tt_common, struct batadv_tt_local_entry,
+				common);
+
+	scoped_guard(spinlock_bh, &tt_common->flags_lock) {
+		announced = !(tt_common->flags & BATADV_TT_CLIENT_NEW);
+		if (announced && flags)
+			*flags = tt_local->committed_flags;
+	}
+
+	return announced;
+}
+
 /**
  * batadv_tt_local_crc() - calculates the checksum of the local table
  * @bat_priv: the bat priv with all the mesh interface information
@@ -3448,24 +3482,18 @@ static u32 batadv_tt_local_crc(struct batadv_priv *bat_priv,
 
 		rcu_read_lock();
 		hlist_for_each_entry_rcu(tt_common, head, hash_entry) {
-			u16 tt_flags;
-
 			/* compute the CRC only for entries belonging to the
 			 * VLAN identified by vid
 			 */
 			if (tt_common->key.vid != vid)
 				continue;
 
-			tt_flags = batadv_tt_flags_get(tt_common);
-
 			/* not yet committed clients have not to be taken into
 			 * account while computing the CRC
 			 */
-			if (tt_flags & BATADV_TT_CLIENT_NEW)
+			if (!batadv_tt_local_announced(tt_common, &flags))
 				continue;
 
-			flags = tt_flags & BATADV_TT_SYNC_MASK;
-
 			/* use network order to read the VID: this ensures that
 			 * every node reads the bytes in the same order.
 			 */
@@ -3623,10 +3651,11 @@ batadv_tt_req_node_new(struct batadv_priv *bat_priv,
 }
 
 /**
- * batadv_tt_local_valid() - verify local tt entry and get flags
+ * batadv_tt_local_valid() - verify local tt entry and get committed sync flags
  * @entry_ptr: to be checked local tt entry
  * @data_ptr: not used but definition required to satisfy the callback prototype
- * @flags: a pointer to store TT flags for this client to
+ * @flags: a pointer to store the committed BATADV_TT_SYNC_MASK flags of this
+ *  client to. No other flags of the entry are returned
  *
  * Checks the validity of the given local TT entry. If it is, then the provided
  * flags pointer is updated.
@@ -3638,20 +3667,8 @@ static bool batadv_tt_local_valid(void *entry_ptr,
 				  u8 *flags)
 {
 	struct batadv_tt_common_entry *tt_common_entry = entry_ptr;
-	u16 tt_flags;
-
-	tt_flags = batadv_tt_flags_get(tt_common_entry);
-	if (tt_flags & BATADV_TT_CLIENT_NEW)
-		return false;
 
-	/* the entry is (still) announced. A ROAM flag of an entry which is
-	 * pending to be removed must not be transmitted. Otherwise, the
-	 * receiver would handle it like a roaming advertisement
-	 */
-	if (flags)
-		*flags = tt_flags & ~BATADV_TT_CLIENT_ROAM;
-
-	return true;
+	return batadv_tt_local_announced(tt_common_entry, flags);
 }
 
 /**
@@ -3695,7 +3712,8 @@ static bool batadv_tt_global_valid(void *entry_ptr,
  * @hash: hash table containing the tt entries
  * @tt_len: expected tvlv tt data buffer length in number of bytes
  * @tvlv_buff: pointer to the buffer to fill with the TT data
- * @valid_cb: function to filter tt change entries and to return TT flags
+ * @valid_cb: function to filter tt change entries and to return committed
+ *  BATADV_TT_SYNC_MASK flags of this client
  * @cb_data: data passed to the filter function as argument
  *
  * Fills the tvlv buff with the tt entries from the specified hash. If valid_cb
@@ -4663,8 +4681,9 @@ batadv_tt_local_unhash_pending(struct batadv_priv *bat_priv,
  * committed with a later ttvn.
  *
  * An ADD finishes the BATADV_TT_CLIENT_NEW state of the entry and it is counted
- * as part of the local table from now on. A DEL removes the entry which is
- * marked as BATADV_TT_CLIENT_PENDING from the local table.
+ * as part of the local table from now on. Its sync flags are stored as the
+ * ones known by the other nodes. A DEL removes the entry which is marked as
+ * BATADV_TT_CLIENT_PENDING from the local table.
  *
  * The entry is not protected by bat_priv->tt.commit_lock against a concurrent
  * refresh and removal. The client of a committed DEL can therefore be detected
@@ -4690,7 +4709,9 @@ batadv_tt_local_commit_change(struct batadv_priv *bat_priv,
 	struct batadv_tt_common_entry_key key;
 	struct hlist_head *head;
 	bool committed = false;
+	bool unhashed = false;
 	bool del_op;
+	u8 flags;
 	u32 i;
 
 	lockdep_assert_held(&bat_priv->tt.commit_lock);
@@ -4712,8 +4733,14 @@ batadv_tt_local_commit_change(struct batadv_priv *bat_priv,
 		if (!batadv_compare_tt(&tt_common->hash_entry, &key))
 			continue;
 
+		tt_local = container_of(tt_common, struct batadv_tt_local_entry,
+					common);
+
 		scoped_guard(spinlock_bh, &tt_common->flags_lock) {
 			if (!del_op) {
+				flags = change->flags & BATADV_TT_SYNC_MASK;
+				tt_local->committed_flags = flags;
+
 				/* an ADD of an already committed entry only
 				 * announces new flags or cancels its removal
 				 */
@@ -4725,14 +4752,11 @@ batadv_tt_local_commit_change(struct batadv_priv *bat_priv,
 				break;
 			}
 
-			tt_local = container_of(tt_common,
-						struct batadv_tt_local_entry,
-						common);
-			if (batadv_tt_local_unhash_pending(bat_priv, tt_local))
+			unhashed = batadv_tt_local_unhash_pending(bat_priv,
+								  tt_local);
+			if (unhashed)
 				break;
 
-			tt_local = NULL;
-
 			/* The client was detected again after its DEL was
 			 * taken. The other nodes remove it with this ttvn and
 			 * only add it again with the still queued ADD. The
@@ -4754,7 +4778,8 @@ batadv_tt_local_commit_change(struct batadv_priv *bat_priv,
 	spin_unlock_bh(list_lock);
 
 	/* drop reference of removed hash entry */
-	batadv_tt_local_entry_put(tt_local);
+	if (unhashed)
+		batadv_tt_local_entry_put(tt_local);
 }
 
 /**
diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index d443143f190b..aa678ac8c96f 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -1946,6 +1946,13 @@ struct batadv_tt_local_entry {
 	 */
 	bool del_unqueued;
 
+	/**
+	 * @committed_flags: BATADV_TT_SYNC_MASK flags of the last committed
+	 *  ADD. The other nodes know the client with these flags. Protected by
+	 *  common.flags_lock
+	 */
+	u8 committed_flags;
+
 	/** @vlan: mesh-interface vlan of the entry */
 	struct batadv_meshif_vlan *vlan;
 };
-- 
2.47.3

