Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575208;
	b=w55HBIMSRDXM/cOI7dLo9R56v4z8aJCkeEBxwL6IWKkuxyQx3o2JuHPnYXfqhzH6mTDx
	 mc+Hfe39lDtuqyMqgrYvA5WMPgi6kKmv8x+mRTovZn0yFcVDQIRnu0mc6TRHlAqy/hJ3T
	 yPdtViQMywP3cCLPA4pz0BFfdWrO3CYipGF0IMCEjtAnvAb8p0pRkPNtVGxmQdyiAurzw
	 ZoHEG9oEtElaBeM4rmbV6swcL0nnOhsATEi51PI9COAe8PFqysgpWoQbQj1VTijQuv+DW
	 TumVM9AXsqifZvU+30tn/ZrSnh0LLzBoDG/lujC4QkbNCcUnA3hxuWzC3OLRpYEMilQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575208;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LHEd2KPGCPWhr39anRImAv+cR9QPq/45boPOMpypeBk=;
	b=JtXrIBVvlBPV006YxSs/ccAp2tniRTkM3HGJa6BrVXyvGKGOsCNdMNe7l6mjC5biOCvl
	 wyqk+6y3d6NjTnDU1GS6rM9UuCUMRUm2bdTgWaC8PEyquJK2J/ZqNDkDGA/gJy8ptntuU
	 JQWMu3QgJxY+O+vblOEXVrZVEh4WI3AAgiLA8827irvd2IcfOr/ag5UiukPx8++5O6PnE
	 aqLaJwOSK0KJ8IXMe6Uc22pXt3/H1FqOp4aBYIIzf08cXgZtEygibA0Nq+0ht5TNgrqcF
	 qOYEBJ2U5YC9GqBsfkfjjtPTSSeAJxR4dyF4htCydeQMk7hXCczvUCqbJC4WCQyDWSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=N+PM8NlC;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5CA40606A68F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CA40606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=N+PM8NlC
Received: from kero.packetmixer.de (p200300fa272fff8092F7Dfc00a5aa0eB.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 85CC0FA12A;
	Sun, 06 Dec 2026 17:40:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575200;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LHEd2KPGCPWhr39anRImAv+cR9QPq/45boPOMpypeBk=;
	b=N+PM8NlCdu9/mG8NwaOyW6hr5tx03s/w6SPHrJV85fw+wiYurHVQDUTQG7STaG7NZ5QCmc
	oQFVdMkRXP1wsVBa6CSisDYHbIBwUV2EvxKsbFz3FLHM6onlLerd/k4Dxpu7Io2vrDspwJ
	GsTbPZ5UUZm1qR+SCv0oBBZJrrZWNBsQUgdN1NxQog3fdsg56VcfdK5pYOkJ8QRFv1mlqA
	FVf5EFhKdd90W26UIukASEsXeDxMqXjDmyaqhUMH5WwZVb3k8GFtFoRGrJZfYTVJERJIah
	G9w45L9EV5aNgkIyPrtmemNF3X3VboPFhMRwKBYp35lvb0ek6+2D70tMiHotmA==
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
Subject: [PATCH net-next 06/15] batman-adv: tt: limit response for other node to single TVLV size
Date: Sun,  6 Dec 2026 17:39:45 +0100
Message-ID: <20261206163954.1957972-7-sw@simonwunderlich.de>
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

batadv_send_other_tt_response() answers a TT request on behalf of another
originator. It only checks the unicast TVLV header and the TT TVLV against
packet_size_max. The check has two problems:

* The TVLV header (struct batadv_tvlv_hdr) is not counted. The response
  can be 4 bytes larger than packet_size_max.

* The tvlv_len of the unicast TVLV packet covers the TVLV header and the
  TT TVLV. It is only 16 bit wide. A larger packet_size_max allows a
  response which doesn't fit. batadv_tvlv_unicast_send() then sends it
  with a truncated tvlv_len.

The size of the global table of another originator is not limited by the
reservation of the local table. The response must therefore be checked
before it is sent.

Count the TVLV header and use the limit which is already used for the local
table. The helper is no longer specific to the local table and is renamed
to batadv_tt_transmit_size_max().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030135105.2555887-1-sw%40simonwunderlich.de?part=14
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index e69f8876ef7d..b6749fed3a16 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -272,17 +272,16 @@ static int batadv_tt_local_transmit_size(unsigned int num_vlan,
 }
 
 /**
- * batadv_tt_local_transmit_size_max() - get the maximum size of a full local table
- *  response
+ * batadv_tt_transmit_size_max() - get the maximum size of a TT response
  * @bat_priv: the bat priv with all the mesh interface information
  *
- * The full table response is sent as a single unicast TVLV packet. Its
- * tvlv_len, which covers the TVLV header and the TT TVLV, is only 16 bit wide.
- * This limits the response size even when packet_size_max is larger.
+ * The TT response is sent as a single unicast TVLV packet. Its tvlv_len, which
+ * covers the TVLV header and the TT TVLV, is only 16 bit wide. This limits the
+ * response size even when packet_size_max is larger.
  *
- * Return: maximum size of a full local table response in bytes
+ * Return: maximum size of a TT response in bytes
  */
-static int batadv_tt_local_transmit_size_max(struct batadv_priv *bat_priv)
+static int batadv_tt_transmit_size_max(struct batadv_priv *bat_priv)
 {
 	int tvlv_size_max = sizeof(struct batadv_unicast_tvlv_packet) + U16_MAX;
 	int packet_size_max = READ_ONCE(bat_priv->packet_size_max);
@@ -314,7 +313,7 @@ static int batadv_tt_local_transmit_size_max(struct batadv_priv *bat_priv)
 static bool batadv_tt_local_reserve(struct batadv_priv *bat_priv, u16 num_vlan,
 				    u16 num_entries, int *table_size)
 {
-	int size_max = batadv_tt_local_transmit_size_max(bat_priv);
+	int size_max = batadv_tt_transmit_size_max(bat_priv);
 	unsigned int entries;
 	unsigned int vlans;
 
@@ -366,7 +365,7 @@ static bool batadv_tt_local_reserve_entry(struct batadv_priv *bat_priv,
 	net_ratelimited_function(batadv_info, bat_priv->mesh_iface,
 				 "Local translation table size (%i) exceeds maximum table response size (%i); Ignoring new local tt entry: %pM\n",
 				 table_size,
-				 batadv_tt_local_transmit_size_max(bat_priv),
+				 batadv_tt_transmit_size_max(bat_priv),
 				 addr);
 
 	return false;
@@ -402,7 +401,7 @@ bool batadv_tt_local_reserve_vlan(struct batadv_priv *bat_priv,
 	net_ratelimited_function(batadv_info, bat_priv->mesh_iface,
 				 "Local translation table size (%i) exceeds maximum table response size (%i); Ignoring new VLAN: %d\n",
 				 table_size,
-				 batadv_tt_local_transmit_size_max(bat_priv),
+				 batadv_tt_transmit_size_max(bat_priv),
 				 batadv_print_vid(vid));
 
 	return false;
@@ -4053,8 +4052,10 @@ static bool batadv_send_other_tt_response(struct batadv_priv *bat_priv,
 	}
 
 	/* Don't send the response, if larger than fragmented packet. */
-	tt_len = sizeof(struct batadv_unicast_tvlv_packet) + tvlv_len;
-	if (tt_len > READ_ONCE(bat_priv->packet_size_max)) {
+	tt_len = sizeof(struct batadv_unicast_tvlv_packet);
+	tt_len += sizeof(struct batadv_tvlv_hdr);
+	tt_len += tvlv_len;
+	if (tt_len > batadv_tt_transmit_size_max(bat_priv)) {
 		net_ratelimited_function(batadv_info, bat_priv->mesh_iface,
 					 "Ignoring TT_REQUEST from %pM; Response size exceeds max packet size.\n",
 					 res_dst_orig_node->orig);
@@ -5132,7 +5133,7 @@ void batadv_tt_local_resize_to_mtu(struct net_device *mesh_iface)
 	int table_size;
 	int size_max;
 
-	size_max = batadv_tt_local_transmit_size_max(bat_priv);
+	size_max = batadv_tt_transmit_size_max(bat_priv);
 
 	spin_lock_bh(&bat_priv->tt.commit_lock);
 
-- 
2.47.3

