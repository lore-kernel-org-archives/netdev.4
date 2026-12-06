Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575208;
	b=l+Z7vvY8cSvKAFMiqt7KE8V4iwDyKxdVIqNw+jKctZ/8c8m/eScKEPXhOSqZzDEvWAoA
	 WQfvYa9UGP4nB4NCtgB78RuFZENeX9MnwdcTlxSCO5dO7WZp6pnsIqRIRkzTgOxwcKzRI
	 jNHG563o4EqzLVzK3XnBuh4edVJbslNDB8LcLKhdN78/q5FdRhYP97gMFTk/xwtcLqJPq
	 dRNRQCw2F8rsyN0qfsvhSVpCHVjetm8k+sJwZXTwEmAbw5AkOwQNt1enuZRiQ17DTjyLN
	 6qAUb/7iK3TFTSfZbBeX2Pj85SfhqhWZkNl81F6tmArgkjLkIc5eL3XurgmI1k32CyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575208;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hbm16xhVcVAXE60CSXEll8BQ7AIhIi6wT5AalXJdmec=;
	b=CSasv4DMKJNnKEiqvmeppfOY4cC7S2J8lGsuipQ2MZKi0l/xPPQQmVxdR7iZMoob6F5x
	 JY0XuNN08lY5GgpjIdKNSXQ39558brfPqsrmgcBtEq/u1Q3Av9JPcsXyzmjYEyn6m5uO4
	 mNz4TAtHcRkSnG0JLnb6TFeWN+tf9KaVWZoixCuWhEa04W0qp2cyT0zvbuWGB3gjYvH3L
	 0MZ39cVQqRrC4ZvfLa1a27jtc9zokgopv/Cz0nOIaw1wiZ0ZxR4mp/krVEFOlcmLhYf0W
	 qYEQQijLlHxiJF8a/H0552qXQJNuyYFoF6eMoopqdOWLZ9GZTpql+jeNPovFtLNOpWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=xzogoruY;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7846D606A324
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7846D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=xzogoruY
Received: from kero.packetmixer.de (p200300fa272FFf8092f7dfc00a5AA0Eb.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 121FAFA2EE;
	Sun, 06 Dec 2026 17:40:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hbm16xhVcVAXE60CSXEll8BQ7AIhIi6wT5AalXJdmec=;
	b=xzogoruY8vX/jeqXk+9I0LPN6e5bg6Z5m7XbYOFOnSavrf9dkCb3e/ALNd4CwCFrKvQ33+
	Xa45vtuhwaXJz8xD6D3z2VR+fFC6tvU1neXJjD6pZTfRRH92z+4ZXazrQvs7UjHRGIAS4n
	31MFkEmvEOzS+Yz9V/q8HVZDywGI284HFLX7LxvIslYeYTYlUQMjlCQAAJg6e3UHDkQcnS
	rzYf2oUFiPDXxUgGHR1RJWAccGT+KYP8F6MAGko8Yate5b99ZeG6woLnaxjih04gLR5y4+
	OpLSqtcgATIWZiUCyGM8YP9962AUQtynpUenCOwXZKNnhwdQJoU1Fm0sRVZ0uA==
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
Subject: [PATCH net-next 10/15] batman-adv: tt: sync requirements of unhash helpers for local entries
Date: Sun,  6 Dec 2026 17:39:49 +0100
Message-ID: <20261206163954.1957972-11-sw@simonwunderlich.de>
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

batadv_tt_local_unhash_pending() removes the entry via
batadv_tt_local_unhash() and therefore inherits its requirements. But its
kernel-doc only asks for the hash bucket list_lock and the flags_lock.

Sync it with the kernel-doc of batadv_tt_local_unhash(): the caller must
have checked that the entry is still part of the local table and has to
drop the reference of the hash after it released the flags_lock.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123171827.3294525-2-sw%40simonwunderlich.de?part=12
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index b6749fed3a16..8f39d21c351b 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -4644,10 +4644,10 @@ void batadv_tt_free(struct batadv_priv *bat_priv)
  * it.
  *
  * The caller must hold the hash bucket list_lock and the flags_lock of the
- * entry.
+ * entry. It must have checked that the entry is still part of the local table.
  *
  * Return: true if the entry was unhashed and the caller has to drop the
- * reference of the hash, false otherwise.
+ * reference of the hash after it released the flags_lock, false otherwise.
  */
 static bool
 batadv_tt_local_unhash_pending(struct batadv_priv *bat_priv,
-- 
2.47.3

