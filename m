Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379198;
	b=vzWD9mG88MXDROv0bQn+XUzthNoRduF1la1mZ63vQq3hcV4WFYeHBl9Wdkh7PQClIDxO
	 tLOnCWwaodT+jmtLiW5oOQt83wHhhIhmy5BCe8ASl7alQ30baDSKn8tP1evuTrDYxSAsM
	 h4DFwEycUV8zTQMlDfbSAYOm9xBKmjw+YOXCEN3E7AN7amzNzmWxiOTHUXyNNcQ7NnXp+
	 o2bHIPk5il2ick0Z98pD4hDoOaPWsZf1sH0a5z1fLQGIJ0KqAjDMnv3tyXpDzgLeZS2Gy
	 uj7/vxZjbBLBDmwgC0ab4QF+VMXfx8xBPK4qBqZBVxS6NBR1Lh2uM2g50v0Ou0Ru65A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
	b=eTqVO3FNhpvVQegCDwXacHUsRKYgdO+WOqJR5cUYQ4e+iWd0ZetOsqHrbUpWk3zsfTv/
	 OcWxLBnTuK0fxX76qtdzwq/FC6x2aEFM27HdWZgzHK1wCCKsN7PQjbDa6u3EHHAMVwMG6
	 WxU7zpWRNVcrudGuE//+Igp9J+zqBtoI/Py85U2QYfN6P9QA0XEQ874CJIXaZ+UuMk3nN
	 RSeLqxUbTr26gbqgTwKnT2HSEl5vpUOxxTPH0Iw73BP2pyIAa64lIgl4xRKSyTWt4Q39r
	 Xi3LNENfrYLTEW1+AL1jfTba2kh0Q3/3RcO/kd5sD+2Ie1dFz6LWoKhLm4z1Lv7KbnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TewsXeGc;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A934606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 10:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A934606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TewsXeGc
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f01f296937so5008255ad.3
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 02:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796379197; x=1796983997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
        b=TewsXeGcz6ncMu9zA1tfvoYC9YP/B30Hxe2BtwhIsrx5hxNtNwUpKPf3nvL1me8s87
         cYa6I2Xg+BqeXYO8+5FpEaDUB9BFfBp5xvX39ATPUm+TA/6ROCcUHGCw4rN407yFijpO
         F+2xyUG6GsZgR2uKeN+cDtdA/BnpCXe8BnfdOplv09BSQrjOpyFg9kOvkGs8eIeWpxvA
         v1K+hSK7u6CW9uPj3V7ZhmaNzzRa0eJiiJDIeVJxuTZu6KJot8ERcPnCubPKbXLCgVIV
         j1FqCfSO+DXvT7L/h6IRGif1da5dVfPGvhJA2lMfyOuPw0TVy1g24Epopj6o4rWz/KWH
         rwoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379197; x=1796983997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
        b=BRyqcvMPtnbFN94WegjQZ0WnEQhJSHj5zZEFtbuCPLGOosoLrrSa2IZf6XmQMHD/ER
         L4HJ3JY1/dTcXH9ZmK9z4NewIBNBOkKOmaPSRSEiT1AwkcUfr98ew0YU3dQdLBNU9Xcj
         T/kpMQ365coHBA9j1pGMgkm3hszdvzvBcxTNdSf10FsllgE+canzsFCRsEcp61kOg5cy
         9M7IoqkLmgkl2bzOPOCOCl6DpBcXOggJMbFjb4E3DFbKTJfDKhZFKWto/mE5MneW08Ge
         m/tOPMJhC/IGIssENPzBxqRc9eIQupy4xXUtEjKchbOxKqj7+j/vJBnCSI4PNfodFu6o
         eZvw==
X-Gm-Message-State: APuU4Z9ORxwrBEmLf7CPTHFuy+M9CitW1UFyMINwAbxzSJiRFLnY2wPG
	DXc7rTKVg9OMmcF9odpxBLdtV9PFlK54lAiwEwLLQKCYU0oXHIW/c91bLmthpQ==
X-Gm-Gg: AZFdTZdzZofDj/Sd95Fvt4/DBimI3InbpBIdNxN6iXMXBMOAst/CHKPvrjKOIuHPbwq
	p+YUUnnECQ1gXMU7RXedrto19uA4O81HEwtN2hqemMqXNbyboXLwRCwcbBtVv28x9BKR2oe8cnL
	r+3KXcifK9bd6NB6BZ2rIfulDUp9OeZCDqwbdH+c/VWyGmBEQqqkodr0QbN1CAI6gLqWZWHrGMn
	/78HGTTddRJDS3Hvd/gM/uoJRvS5qHP+V3zzzduwTumqSlJHNm0Jv8PGGsKkoer9MQ77r7mfwuO
	j/lSuBjEftwsGVU31QxVdxt6iD6SlS9gyiraBZVidkVnsScF2KS2pk0osKQSYovTdBiXpthd7+Z
	Ksg0qyw0NQxMW0qGTEKPocNUGwy5HsCH6F3Fsv1Xk3PHRwsGKjo1w9XpcAlr5Dmp7NvdKV46k/e
	M8Zju8k5QeLUlQTkZOhTbWmnl+TR6GHCCrR6NhyRo7wz3wiVGIskwSLPKP8nlNQxW4Hql2saknY
	DqFbQQftGM7fRkNH5n5+ISvMuJTKs7agngC5K7i68ydJxX1BbW3kXfOYWzaJkznqAcdZPwgKrkk
	P26KNkCELja6M9VHAHEqW8h0SIf+rb8M5OpWZ4eCw80vr9s6bAtKMicL
X-Received: by 2002:a17:90b:590f:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b5e067ebfamr1293293a91.36.1796379197332;
        Fri, 04 Dec 2026 02:13:17 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76c0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm3155195a91.14.2026.12.04.02.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:13:17 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v4 2/6] net: dsa: motorcomm: Do not block hairpins on standalone ports
Date: Fri,  4 Dec 2026 18:12:53 +0800
Message-ID: <20261204101300.3680838-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204101300.3680838-1-mmyangfl@gmail.com>
References: <20261204101300.3680838-1-mmyangfl@gmail.com>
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

