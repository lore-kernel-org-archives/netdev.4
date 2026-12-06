Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.38.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575208;
	b=5ktPmOoqjHdlL9K5wUgwKk63IhQl++sICy1cZbSgHHXlgSUGvZM23KPThRkHK4SAPtu4
	 0JT4DTDcf0CghDkLnwPerP7TkaE/8+uZADrkBjFJy5Kz7iFOLN7uStWXrBCk7t5vOdOQ8
	 7b47Nusgny6V+O88oHdlQg2Kn6SZ/4yVgvrDnQ6jJskYN7IYklJ41Ig7YFx2yNzh1SRWx
	 2JLwcbtXyd3srvWGJqS3OeJi8YnSTB2I6GWCmyvNJgioMWC6850s/nH7J7q4vMrXo6I9i
	 F7fNAJMYsrRrwaVMhO0VmgHN72cazrT9frZ1EDK/bfUpbm4e9k34zynJXrM/OGUUogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575208;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sOqxX0Bmq7S4NYfzI91HLGvVoZHH+aMhInPLkysMLCs=;
	b=CKF1TZhXsmmndfEBysUQjOTkk+4dCrHoojd2XYhudc/83dBOvqUNEipgS+2TSrK4N2o6
	 TxYWb9Q9+ydHJDerfp4s+Lk1VKE0HRENlzHnvID63p0n9M2VcEmdKxv6mbm4qnXJ/JuPN
	 R7QtsJYNuATEyirCt9+fR3Ccsn1QwE+v/geTYK3nF/EA+pjGiqpssFBM9aXr+UpFMfbLR
	 ajJ51jlk8E8DzDxNYRY2FxllPRXzf77JyRTlJtWm9e+q7xvWAiE6k+03jqOUs0eJ10Fko
	 kt0nUWw6L1/uKgGVhInEYIIqzm3A54EvX2AqHKHAO7DL7oiA7haHl8dohztd3KmHb3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simonwunderlich.de;
	spf=pass smtp.mailfrom=simonwunderlich.de;
	dkim=pass header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=KzE5OgA2;
	arc=none smtp.remote-ip=23.88.38.48
Received: from mail.simonwunderlich.de (mail.simonwunderlich.de [23.88.38.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5C9DA606A68C
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9DA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simonwunderlich.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=simonwunderlich.de header.i=@simonwunderlich.de header.a=rsa-sha256 header.s=09092022 header.b=KzE5OgA2
Received: from kero.packetmixer.de (p200300fA272FFf8092F7dFC00a5Aa0Eb.dip0.t-ipconnect.de [IPv6:2003:fa:272f:ff80:92f7:dfc0:a5a:a0eb])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.simonwunderlich.de (Postfix) with UTF8SMTPSA id CD089FA273;
	Sun, 06 Dec 2026 17:40:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simonwunderlich.de;
	s=09092022; t=1796575203;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sOqxX0Bmq7S4NYfzI91HLGvVoZHH+aMhInPLkysMLCs=;
	b=KzE5OgA2AfIck3bxAABCo2qQJxF6B3ONwlb1ujwKYgQ0T5tuxwGkDOePCGCUVwiqiQAyYY
	OFC2VlHMdj/wcl1Wpqdtz6lKDc+Zw+wT42gVMmJcQG6YGSXYol8NehZU+qOng33+vTzfUM
	pniaWBBGw/hTfeo0RxsZJICNeo1HoYA/9vBoAwXTNKmMaQGixD/XWL2WXnJLyxsx8je5Rn
	cK1hlYtvjLT48smb7oI48O5g93VZDo2K2arAlZgLgMDlOX/egs5AmE5K14rTAD9FP5p/lS
	KHRVaoPhpXuFs5sC1do1I7pFN0Ef1QaYqBHxOCFH/5EZAuslFd8lgukHmnN0rA==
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
Subject: [PATCH net-next 08/15] batman-adv: bat_v: don't compare throughput of neighbors by subtraction
Date: Sun,  6 Dec 2026 17:39:47 +0100
Message-ID: <20261206163954.1957972-9-sw@simonwunderlich.de>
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

batadv_v_neigh_cmp() returns the difference of two u32 throughput values as
int. A difference of more than INT_MAX changes the sign of the result:

  throughput1 = 3000000000, throughput2 = 0
  3000000000 - 0 = 3000000000 -> (int)-1294967296

The neighbor with the lower throughput is then seen as the better one by
batadv_find_best_neighbor() and batadv_transtable_best_orig().

Compare the two values instead of subtracting them. The callers only
check the sign of the result.

Fixes: 9786906022eb ("batman-adv: B.A.T.M.A.N. V - implement neighbor comparison API calls")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260831135117.574836-1-sw%40simonwunderlich.de?part=3
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Simon Wunderlich <sw@simonwunderlich.de>
---
 net/batman-adv/bat_v.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index 8de71a2c220c..c3e4b7468bec 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -499,6 +499,8 @@ static int batadv_v_neigh_cmp(struct batadv_neigh_node *neigh1,
 {
 	struct batadv_neigh_ifinfo *ifinfo1;
 	struct batadv_neigh_ifinfo *ifinfo2;
+	u32 throughput1;
+	u32 throughput2;
 	int ret = 0;
 
 	ifinfo1 = batadv_neigh_ifinfo_get(neigh1, if_outgoing1);
@@ -509,7 +511,13 @@ static int batadv_v_neigh_cmp(struct batadv_neigh_node *neigh1,
 	if (!ifinfo2)
 		goto err_ifinfo2;
 
-	ret = ifinfo1->bat_v.throughput - ifinfo2->bat_v.throughput;
+	throughput1 = ifinfo1->bat_v.throughput;
+	throughput2 = ifinfo2->bat_v.throughput;
+
+	if (throughput1 > throughput2)
+		ret = 1;
+	else if (throughput1 < throughput2)
+		ret = -1;
 
 	batadv_neigh_ifinfo_put(ifinfo2);
 err_ifinfo2:
-- 
2.47.3

