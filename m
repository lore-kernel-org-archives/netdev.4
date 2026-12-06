Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575207;
	b=GLR8MPVSHXyzauUvtkoUDSXxDTqW42cSaQesSELB4iY6VO6QpcdslABAAb9YEmM+KHF8
	 hMwig+1BUQN8hF1WUBGYraxk8ILFkFWP24eCOaU6ZfabjbBa8uHZGSeZjum6cmSVSGiXa
	 GZWlBTXxdiWcHz0QldwvbJHjzXHurAJ/tAOTIUcH73JAIB13tOH4kOKvSlXxr68MINb9L
	 Ey/HYvTLx1ZpwT0JXb3MY8Cceo1x7ioXpHZWFMzuwMnGxXIXhxzlM3PG6mK6f/mYtlg2G
	 NVaQAK0Z1/U1b9w+mz1vS9YAsxy1Ic7BajcD+cJG3YevJJhngngQrlXulesPx57xLcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575207;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bn1YXzShuVklpXbM1i4vfIQVBxk4t3ovxE1PPbv4Hz4=;
	b=kdm8NFBGxDH+32YUmyA8wkCMf+dBAtEmuOxg+ez30iwHVUyfsJTfwMNpV3KWyqw0ZL0z
	 P/SO1scXLKEZ2kmJTPcgA2I52AfjdNWUqUIyWnqdJx4IIxNXEaXm4q3jOEV8PSlOfEhIR
	 OjK0d2r2viO4BRxv8kuKoK7anOdMh4QpQr38z9+LsWRSkpibGcuFP+Rzj6rlSdQTTeNpu
	 +SIVFzaZUix9wSXimNYspi6NcFe24JafJT2b9cM+1JiTyqNnwsrZXZAbuoAq5q8ydCebg
	 LOSiabOWNJt9tWeU67MYAawo1xEYIrNyRp9iws+YM/WLIbnM7e5djErPIsmbzTqPu0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=GvCKlNFC;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5C9F9606A68D
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9F9606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=GvCKlNFC
Received: from kero.packetmixer.de (p200300fA272FFf8092F7dFC00a5Aa0Eb.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 77738FA272;
	Sun, 06 Dec 2026 17:40:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575201;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Bn1YXzShuVklpXbM1i4vfIQVBxk4t3ovxE1PPbv4Hz4=;
	b=GvCKlNFCA3e43KCCIvdJ1wolDE4XthgDzE81esifNuVjhEaJnGHI7WfNznA9h2f7jbtGdc
	VK/UTezS3yZDhoSlCO0YjPZTsmG5NLW2/DjybWx1yIH3/EmnqWu1zdM/WG2lkfxhQbkeQr
	SIDD6lFUuZJIfpe69oaQ61StYY34RnVmk/OYeeWZ859buKqbQdSFir097Sm0INcw3UNcbL
	GOwzHYBh/jWBjhQ3XsWP3FHvUhsc45nXp0vXBJNLxZNTZ1mmS6qwEkhVFQXnvLyBCmYi8c
	q8oAJ4lhOvO+kPnVPq/3+Q7mMIroFXK1PK+wjZP1oxtuZLFBHM4Q3VGoD35ngw==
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
Subject: [PATCH net-next 07/15] batman-adv: tvlv: don't send unicast TVLV with truncated length
Date: Sun,  6 Dec 2026 17:39:46 +0100
Message-ID: <20261206163954.1957972-8-sw@simonwunderlich.de>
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

The tvlv_len of a unicast TVLV packet covers the TVLV header and the TVLV
content. It is only 16 bit wide. batadv_tvlv_unicast_send() stores the sum
of both in it without a check. A content of more than 65531 bytes results
in a packet with a truncated tvlv_len.

The callers are expected to limit the content to a valid size. But a packet
which can't be parsed by the receiver must never be sent. Drop it in
batadv_tvlv_unicast_send() when a caller missed this limit.

Fixes: ef26157747d4 ("batman-adv: tvlv - basic infrastructure")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261030135105.2555887-1-sw%40simonwunderlich.de?part=14
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/tvlv.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/tvlv.c b/net/batman-adv/tvlv.c
index aa8dbaa5ef78..f6cb4c889ad7 100644
--- a/net/batman-adv/tvlv.c
+++ b/net/batman-adv/tvlv.c
@@ -729,6 +729,9 @@ void batadv_tvlv_handler_unregister(struct batadv_priv *bat_priv,
  * @version: tvlv version
  * @tvlv_value: tvlv content
  * @tvlv_value_len: tvlv content length
+ *
+ * The packet is not sent when the tvlv header and the tvlv content don't fit
+ * in the 16 bit tvlv_len of the unicast tvlv packet.
  */
 void batadv_tvlv_unicast_send(struct batadv_priv *bat_priv, const u8 *src,
 			      const u8 *dst, u8 type, u8 version,
@@ -742,12 +745,14 @@ void batadv_tvlv_unicast_send(struct batadv_priv *bat_priv, const u8 *src,
 	unsigned int tvlv_len;
 	struct sk_buff *skb;
 
+	tvlv_len = sizeof(*tvlv_hdr) + tvlv_value_len;
+	if (tvlv_len > U16_MAX)
+		return;
+
 	orig_node = batadv_orig_hash_find(bat_priv, dst);
 	if (!orig_node)
 		return;
 
-	tvlv_len = sizeof(*tvlv_hdr) + tvlv_value_len;
-
 	skb = netdev_alloc_skb_ip_align(NULL, ETH_HLEN + hdr_len + tvlv_len);
 	if (!skb)
 		goto out;
-- 
2.47.3

