Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575208;
	b=lj0wA8dmboL/Cj078k6yNSj0ih6PodkwmeKOmyvD0PTzmeqhNhO3h+vLa/UyjFkcMX2C
	 IY+rPFAmDKjNLtyNlRhFRKDzVU5H8yBXynsjtjY+3DlvTQVCoSPcx5Ab72l1ZiS0xrBFc
	 lIxfC4WQp0zUNbouxUK71rQuFcp+dIHDh5+NIWrlVNh1CpkNwlDgligT8Lx42wV1vzwH7
	 iNCZ+U3eXzxEtuSiWvjhwLcpjiJzHEpqEQC1KUzvalhR3LGUA5xD6QmIxJne6HL9uhaz9
	 aTxWWdx3XCIbT8/9sm3J3ONjLFKmUvOJ6vEQM/oSQyPc4AMi4b6nOVMN2YJ5VejLtbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575208;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=18+tolxMO3QH58Ghi8qWWDgMAOTXevru0bvRddZAi/w=;
	b=aO5ObT4VtV3bZZCmE+86/Y8YgqAkHgk8mnuOF867vFGhpxsxbcw0KN9okzUhAqDCKrSV
	 OXeG4whPROOBVMKeqQHTaztrIaBse/Mfedfqg+klCMcJWfaa5s4+5gnnv4AqNesDv2pjl
	 hAuNod5fjxN7ok8c0ZPDQObGwN0F4ZHf19ucYZ0Z1u2QwlwCIUUWY/iQk5weoITzFU58C
	 mGC90QqbESOCMH3OjJcgOZn0LgBSd8nvOj/sCmSVObRUi5XGbbe36AtP61AV9kj+jcyG3
	 DhGI8AOlCh1yCqwtbYMoCIlPg3ptcCFGIQExXS2M0tqYdBuLscfxu3YNFtZRlLdDjjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=noLj+ewP;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 784D4606A693
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784D4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=noLj+ewP
Received: from kero.packetmixer.de (p200300Fa272FfF8092F7DFc00a5aa0Eb.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 8FDA8FA2ED;
	Sun, 06 Dec 2026 17:40:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=18+tolxMO3QH58Ghi8qWWDgMAOTXevru0bvRddZAi/w=;
	b=noLj+ewPXNSDCI4BNEXFf8MNKEVPJTInmAEyRHTW+39iZMun3Aq0ofS9WDJhoUEMvXs5JD
	wWDcZiO8NdaCgE3aKdyirvyPiaEKoybOLrgltJ9H99cKrByelMujdKmjuITt/RwcdOYum4
	5mFjfS4T6TyCy2P8aJLdNDVFJq0LWLnApSr8r5kcWJlXaCb9flb2fFwTyCF56xOiZLxE0k
	zsvXK1Tods3u8loqgH9dF1bBPk1uOMp5HPo2uqfwDV7Ec+bL/Dse2fUdVDdA6Ao6yF2hZg
	XrprPgk21sxbSPjnjZqsz/ziwWqiHJAttmaxJjbjSQbmhZafCkms5UOn6NeI7A==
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
Subject: [PATCH net-next 09/15] batman-adv: mcast: document rtr want lists in want_lists_lock
Date: Sun,  6 Dec 2026 17:39:48 +0100
Message-ID: <20261206163954.1957972-10-sw@simonwunderlich.de>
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

The kernel-doc for want_lists_lock only mentions the unsnoopables, ipv4
and ipv6 want lists. But batadv_mcast_want_rtr4_update() and
batadv_mcast_want_rtr6_update() also hold this lock when modifying
want_all_rtr4_list and want_all_rtr6_list.

Document the two additional lists protected by this lock.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261111102729.2096241-1-sw%40simonwunderlich.de?part=1
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/types.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/batman-adv/types.h b/net/batman-adv/types.h
index aa678ac8c96f..24c0ac461fe7 100644
--- a/net/batman-adv/types.h
+++ b/net/batman-adv/types.h
@@ -1344,7 +1344,8 @@ struct batadv_priv_mcast {
 
 	/**
 	 * @want_lists_lock: lock for protecting modifications to mcasts
-	 *  want_all_{unsnoopables,ipv4,ipv6}_list (traversals are rcu-locked)
+	 *  want_all_{unsnoopables,ipv4,ipv6,rtr4,rtr6}_list (traversals are
+	 *  rcu-locked)
 	 */
 	spinlock_t want_lists_lock;
 
-- 
2.47.3

