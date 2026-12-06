Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523673;
	b=lkDvZs65F30iEk5WGM7d3Rl4VK58OB8dYgPHDL3rUuq1zPyIeTHPJ4fne7xe9AAB2OWk
	 uFR7K6vwcmFn66JUNO2ITYLP9GhC+J+cSghF6SPOJ/Bxi9YW6Lnd34b8DY3wlgSVBYaIS
	 uvtK/esr46H90xSZzTiPfxVD0ZLvVM6S/0+MqbH5PWudy0dpV159UYeeGqDvQE/kCx+bM
	 2KgdOnBWfB7I55IFsa2L8ZsfwB/zKhJlBRqwmuOVasP2xPtmyMMjqVmx85S/O5rKaAYhj
	 6zZp/Q9dXj6PdeU7K6c5cVZTxGFLxWEfuHSjAhrkEOUdISO0vrejF1XxwmsM4ngy0bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
	b=JS+NEXtxKdaODWwGEyFVCcxEuFteJ42qs7vkFLb1bs5Dsz3I5QAmEL9ocCClBrBK/15b
	 xxGC2nQmFD0f/MK2IXRydixyyEYZph4EDkzXz/fkCs0G5Ap3T67uZfpbQZPtLtilf3lwB
	 uJlegqAnY4Ukezbko0ZUwPCWT6mNEp2kLFjbCwA19sKJmvD18l7FAL9RT21FFw6e5uixI
	 gyxjIj9pVjAly3mDUoQp8Kvvr9eVaZ3sR4pypZBdD6Jo0DI60S/aL0ZInqQT2M+ON4igh
	 XzY2v0mJWcRQxiWT+SxbYjgshhzOOta6SWuJkknPTo6nywZGvKgylhkz810ZQJaHBvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6C7A6Bu;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297D6606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 02:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6C7A6Bu
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so868454b3a.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 18:21:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523672; x=1797128472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
        b=F6C7A6BuojlN19k+fTzprjpGD92+wh2xr2J4cRvQNbqVlV7/dzeGkAFmYeUTBaiLqr
         FIBoAvpW6Eu4Q5JhXKoaC2HU7sTWNPDwizxGh7B/UkCQkRLisq7StKwB06L72sVgvlZU
         TgeafNKoN+YjETw2Tidf8yxhzSKz4R6/FC5y29LSy/EnAkneubzVevdJdM2gkYYImh1R
         kuFPLI70dS5cM8Z3KaiKFZydGQGF92ygbl1dfJtWVLU+szIyBD0OhrZZ6w6b6512urFk
         akGIsilcU3rU2cQVkGzXBbjtez1nf2L4uPEBupWQfY4Bh6m2E85I6AXxyMryAkDsWIWS
         CU8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523672; x=1797128472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVN7R8NRvf3jvhswKrdRTQxs32Lss9CsaLz9MwBFY9s=;
        b=pXqJHXoSX5AC2HjPu2Ul8XsRQI2vI8Qz4DmC4h9ZrZSXhCvuYdnQh9GAhNYMQSK5n3
         wCel9pC9Vc81k/ffBvBK0OHFRhgUSCXbuTY4o7ArFdfr1vW3+JAOYVi1CC3TkZ3iRsOR
         Bx+Fr9w4P6VhIIHlUJhSdKirVOvsA7B6Owj6EY5Xj/NB0QDrknJDBmoUomkmO0NmsCtX
         0lQT+rhWx/KwiFTRTBjWmhV/Cu2TV3RQP6rZfKmALtF5bMpwf85DG9GVnwOP4nSker0L
         3ZtH9hivXaDKmFRXwEVcLDve6AQ1/xsIRlYjm6+CE28RcidqcKiaudMdryY4cRYJotYN
         N1uw==
X-Gm-Message-State: AB4q+uHlX/KyzFrs5lGBtTHh+I5aRXLWm/cAlDDHyDwEdH5AXX/74yd8
	jwuGHKOQ+zoAWrt8uTO+cjOFMrJJc4hubiTEWyzOug0xT8nLa2OmSYyjw4IG32cI
X-Gm-Gg: AZFdTZdNZFQ/9Yj+Siwaaod5ccyNKiBuuMJlXdBnkHNLssfqfQIL7XUtOVDwTjM/WDj
	LEF0J+sqmzJeX2pVKzqd5xmjtVbGTRksWAc3AizYoSxHX8vwlOHQJFZhkDIDwEL1dOXZUzTjEhz
	29mh0VzH3kOR7FYQblD5vuhSrzeBubqAtpc9Rb4PXm5wOdHqrB56840rRelua8EI54poHgm9Ahb
	55CdiyCFhD4R+GaVRYVCknCOvXrCGoowPLBA1YhdgRAp8IzvCS56HuCw8HG0PaotMo4Tiuk8eBs
	gd717aZE5PQuKYIjP0TGO5UontlccDtEiAjjFAyavpXswdNCv5o4pGwWz+L66UCJAu32+1H0pDO
	9/3vA1UFZiFqO5s7411fcECH/WC/e49rcTH5puPnzF+chZnFV8RszmMjt8nHjoQPx5UEdYcTFJU
	KFC4SMETgu2h+ZX3PPh5E9mrobYv4VtJHuI7mM7g5MT/uNMTIIOsGU9oslIiBuVaGn+3r79QyuM
	atXvjXTtO3Ul/4e71sEhZM8Sobk22pqpQuiE5o0MYzrrxo53vQEV3QhcBn9Qg0FDH+Na6FkquYv
	zZn7Wtzf8L/YhCqNc9/R/PBsGYJQI8AjyGpo0kxgtn5lngb3Hm/874g=
X-Received: by 2002:a17:90b:28cd:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b5e063db66mr5168282a91.20.1796523672321;
        Sat, 05 Dec 2026 18:21:12 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc7157dsm10435971a91.15.2026.12.05.18.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:21:12 -0800 (PST)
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
Subject: [PATCH net-next v5 2/7] net: dsa: motorcomm: Do not block hairpins on standalone ports
Date: Sun,  6 Dec 2026 10:20:33 +0800
Message-ID: <20261206022040.4020726-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206022040.4020726-1-mmyangfl@gmail.com>
References: <20261206022040.4020726-1-mmyangfl@gmail.com>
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

