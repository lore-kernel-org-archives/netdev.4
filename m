Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797916593;
	b=nzkazcZ7M/JzbiU7xnHzJQZ4fugEI59DUH2uQbwoJxMoZIZs8G0sL9bidcU8GrIZ42P+
	 DJkRhXw0CXzG9X+ZQj4yka10jQ6UGwLmHbK5YXZaXcYl8S79wc1dmPlT/tm8XxuPUzfRg
	 X9C4sIKXDplDZIhKrg/47MUENbLgRHn9uj7/2gklyMC3acrt4THSfO3imQbOKn4wydeip
	 UBr9NeGspG/W2xFio5JIK+cnHW3Yn+zOEyOmjYjjW2//lY3YKUYk39JgYIkbePtJmhSK9
	 PLDiXJFIE41/gaCQkezBuFQlBrXE7Y+gg+JN6G7lqeA1x2Lu58RDH6sGClXcL86hTSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916593;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nDDjKNetCWN3JKQYQnRgD6kqlnr1hS5LH+pZpaW/m+U=;
	b=sUBrUDffq/LkFJ8HXCVqRgSwdFRPmxC8s/Ghy/AIeXlwbkGUxutojKX9mwCHdiEPAv2n
	 Vj///zcAvv9z7S62QiQoRJkZb85JDFVEAPkWX3aChp2r7ZlLzHzRwje7nRksVj/d7gAIK
	 TSAnABKGI5NQNMhMh1G5KUXSE6b7yskvAu6OpzwqNYUvJNTKMtMB/W8M2JBDLm4dLvGjv
	 S0YO1eG9SEcojxboRu4XbPHE7Tkk1sulELd5L7Kh2jBMF64EA/BUHAK4EgvniVtCTQI6W
	 0vOvbmcOl/Boed/XOv3PwdKWmWKyfcQN84mkgyPnSKxqEzHZE6v6k5slwHG/NgNcRLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Db+nSr4U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3F4606A337;
	Tue, 22 Dec 2026 05:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Db+nSr4U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797916593;
	b=ziiKfKDHiC8cDb1zAPBPuRB0epCFcRh8FQfgFpOUrVgsKilv/3uK+PkQ7YMQZgMv2l4L
	 zYn3rU4jjvSGlNUizxu78ggwkR6tAP0qGUB8GATSHWa9SGJTptMjZWRPuWySAnX9YLPxW
	 v0MHYVPixGIzYPsfw+Vc/V122cV5a7wq4ucMvIIp3apF7zySwTl5hBjQnPL2/BIfo+BiW
	 7mVZbfybeCukq/sYWOmuuS3zu2dLj8UxEbroFsBWupP/SEADGL85K0lH7mObOnqqpPkbQ
	 EESCu0dcM0W0ACGQydD2zavUgsugJpHiMmMBOWqh0Jkk7Me9qUp8ttEculWRs+kteHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797916593;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nDDjKNetCWN3JKQYQnRgD6kqlnr1hS5LH+pZpaW/m+U=;
	b=lZkBTA9pCi8b27ma4pSyRfz6okqbPBOmmlwQcMqJibDjCS8SMh1FtClsh7YY985chVFR
	 d6tOe2N1X1fBqbi7D/4Dr44UNSSRXR3Y8ltbYi8QLrpBKxUmPwci5xxAtFu5Her8ZK4Ux
	 OJcZuRX4l/hegzNlvXV9SHxOEaqrazIxdFp0Ro7N/OxkYwiwuZ9Sa0nYNDwYEXpe6YKzL
	 jo6OzA3EQTK0wKT3jOWx6RdxPLHoFO7P62HQWjuCA+s1DgrPOjd899BF5fOflbzqbz4NG
	 XWEWEXAi2TDV7ghbPtg5su2JbqzLgQJEez3h6PD03B70GjFxcTNXqHzdMlYJe5X3nsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A40E41F000E4;
	Tue, 22 Dec 2026 05:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797916593;
	bh=nDDjKNetCWN3JKQYQnRgD6kqlnr1hS5LH+pZpaW/m+U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Db+nSr4UrDEVVYMhSIYm1qRsnUP+NoUWIdnzFB7lqHhPJ1CGUruXlE7uxWlPlTsQy
	 //ifPE2ITDOu0yVn7UbSYYLvmRSHdi9NnjCSm5yXrq8wn1IILRmWXbcJUUqMiKP7Fe
	 ljA1Iemdee809yPF0kJ3nnEl07rbuXv9kzX+Wo2HUTimjfTDI7938XZfhRtsXASF81
	 9ugguUFTP026PrkYYzLq4lFiOt2rrsd8DppkflvIOf11J4iWgx9ldMbmKtKa/jBZWi
	 tP6m4KfhtOmKOnrD7KsTjrme4ybdjzCtuuJI8audWQXoEn/8MMZSuPaPNSAp0sD2SA
	 XZvFa+mylsVWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D1A456637;
	Tue, 22 Dec 2026 05:16:32 +0000 (UTC)
From: Yu Gao via B4 Relay <devnull+evangao.dev.foxmail.com@kernel.org>
Date: Tue, 22 Dec 2026 13:16:32 +0800
Subject: [PATCH ipsec 3/3] xfrm: iptfs: fix off-by-one window shift in
 __reorder_drop()
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-b4-wave1b-iptfs-v1-3-f0ccb2f9f18c@foxmail.com>
References: <20261222-b4-wave1b-iptfs-v1-0-f0ccb2f9f18c@foxmail.com>
In-Reply-To: <20261222-b4-wave1b-iptfs-v1-0-f0ccb2f9f18c@foxmail.com>
To: netdev@vger.kernel.org, ipsec@lists.linux.dev, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Steffen Klassert <steffen.klassert@secunet.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Christian Hopps <chopps@labn.net>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797916590; l=1831;
 i=evangao.dev@foxmail.com; s=20261125; h=from:subject:message-id;
 bh=R9FjaSU15V1NatqbWvIT6CBS0tqQPN7VadPy9yIA6bA=;
 b=sG2hwrWllI624D4a5uHnqxUfjfhiALeEWT6+Om7x/7XyAEbP+YEiHqtRSUs0JXbMtH2MVbEGu
 Gs170nBo4nhArxY97Egfpn8dBo6jrgKmyyknJLG2ZGgo7v0/OeCe/Sv
X-Developer-Key: i=evangao.dev@foxmail.com; a=ed25519;
 pk=HtDU+fHDhp/b7yb+opRFNaSEtNxybJRlJ2dM9BnxMwU=
X-Endpoint-Received: by B4 Relay for evangao.dev@foxmail.com/20261125 with
 auth_id=1956
X-Original-From: Yu Gao <evangao.dev@foxmail.com>
Reply-To: evangao.dev@foxmail.com
Content-Transfer-Encoding: 7bit

From: Yu Gao <evangao.dev@foxmail.com>

In the receive reorder window, xtfs->w_saved[i] holds sequence number
xtfs->w_wantseq + 1 + i. When __reorder_drop() skips the timed-out
packet at w_wantseq and handles count entries in w_saved, it advances
w_wantseq by 1 + count, but only shifts w_saved by count instead of
count + 1.

Any unexpired packets remaining in w_saved are then left one slot too
far to the right. For example, with reorder_window == 3 and
w_wantseq == 2, if w_saved = [seq 3 (T1), empty (T2), seq 5 (T2)] and
the timer fires at T1 <= now < T2, __reorder_drop() flushes seq 3,
advances w_wantseq to 4, and calls __vec_shift(xtfs, 1), leaving seq 5
at index 1 (seq 6). When seq 4 arrives, seq 5 is not flushed, and seq 6
is dropped as a duplicate.

Call __vec_shift(xtfs, count + 1) to match __reorder_this() and the
existing comment. When count == savedlen, __vec_shift() clamps the
shift to savedlen. Tested over veth/netns with the 1, 3, 5, 4, 6
sequence above.

Fixes: 6be02e3e4f37 ("xfrm: iptfs: handle reordering of received packets")
Cc: stable@vger.kernel.org
Signed-off-by: Yu Gao <evangao.dev@foxmail.com>
---
 net/xfrm/xfrm_iptfs.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 026e0a8d6..02ba42d47 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1381,12 +1381,11 @@ static u32 __reorder_drop(struct xfrm_iptfs_data *xtfs, struct list_head *list)
 outerdone:
 
 	count = s - xtfs->w_saved;
-	if (count) {
+	if (count)
 		xtfs->w_wantseq += count;
 
-		/* Shift handled slots plus final empty slot into slot 0. */
-		__vec_shift(xtfs, count);
-	}
+	/* Shift handled slots plus final empty slot into slot 0. */
+	__vec_shift(xtfs, count + 1);
 
 	if (xtfs->w_savedlen) {
 set_timer:

-- 
Git-157)


