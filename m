Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610258;
	b=YedBClbhuzMvYlYrBmD6LhUEGSeOguDoMtREtesBY+CCPfbjqluNPeAjm1mogDb7xFfc
	 rOoRS4FoN3gRAk47Z+KJaG2Iw8/c7sOaFasbYnZluRgS4DXZELk3o9oJPTQYNd6E7Wwmk
	 v3DAGXYIxSaXXnhboGehWfboc1jp/bBGhMqzUhb1vB19mjrf+ss2nVVZ01A4YamJzX91X
	 TRj2+pNH3jXKni29agMPzNX7vfSWodWbTRkub1dHguGODuF6ioHpKkS6FI+rNQgigdWt3
	 U73ixBMjxCjJ2ZsuFuRqm0LyKrhJeQX1S1oOoYU/kTxJCTRHZV5sXatZwUj2yXqJ2Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
	b=Ct5mw/weTe8OzylEsSHLZZHHHv4u+t/gAvzi0g1/YwFX336Zqext+NTxafrUR8+/NuGq
	 nPoMgrPMH+9DY+O1JYeh/b3Fkqm/AZGRUNsKRu5ClUinNg4Dzdt2Rl4d9zPktno5kgQ/3
	 2navkF0U2agVGdZ3q2/FdUpfsi5DgvyG63SsIlz2xDs2679rvnklwfxLIxdlzgOMQERLv
	 IthqB3Kt9TOoAKtEdrAWD4dwk1+zEH1LstCzsAHMq4qzx051LRx2iGSbFIBquBZrwboKh
	 AFBdbGcHXtOySsWtTkqXoe+z5SuIvibGGC45S2f2mjwVMBlCwZC3ZgzzFuTSVI+n/9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tx2lQUOb;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3909A606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3909A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tx2lQUOb
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1982302a91.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 18:24:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610257; x=1797215057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
        b=tx2lQUObLFyEjy564Y5ajfo/knd0NSncZx7pWhgm2lKkaAXsKhqw0dMG+4BKaVVzMj
         ko+IJdjiP2To6Dt9kO/lT1GiQYq9yvJhlIeGxY19bVOgje47YT7U/tRvce3xFrKDRyTA
         WXRyhNri2uUmOtDDjbr8WfJKtjL+edmtSFvIvFOR+IiUjdi/pBupFuzkBX8VSyWkI+Qr
         KIBhtbV5gzrj9NtUuZoDow5AGOzuX3JzhjMnGRGmynBQoFOUr10VaFasvgv07rmNKPt5
         vLPpKPpap1jvahGyldXQCK7QP6lFelMahy/1jiiPwpNUxfP/Wx+vcellMwsWYG0Gq+7f
         e+lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610257; x=1797215057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
        b=uJE4FKo94TRBDc7E2eOgijiy34ZYzAlfPcSG4lQ3lBk8c5CQXg2kxMOusHAJ3nLjaL
         Z8Q+jUukdJ2dGJntIiJOH6RFN+H8l7g6CSV3Ltzittks3+DqrBFwQSPFyE2QK3gKWiRZ
         E4nHViwxfZ6/7niaZYF00FMsUr9rMpInjoyjtSVDbsBi0tzr+aTfgch9TuJgvU82scyS
         XFzDEWVK2HNBLGQ/UKS2LHULxhVGdxj7z7RzIaLxmy/GQCAy6FDnyicgl2KhYaaUVP4d
         KJ01lqcGgEJd9Fm2BjNhsiogiolzZEWrmapnMyxOK24ruKa7UOwF0akmW8bKzuRCPYht
         nX3Q==
X-Gm-Message-State: AB4q+uG7ys3z+00yxTaq9v4fsbxh9SRfcnYG7hqy24BTqKANPrLrsOWe
	Wvr5IFIIIXBjn0oG8Tag1shizxplciAWNUIVSfgXfxKaUrBpIkJh1+G0lWiH/Sj0
X-Gm-Gg: AZFdTZeoFzDgduSuzmT5Ivyhj3eXM6zWIOnM/Pql+R1pAnfkwLAm8W7kERtFTyEl7Ww
	spthH2rwfz1nTof4sen6fizqUXMw1qadaJ1ju9Citss9I6SBlBGCUDZn0C+hykc9cnXnSRct6/4
	tzA9AKmQqArQnafgrsycCurq1LlT4OQwv9P3wK8WkgngmmPpcSvmNcGl8nzTCeckqEp2U094BJb
	+uQEgtnsCppJ6brzBUCM2dsjW41UamQ0FNHJzZoBBkNYQPrZWaeAiBefKtwPJ/P/pUfR5V5DGak
	5ub5DbLwwOm4PAevs734XXFk3n/U3F70EH4vhkF97QgaF7BwMJtYYtW1767tynFYqXTNkhp6k14
	GYsofXrll4h1at+oarDd6Co6uGbJ8HNsBdm9fNGdo+9v08cCyttZcHu6q2pqwnHRSdhMlJX1uJb
	gtCK+EdFWx3suG5IQNjrWRnO8DlaqEPXJFTpVA479pyra2Wq8dutfd+HVDmgduzOzwLzZqN3NQQ
	l4JoeHCUozVXJaCIv6T9m3xrNVViWDkQz/GWyuOrhcGMlA4Qn+97KpD7nVKwfRL7FIm52LO1RSR
	g0TflvOlmbs+QJSaK5kXZma72CKd6+sj8FzjKrIIldluXv/Z1/r4uwtBCXXAuaBKBm9VSmgPnXV
	mog==
X-Received: by 2002:a17:90b:3c43:b0:3b3:a575:846a with SMTP id 98e67ed59e1d1-3b5cbb98c70mr8815910a91.22.1796610257388;
        Sun, 06 Dec 2026 18:24:17 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0e3sm40003505ad.33.2026.12.06.18.24.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:24:16 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v6 2/7] net: dsa: motorcomm: Do not block hairpins on standalone ports
Date: Mon,  7 Dec 2026 10:23:51 +0800
Message-ID: <20261207022358.37700-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207022358.37700-1-mmyangfl@gmail.com>
References: <20261207022358.37700-1-mmyangfl@gmail.com>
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

Port isolation takes after REDIR judgment. An ACL rule redirected to
itself on a standalone port was blocked before.

Lift that block despite rare usage.

Fixes: 8eb9e7520b17 ("net: dsa: yt921x: Add ACL support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index c96512faeca2..6e57c9262c68 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1261,7 +1261,7 @@ static int yt921x_userport_standalone(struct yt921x_priv *priv, int port)
 	u32 ctrl;
 	int res;
 
-	ctrl = ~dsa_cpu_ports(ds);
+	ctrl = ~(dsa_cpu_ports(ds) | BIT(port));
 	res = yt921x_reg_write(priv, YT921X_PORTn_ISOLATION(port), ctrl);
 	if (res)
 		return res;
-- 
2.53.0

