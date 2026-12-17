Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530979;
	b=jBFnTEXC+NziwilZjEVsAXDiG7tGY4ng8QprKTvRzAqAN4Vi6xX7y3+UOH9ztrMKk6kf
	 FRSJdlxicO3r73Rqqp8FiFuKVrRGf7EHgnpkzGTNvVpaSetghwju095+0/sR8bLHZq1dT
	 TvGLrPmkDHyexUN9+TCuPGXz5st9vRtEp7RAIhc3HJeGZ6cFXYSzfPVjsHpyG9u5kO8O0
	 D4KTLXeRDyCMo+3ldch+C/kfUXjwCMYyIcgUUEJMLvIps2SRo5Qf/4jucCkYvYwHZWCEe
	 c/K+gayM7Po4WjBtHfuk3iA8k9GksEbmScUQ4FrprupDUcc5JvLb/C/1SzDFT0jrtJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KWwJEjaIq7TbEP5aIHVsvAHhfc15fkQrUtu4wHNjy3Q=;
	b=V6DmYjMHzsMTnLkUhSg6OTdBoPicSQlTiSjF4u1GNV6t9f1+wmXO/965yeyu4snZd4RH
	 rYeJ+x0zxs280bwQhCWttygIjqqMbKqsDU1Ljn4OyaPdoh7PR1DZxGOCaT7PiUG4mNTbK
	 xPOC4TG3la2kZzSqAjzT1VDfbdPj4tTwPi58JnKiLCfUMlaIP7EvIhCu6zPicOpHO3FjI
	 O2lsWJIoQMah0s/rOQGxVoa1UlHryz/QIv1KGF0mzPDQORGWP6C6OqTYvS4dkQIMHFMc4
	 6IWrUkUDUu0o73U49F1yS1GDJsPLy9o4YHFXChQK19cal6hAuEQ7Fr114gIaLjrxNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cwv9z275;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E92606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cwv9z275
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b439e37813so612537a91.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530978; x=1798135778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KWwJEjaIq7TbEP5aIHVsvAHhfc15fkQrUtu4wHNjy3Q=;
        b=Cwv9z275QBnIUuTq5l1DLDW5s+ZqZEMkkxsdO3UHB9y2H6NCB5yWqt7B9bfzRwnlUG
         qpt0FPs4x8Pdan+zACSiQ0Xy93TS2TZsSCxALTzDbdUBTIYnZ3COLbPrGjgTy7dFCcDM
         7xw1reIbRlzc929QGhJQbcMwldnQPvDtpr6xw541Ya6Ka5B9cXZNqhf9qVptIgU+d6x9
         /SDtu5jGYWJmk05INjy2QQ7QEtfA/quJKj+FYSIa72ZM7AoH2JKHlsL0o/aWlhDJLKW+
         zaHXKinwEJhH2JamI55vkyDvnGYp16Bn/NcWfc7fXpHq5v9fKPyX2PqiWT6wahZs5kOY
         RGlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530978; x=1798135778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KWwJEjaIq7TbEP5aIHVsvAHhfc15fkQrUtu4wHNjy3Q=;
        b=0PkKs3t5uO/LrTraJyaKOcPZYtJTXPmSgK7F/JknP1XV23cUKp/SA7Y5AbtMETg9xM
         0bQWHqGeNbxeEFGM8oFynoGQiGV/wFXxaUIGuHnbtCBrRRSNjlO41/isRN32CwZp7lH5
         zbeoRE4x3WO122EWm1mdX1CzCFD6AQ1SfFU6UGb5Yj+srEz0xArZ5XMqH2tZS4m257Gj
         bfc16FD2I+e8LFH5kJHJ3i/Zg/x16PM+Bb3v1P2tFzF6vHalzppIXAzVPpKmpLQzyLjx
         m8P4+AlsWhqjJZMGC94axFzeDbScDAVhZ/9p/Sb2kVoA646eQYdBcKH0QbeDz2XVND4s
         9l4w==
X-Gm-Message-State: AB4q+uF9tsthsetdp50IALCa3SzyYwQrTL3xMM4Rj4NHgkErIwWtTFM2
	Z+VDtBQZ7majfVRW61kWZoI4yeaLmHePDmQfNCGpWomCSdSoJchOQ7Aw5YNxMg==
X-Gm-Gg: AZFdTZd0oLsmRJBd5ggylYJLGJMpmfguhTVUzlXZd6mZ2oZhvTswCo9KJYgW3pfD6HK
	lGvJOn1EyFI5GSM4cDCLuMWDDK38mBZicGvyjcBmAmifZrpnNSoUJTl+PAzl1zs6nOnDGAvFWIt
	i0wCYykle7mBy2kYBxwcN6hQwk5RldX6vewxhcduLF7ZBdF/4l2AtGFyVDuSpCP6ZYD7fiBBVv8
	iSQyAVqVAVAqHwhPdfKhfA08W7Yod2eIygjMFBFFs6IjFFDUFsYwjxj7Ks5Wu1NmJd8AzlcocnB
	EkP7Dpv4g1XMXkCBXcLKlgx5LDN2ATLMHavtL1Ox93arYvFAiu4sLdZ+RTaFC2gVZZOr75ZncSo
	wPLd3iyOzFxU24hFkfckV6fWGQ5PiI1iBc/Uyg0iz3hMBSon1T565wM9sOlmubJnHQW/Vw6nW3W
	bTCczOAKnzj/A/FB76CsarlXcX1Rr08We5EVdlzMt8aTsf9wv4Ec+9AvV5tqw7Fz/HDH9dmvkdx
	FJL+H0KOZj2ismPv8MUv0nbQhu1W2CJtrTJTe06yiWZzXumBHhazl9Y8VQ8GSOSmSdA/r/Cs4KX
	4RPbb/5FGTr6cXkInrZmoS8ikFjo1e/OH1JT3tViS0qp0qQPARn8cRvE78rcYTPGP6tDnDb+ZIV
	3yeM=
X-Received: by 2002:a17:90b:258c:b0:3b7:e55b:c579 with SMTP id 98e67ed59e1d1-3b970142e5bmr1811718a91.63.1797530977872;
        Thu, 17 Dec 2026 10:09:37 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm16872041a91.0.2026.12.17.10.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:09:37 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v9 3/6] net: dsa: motorcomm: Do not block hairpins on standalone ports
Date: Fri, 18 Dec 2026 02:09:10 +0800
Message-ID: <20261217180916.3472398-4-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217180916.3472398-1-mmyangfl@gmail.com>
References: <20261217180916.3472398-1-mmyangfl@gmail.com>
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
index 409ff5305a93..357f6fe4de66 100644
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

