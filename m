Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811097;
	b=LeB8BxBuk8bC22DUkO5cuUe7x2cDjHhBmJOzTHt1I+Od30RPp2ludsWwe1BTax6eoV3K
	 T8ZQVU35wEeX86SHRBnZWz5KYJBq1+r3JhT6PqiSzWPWiTWIqRZOG9h8yrRHer11/yZif
	 DIpgzGlEAJr4nZH6R5poqurWEH3D2DrEw+D5/9yt/Ywh8tum3jHNrZaEMqwjozwXaEJIX
	 vFOkUJFQ8wKURuTsVteK1mEXFsoMyr9QL2VB3lvbF6VfMRKgwHuaKDO7Qomqhe3UgF0dG
	 H/k/sttEWt1GZPBrIAuOdy8NHbWU5eerh+XTyyJUMAjl0pVlGpeDSIotMDz68mM3BVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=c5zr1zOs/YZTD9lXOnH2lqZeIi0eP8c9lEOkkv8wO1g=;
	b=pnz0BHKtfzWCq784MLNKrVTmNnUvZH+OT7BLkD0z+E00tMG2Ex2mMVJ8CDh2c7s//vkT
	 MQRkXXXawk6zhZVcpxsJCZ3IRBBQXaFafgkFJpHJZvzUBY9JddCR2V+6UE1LG1Gd1VZOV
	 kV+64b8pzg7UV0+UXMCrfGxkD+UJ6eNMXHNJ1WkwL1kseRHfPCADYWKv7luo/tlVxuMH8
	 Lftd+5bNRIJmEVyCo3HiS3pnEDYMf4a/cReL+Dj/+gfPfsWCNO6/5I1ZNDxqmVKVoyQLI
	 lpsKclo5K23DC/QiDEAz2tDnZRAxQrC1WiyeVA36+L4BVnY+oyrVzjERnrwYvKD23Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMXJ1YK7;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B65A606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 10:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B65A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qMXJ1YK7
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04bea9a93so7560425ad.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 02:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811097; x=1797415897; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5zr1zOs/YZTD9lXOnH2lqZeIi0eP8c9lEOkkv8wO1g=;
        b=qMXJ1YK7iBfb5mQ4A5yObqZ3NQ/SuK98FGHBVsuQYsgbgVgUUvBanrrjqnf/0LZxgS
         RwpzfpRK/m+eLRNr4ctPaz/AxYB22FGNbGnQogiI29l36zEQj61mAQcS0SRLcLpn48iH
         3RvCRQtSRVm1klQZ2xkbPDq/z35tCUD3uSGZ+trH81WzCYrlmUPxTLgnDzZkG6r4KiLe
         /Y64dXhMMVOGM56J/tXgpVpXMeS0yyeiuZy1zc24XCWGmXPgwOHNUaUqzw16UeFlz81p
         4vu8hio17BPbXMm9vF4kwHiLPj5VOnVc1RcpcJf54YsoJXHfETO8z8tJyHcCbrMzWu7m
         7x7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811097; x=1797415897;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c5zr1zOs/YZTD9lXOnH2lqZeIi0eP8c9lEOkkv8wO1g=;
        b=TgLeFwP4VELoQu6rfqFv5dwo/hAHLq60C17aoUqa+srErBQOWOr53+Doa+wBHBiasc
         2JK9Iie9Rp651fjzSZTbn+iXEElTBAPFpWcoMpwX+OJE9hAaBr257FXjhUK98CK7hikx
         eLpU1xtPDWSOGRe3PzDWbDhzr7VZ3CYdF7e+Jo8EdEo9+oTV5idpsKOMhXw6T13yh2Sl
         gvYYoGs23GrjHWkQqBtAAxtOKhoyKI96tHl3RycjkhN1fxT0BNFpaspBWKBMaa+Wb2HC
         Qu7+CiDGGuDi0QjgRP+FtxkDwo2r5E8/Xv97Mr0GnTxjUODW//ysPDKRcSK7JkJy9Itx
         auYg==
X-Forwarded-Encrypted: i=1; AL+hErFBIfRnivIv8ZR2khxp1bJMk6wuFa4SOW5xVQ+XMKha0qLJMyKEc9XKLw2/bXOfj1s/WyPSlLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3ew49F+xLwfQk9FwS+Ogv55pQ3cXre2hQe7KPf2h3Ph83GDDF
	RHyC/Z8RbAdLJIMFdEB04cIddy77GrqaSFg6J767siXFLEiGlvV/1xiu
X-Gm-Gg: AZFdTZfwjcxQU8nPvKewC26vjdSRHMzHyoFUNd62VY3bAgvXAexx5kWIcR7D4v0HlcA
	C3awdBaefQhvNPcOVSbNedRnCC+yq28cJ1UMhLp8wEaOQ1HUBBoQbPFUG374XKXGsjUdXFI4Fb/
	AlM1lFxVLHSVET0jnGoCdVqSJys/v94CIHgZTXx3zIczGLFGOhezqf1CS7fWuWp2ix5CLYp+5E3
	hOTDAymhG5AfWxoqWpUnrYbQABhoLBAgcDH46mqNcrSldMNNIdBnQqMaB/M4IZtLqU/PKwtNzPI
	e3kWK3zvIg5Mzt4n3Nq2jjEdXrjErY2Sq2vV4Y1brwUTurYHjc0CZceUuj7uNH2hXwxgeWVdzG5
	Cec3m3YizUSxuCm6eVvqRdA7grSLIRNlV9tCmiPvGFxlmwjYkUJmRAvo3FMpyK2f/8VkXl1nq4q
	j1XqIJRSwFpVJDxsYx26lHMT4TUkuBHolseDdvNWkSsBdft2KvACigkW3a+pOyQ49e3Xd3/jGRX
	1bRLcx27fJsjYPg6/QJ3mQptuQvdOhyG8qQk4pXV580sDJXAjunlE+ROAYOcS3ycoDPPtlOGxGE
	RnTuGD2wCeQyA1QqP/SgbfKG0MSfaRUehC+8SYyM7O+bQCwWvYOPzJ8=
X-Received: by 2002:a17:902:e884:b0:2ed:2856:6442 with SMTP id d9443c01a7336-2f42c41c40emr24809775ad.28.1796811096664;
        Wed, 09 Dec 2026 02:11:36 -0800 (PST)
Received: from [127.0.0.1] ([219.152.236.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm12965155ad.26.2026.12.09.02.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:11:36 -0800 (PST)
From: zhuorao yang <alex000young@gmail.com>
To: ja@ssi.bg
Cc: pablo@netfilter.org, fw@strlen.de, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 netdev@vger.kernel.org, lvs-devel@vger.kernel.org,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org
Subject: [PATCH net v2] ipvs: inherit forwarding fields when binding hashed
 connections
Date: Wed, 09 Dec 2026 10:11:23 +0000
Message-ID: <dd440ee99784441391f026c25bdcfef9@kernelpatch.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

v2 now follows Julian's suggestion and treats hashed connections like synchro=
nized connections when inheriting forwarding fields from the destination.

From dd441a3be7713fa67a9d450b70b5890cca3aafb8 Mon Sep 17 00:00:00 2001
From: zhuorao yang <alex000young@gmail.com>
Date: Wed, 9 Dec 2026 18:02:54 +0800
Subject: [PATCH v2] ipvs: inherit forwarding fields when binding hashed
 connections

ip_vs_try_bind_dest() can late-bind an existing connection that is
already hashed but does not carry IP_VS_CONN_F_SYNC. The current
non-SYNC path only ORs the destination flags, so an old forwarding
method such as BYPASS is not replaced by the destination forwarding
method.

Treat hashed and synchronized connections alike when inheriting the
forwarding method and NOOUTPUT flag from the destination. Preserve
IP_VS_CONN_F_ONE_PACKET and IP_VS_CONN_F_INACTIVE in the connection
flags and update hashed connections through
ip_vs_conn_change_fwd_mask().

Fixes: f20c73b0460d ("ipvs: use more keys for connection hashing")
Signed-off-by: zhuorao yang <alex000young@gmail.com>
---
Changes in v2:
- Treat HASHED connections like SYNC connections when inheriting the forwardi=
ng method from the destination.
- Preserve IP_VS_CONN_F_ONE_PACKET and IP_VS_CONN_F_INACTIVE in cp->flags.
- This addresses Julian's note that a non-SYNC connection can already have a =
forwarding method such as BYPASS.
- Link to v1: https://lore.kernel.org/all/20261201110012.77694-1-alex000young=
@gmail.com/

 net/netfilter/ipvs/ip_vs_conn.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
index 83d8a9153a34..bdc5b4d2e755 100644
--- a/net/netfilter/ipvs/ip_vs_conn.c
+++ b/net/netfilter/ipvs/ip_vs_conn.c
@@ -1122,7 +1122,7 @@ ip_vs_bind_dest(struct ip_vs_conn *cp, struct ip_vs_des=
t *dest)
 	if (flags & IP_VS_CONN_F_TEMPLATE)
 		conn_flags &=3D ~IP_VS_CONN_F_ONE_PACKET;
 	/* Bind with the destination and its corresponding transmitter */
-	if (flags & IP_VS_CONN_F_SYNC) {
+	if (flags & (IP_VS_CONN_F_SYNC | IP_VS_CONN_F_HASHED)) {
 		/* Synced conns are hashed, so they can not get this flag */
 		conn_flags &=3D ~IP_VS_CONN_F_ONE_PACKET;
=20
@@ -1134,17 +1134,16 @@ ip_vs_bind_dest(struct ip_vs_conn *cp, struct ip_vs_d=
est *dest)
 		/* connections inherit forwarding method from dest */
 		flags &=3D ~(IP_VS_CONN_F_FWD_MASK | IP_VS_CONN_F_NOOUTPUT);
 		flags |=3D conn_flags;
-		/* Changing forwarding method for hashed conn can
-		 * happen only under locks
-		 */
-		if (cp->flags & IP_VS_CONN_F_HASHED)
-			ip_vs_conn_change_fwd_mask(cp, flags);
-		else
-			cp->flags =3D flags;
 	} else {
 		flags |=3D conn_flags;
-		cp->flags =3D flags;
 	}
+	/* Changing forwarding method for hashed conn can
+	 * happen only under locks.
+	 */
+	if (cp->flags & IP_VS_CONN_F_HASHED)
+		ip_vs_conn_change_fwd_mask(cp, flags);
+	else
+		cp->flags =3D flags;
 	cp->dest =3D dest;
=20
 	IP_VS_DBG_BUF(7, "Bind-dest %s c:%s:%d v:%s:%d "
--=20
2.56.0
