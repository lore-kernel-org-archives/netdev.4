Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755889;
	b=dghtxd+xz9hw+gtFGtW502LMcGhsD5AIERmtIa6Oq6xDPtsUOIDaHM4B4GDuJlnRI9D0
	 95mAVk8/m/OheLzM+RkJHjNI15Ft8a6v/DB6hUi0JcN0Ngpoqecsr0Gr2uqTOMPJRRg0T
	 dnSamRdPimd4o3e9+lqJJmMcm9M5etyQI136KOLR1AXSA0JUBoBVknFg2fKDu9qeQRm/N
	 v8Icnm2e+IpdbKoJVtHK5d4gM6UaR3yxs5pPu9GbbTGb+q5ZOOQs5q+UE62Mwg0nrZ+X2
	 ZNwcXIpBhsxv9jpSCd+5HKkMINj4rqrPB9PHYYXjXBzhnyVJfHuOv/7QNxfbRCd3nkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Uj77/mr3gyRfZ9tdeJuXFKFc/JvgX7YdK17MuphW7c4=;
	b=qT/Z4MIAV9yPtrsTAx2wWuT78OnVvgdm5pnmKsREL6AJSEXiHFJogBX7gDGUCb28Z07M
	 TjROwAYQnYU660zOiru3s189et9zR7zUGv2g6YPasLNkZoDf7mkCZ+0PVX2fLiKZyFLyO
	 Hx7BJzjYDWYQj2RLlhCI6BanxSSgWh39dtE0ynS0TAlgItT3uGnaKdrVkXumBqJtJha75
	 YBOKsPbkSYzEsWDBeHop5XRncNHf/aoSzaaWs00RdT+KTZl9eL7ReIpVzcfdMXLN6D/PZ
	 IuchDQLZq/K044ek3iaQLy7A8BEPUeZi9DyqoC5K3OC4Kt+QaC4cidtQEdIUSw/3fFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=VNM7hWtG;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854A060A261A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 854A060A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=VNM7hWtG
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f723cd65f8so341465ad.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755889; x=1798360689; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uj77/mr3gyRfZ9tdeJuXFKFc/JvgX7YdK17MuphW7c4=;
        b=VNM7hWtGFrzyuZXjzdE7JODzcfhXAjW5Sd46eDqFKlVHKSnA2ioksGtfgLzNyyFc+3
         3w5elBTIWVJqwJrLsSqoDytOo1IUdMqWuDzkBi6sYeFACXfpjTrluB2VtM69QX+oKdD6
         9lH87hPvfFsb6s1nyAgR2LHy/pFHwngkCTes6JCL1IlAuSlcr6uV2tDop8v0L94RZf9g
         2MUq9KwgaBcqrIZjN/G0GoCEDLd/ulIAMzt8VTt7OR2JnhanrtoyJZ+TikZTVEJfuglD
         xUTJxZV7OBC/2Nx+/CLp6gWjgAXcWOPter82rP1SirlN27qECuo29jRsUcaaO8SeseUf
         KwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755889; x=1798360689;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uj77/mr3gyRfZ9tdeJuXFKFc/JvgX7YdK17MuphW7c4=;
        b=QPQBYp+7YB8bYbwx+7aHG2rkK2MTYzwzCHqCwU9SuIEfzDodXH67kYUfT6ZoDkJmlg
         FPyID23shA9nnGb+mouoclU1BOryJMQKu2oOGo7TP7ksR19jicP9fLsjHgd+/q12W2Nv
         V0IZnorbXWxhh/YVM+x02gm/beCj4Uy3xcdsoYFU28q8Y0XvEHajIcomOMo/8Oy35C4i
         qMKu/tjTE9mV+Mbz4YCTrszZa7hdHCmHt3X0/RYzLh2FqYZ7pTmfDnEK5PPNJ27KsyqW
         rlSHs+GlHrSpRkVm3WTA7HoIvtU1wbEasdMTjXCw8//eF1IUh4oVHbYjwYgVOAQzpONj
         KfIA==
X-Forwarded-Encrypted: i=1; AL+hErHYPLZZlxT9eUzZ5vH9/NETPIfQRGgldDL99ZzG6O9iemxBrz1vRiQSQ+rxx2VSKsh5Yz93ULE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeKxhlJx8UkFqV1bAH94IX80weas8cg3Pa9A3mq2z7elrBmmkk
	Wt4JIrb95JgPljOf0OWNiboJQ0RGuR6n2fD5Y2jcLhjIZayC+1OUYlgOPu8LV0TfLPg=
X-Gm-Gg: AZFdTZe7rJhFlsMnvpNwtiQenrvxVBgN9UJJk2LVO0W4SWIhH7ezSADn3as+ekSMiqk
	AUBaGKtz1F4cQTxptBjrR+puWL3SKAYsurZwP17J9e/Dz5/bXuFHczzKCZu0or9zDWrNu/WmsFM
	fFwYJvJKpBeKj2glTEFA/Nc5QOl2zV0M4OyyafSV8MPXz8z8Ch0UAQn9KsHrn8aTZoOZGXCB6Vv
	6xX2MvijCaX+DveoPLz+XkkzBhKdptS9AjF9/5R9wTCUOF/c85Ue4BjVI394ijj0tGzfcpAch7N
	RscZ7K4zkTkAexQtoNBpB0CDO6vHdCsqtY9QPwjGSQRwc8L3A0APZqu/ps07Csn2QHCe//+12q7
	0Tt6orTZhlTu4nN9dUCdbn/kkFc6aAICWQN8DgTJuKdfEr2CsSXPWsGMMDJRXCvoWp8WGsF1+KG
	rcNpTtiQnjIGdhDgH/fyYDNCOzfdWfkaqR0DjQeFO6C/WwHWJEbcMmKPPbrrRft0fWy9Frdqd9C
	XySofbCVBmlMCYl7hM4kjjd8ajL6bEszsfADVZQ/KqB6FQBR9z/oIMzpwxVQipGDFbXPoSWgZsz
	AT6ijHbjrVBkLT3VXv4hI1N5fbDWCSxWPmVP+3zMPtNm+Lg8bqPOtSr0muLJBEJB3UX6wG+agqA
	HLSbn7cCOx6502fsvtadJrN/KKlHGFSq2gsU=
X-Received: by 2002:a17:903:a90:b0:2e9:6333:fba8 with SMTP id d9443c01a7336-2f58ccc28c5mr25020835ad.16.1797755888994;
        Sun, 20 Dec 2026 00:38:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:08 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 09/11] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sun, 20 Dec 2026 08:38:00 +0000
Message-ID: <20261220083800.1-10-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_probe() initializes priv->tx_pause, priv->rx_pause, and
priv->aneg_pause to true, and ftgmac100_open() programs FCR flow
control before starting NC-SI and calling phy_start(). Commit
e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
attached a fixed PHY (ncsi_phy_status) with .pause = 0 and
.asym_pause = 0 without declaring MAC pause support. Because swphy
only sets LPA_PAUSE_CAP when state->pause is 1, the fixed PHY state
machine immediately resolved phydev->pause = 0 in
ftgmac100_adjust_link(), disabling flow control and triggering a
spurious full MAC reset during NC-SI startup.

Set .pause = 1 in ncsi_phy_status (keeping .asym_pause = 0) and call
phy_support_asym_pause() on the NC-SI fixed PHY to declare the MAC's
pause capability (matching ftgmac100_mii_probe() and
ftgmac100_probe_dt()). Fixed-link fake autoneg still resolves
symmetric pause (phydev->pause = 1, phydev->asym_pause = 0) matching
the driver defaults without a spurious reset, while asymmetric pause
can be forced directly in FCR via ethtool -A.

Fixes: e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 41b6a5e5e4dc6..565bda9328146 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -68,7 +68,7 @@ static struct fixed_phy_status ncsi_phy_status = {
 	.link = 1,
 	.speed = SPEED_100,
 	.duplex = DUPLEX_FULL,
-	.pause = 0,
+	.pause = 1,
 	.asym_pause = 0
 };
 
@@ -1887,6 +1887,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
 		goto err_register_phy;
 	}
 
+	phy_support_asym_pause(phydev);
+
 	return 0;
 err_register_phy:
 	fixed_phy_unregister(phydev);
-- 
2.98.0.rc2.307.g244b56dba8-goog

