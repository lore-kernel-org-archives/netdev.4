Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575209;
	b=L/QDHNoWKitZq3k3/02xxfGb+HU941NFXChQRs0gIJg8HKcYUuQHHhqMkG8aNjTf3yx6
	 LnWbzzCAKPJR1KNtlzXOjrFVDWzxZza3JGceB8644xFfYk4FHduiQtxZ9+5VRO8gitOjB
	 WXUgugfYo8M6GajTjUVnrbF1ALKt4SuLeXdyVtrbW/xnZxBAT5RijTH+cN5vq3cf6Tasn
	 /RaE465WWZmLIDEyDM5QI5T2u9rG25gzP6mgA+bqP8Ua5Mo2Zev9s2hxaJ8tvwdOR0bXI
	 3U7zFAmJTrR2blN758EuLi3RZCjWx7eWJi+Dbv0o6AiL/LoruWsQ1e1w2alGLw6iWgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575209;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=66wEOCG50WWBsn0r82RWSbXbZoZcx1E82UJuiPyT2Rc=;
	b=TTqXMKZPij/JQQsOYSKvrTatzXJUaHjvwudyi+1nrjdEhLljAoQJ4YGvEUEwAhGDh5C6
	 +L4Nodfb6pXNUp5r9GjiyjmyLAnwOPNufmBhkNpSkquQC0Z4uxIo8zs0vr++JP+RMoG56
	 AsJPnKIAFhtHmJtZHSGRoTPx/bv7o4HAMPcouICFpb6DW0vSgN0GZ9FpSEZxx+juo/dQV
	 Nbx1GaeFtiUvrnxXTmqzCrykdPDWHI5JuUPkuvHtyTAWNYPijegqZfnv4G/cp628iJzZu
	 ApikPg3XH1Xv7NpxhjEJl0pXRxn/E2tPHupKYYlIzNmrh0dMh7fY9Xgv5Qn1yd7bfiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=ApFlihVA;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 38D0B606A69D
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D0B606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=ApFlihVA
Received: from kero.packetmixer.de (p200300fA272FFf8092F7dFC00a5Aa0Eb.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id 92539FA2EF;
	Sun, 06 Dec 2026 17:40:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=66wEOCG50WWBsn0r82RWSbXbZoZcx1E82UJuiPyT2Rc=;
	b=ApFlihVAz0BlDHB3Tu8dR0aJFlGTu+u8SFLi/t/U+s0QnSE3Kydjd4++QdUttIC6JVYS0P
	E+RH64gshJhqyFRnZhVhkERMktnxxuX8edvmVorNLqQoGUL9xXW8zqg/0xaIzUKkw6lktb
	Be+oZ67yEoNcz+2P4afNfuOZYnNGu4P1jxcSTyB16RRHLCs06b1iUXJCpk9UhA0uASCD+T
	a+JVNKyWenqBXb6y1NZIc9eIThx0smDVbefBFzkU/gR3k4UXdf45IRCaMOVaObcaT0VDoy
	Pj/UQgqu0gvZmG624mtmVKMMDzp57aA6uJQOQLQczsRUQGR1Sq0qlYOezYq+Bg==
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
Subject: [PATCH net-next 11/15] batman-adv: tt: clarify uncounted state of new local entries
Date: Sun,  6 Dec 2026 17:39:50 +0100
Message-ID: <20261206163954.1957972-12-sw@simonwunderlich.de>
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

The comment in batadv_tt_local_unhash() states that an entry with
BATADV_TT_CLIENT_NEW was never counted. But batadv_tt_local_commit_change()
can bring an already counted entry back into the BATADV_TT_CLIENT_NEW state
and uncounts it. The flag only means that the entry is currently not
counted.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123171827.3294525-2-sw%40simonwunderlich.de?part=13
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/translation-table.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/batman-adv/translation-table.c b/net/batman-adv/translation-table.c
index 8f39d21c351b..252ca1306873 100644
--- a/net/batman-adv/translation-table.c
+++ b/net/batman-adv/translation-table.c
@@ -1861,8 +1861,8 @@ static void batadv_tt_local_unhash(struct batadv_priv *bat_priv,
 	hlist_del_init_rcu(&tt_common->hash_entry);
 	atomic_inc(&hash->generation);
 
-	/* An entry which still carries BATADV_TT_CLIENT_NEW was never counted
-	 * and must not be uncounted here.
+	/* An entry which carries BATADV_TT_CLIENT_NEW is currently not counted
+	 * because its ADD was not committed yet. It must not be uncounted here.
 	 */
 	if (!(tt_common->flags & BATADV_TT_CLIENT_NEW))
 		batadv_tt_local_size_dec(bat_priv, tt_common->key.vid);
-- 
2.47.3

