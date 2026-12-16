Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416479;
	b=U35Ge5ZAaSycfzXugEO8srCQrOFyqGdTYeDIGwZI8CL+VYalqBAOS+xzZH6s7gO+vRBb
	 XtwzLUqS+I+wJ9Q2PV076dkInpCK6KQHC8PBdylYNnt5FLcIQChuCWlV52Yw3nVeqKoy7
	 cesaKNLdPvdeyF0DssF1uHmccV2Ugd8KVTkQACBaQcb9wXXjncpGgFaClmak+LXAb3ndm
	 1uQNpdjPS4yxz9hWK/zheU6gkrOznpH1EqR14b1wbJgqQCkTSMZbqenqVEI5SeO49CWZF
	 ZxrhU2x112FCjn3SjzDiGKE5PjOQCIMmRan1GR7nebtqAJxqXVvrZ47YuGZalXdhEpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AtFSVAQwmdjDeXXw90dx6fb65Zm4bY+dME2SmwT3h2g=;
	b=Lgua/Qu4HxjwicUpgt3SbmXSK15GhLxEL/Eiw5Sjr/cjz4KGZ2NUEf3lPpsFC2dzOz37
	 oOAkdka0VCb1NSSZMly/0QL/t9c3P/72xCLzv7S4eRdcQKwN0q+V/SBJQQgxj6DZr/udZ
	 nVijXJrbJxGW0VJKlJc7wOA22LwrGxZrE8xDekw3b0Sea467xxf1iDFXk4PHmBnlJuvMC
	 X6JxarXfLEUNRqa22wAifkNmRzcTQpdO0pxU0tNHGx8RkZ47PbvbN0jUWiT3HnnPdqkqB
	 y0YlVjqC5rHMMcEULM2EnIpWQrQH2cGasEcbyh0TDSgoHKrr294J4E3gp3PyvqcMrZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iT7MeLks;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB3F606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iT7MeLks
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1460402f8f.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416477; x=1798021277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AtFSVAQwmdjDeXXw90dx6fb65Zm4bY+dME2SmwT3h2g=;
        b=iT7MeLksBHM4N/qUGC2+kSP6UNdsopa9Xvr41QQM//3gtuz6eh+4oNvQWXBK+8mAKx
         B5pvbyipk5OFmuljXZrRkAlzhIpSdBTjKos3qAAALGDYTEBcBKh4HVVnJSuEn3lkzxQY
         DvuyvrqrM/StCki/us5rOMkMj8Q2zh5ZnGRoAITsj62OiMqhzcmEZltW8o6bcBNrtV8v
         3FtzzgZuNnPb96hG8W2MTwO4Mg2LZHniQzO1PB8pgsWzvHKQfm5roIO3uqi06NtFqe/x
         WPlfcfk0LIgMThRnDylVHeme1C2j42e5YBoVV7PV98L+RNrp+MmiLpMwHr0MuXDmGdR3
         aS+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416477; x=1798021277;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AtFSVAQwmdjDeXXw90dx6fb65Zm4bY+dME2SmwT3h2g=;
        b=1HKf7bl4Mg3AC9KCLzVIQm9PdCQEaF0rcPd4ZwaDkpU137ktXtBNKoFf6yWf2lx8az
         IcadaUJtWqU51UqgiSShz6zQQLMB6zU04plnBwcXf50WqKnJ3hUsW4r4TAkPg1KrFq2K
         9ntl7lRfbNlZgfaB2aMCPPSL2CMHYu1f2XtRQpz+m3opLwhAuHtTpCJ6aafgKB+8Lz7u
         IxnWoI6foNBa1a4t/mNmL+K8GFoQK4AFNvd5oaCOx17MGi1nzdwe+ErYdw9qZsHlQVj7
         DbciltY0c23aMq+VEvKz7mzc2qW3DxeZROx2/SpufyvQnWZ8lqin1sr6chbj0wXDmcJJ
         9HYg==
X-Forwarded-Encrypted: i=1; AL+hErEDuFQYDIF4/4jQlaIz5uA2JozdROYkFxHFD7bHq2YW6VYPFBEqlSCv7DxU7mshbrVuS/VLRYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN04eFYnB0LnK8c6RTUZ7SrWX7gxBxLGEOb9bgWXP83GdFLkju
	SVQ8bR4PQET868vLVQuhmrqRg26tJQwPjJx14aUr9eXtdyO51Dux8s9LYX6K+w==
X-Gm-Gg: AZFdTZd1jbyVIhUmZlM8KnzqhswqO6ZzFqAwDxXUVYgAv34AKjZOHK9j7nPgp3EN1ek
	2cIP5HLGDclj9XTPbgsvKf3mz4GPRmqtgIkSkZRbdDDrgdWZZirMiITrwfv2hX8vT+ff6BgyeY9
	X3SABj5uU1HI3KfaCUrD0CNo462mm267PfXV5Eis+ZpXDvRSHfGG0sWCEkn/H2pW0F6y5Z2nvY1
	4uovY+s2nVvqxsN4yK3OOsV6yRI+AIXIrkhVIzSAEuQxhF9bNtyabmipxJ8JZ2i3tfjjj+B7wlL
	m+iubJdoly7Foxi06xqyb55bRehz5yJzIVd5JMFukedXBWEo9wYWTMcnmK044Fgx2tQV/B+qZWt
	JZrs29OxaG1io5OQgoMVjpbuyuQSpg+4JyJqBvfCIr0iMeT3v7YViV8v0tHz8bUlrV9nwwuP5wG
	784hCWmRNbm0wivEj8QxiABmS/WpWGXAmpUIV2r4OfBtqGLOGAkYtpcGkHEDFbTVnGOEJPmOBJy
	0XVWejh0HpGSmNOLgpX25FygJhKCQ5jZNARAdXCg7e9Bf+k373L0fWAipuydTmnb8EOSEKUS9Kc
	Vkmgml8m6PgrxRsi7DKUJJa+Vp5NKiGyB5BXmN6wGpj8eW9YVfegym6eX/qCc+RNjpNrnQ4SaR3
	M2JYedf7g/Y6ESHN3J5eKGK4IFgVofb+9+JR1
X-Received: by 2002:a5d:6e4f:0:b0:4e9:e0df:4262 with SMTP id ffacd0b85a97d-4ea7cffb4f4mr2683254f8f.16.1797416476987;
        Wed, 16 Dec 2026 02:21:16 -0800 (PST)
Received: from linux.home (83.8.136.88.ipv4.supernova.orange.pl. [83.8.136.88])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm320899f8f.3.2026.12.16.02.21.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:21:16 -0800 (PST)
From: =?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	netdev@vger.kernel.org
Cc: =?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Subject: [PATCH next] net: dsa: b53: Drop unused "cpu_port" field again
Date: Wed, 16 Dec 2026 11:21:03 +0100
Message-ID: <20261216102103.12606-1-zajec5@gmail.com>
X-Mailer: git-send-email 2.51.0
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

From: Rafał Miłecki <rafal@milecki.pl>

It was already removed once in a commit 7d5af56418d7 ("net: dsa: b53:
Drop unused "cpu_port" field"). Somehow it got silently back. Pprobably
while solving a conflict with a commit f927e8ef1e93 ("net: dsa: b53:
mdio: add support for BCM53134").

Signed-off-by: Rafał Miłecki <rafal@milecki.pl>
---
 drivers/net/dsa/b53/b53_common.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 2e7d65b6563f..9d3b90f204f8 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -2985,7 +2985,6 @@ struct b53_chip_data {
 	u16 vlans;
 	u16 enabled_ports;
 	u8 imp_port;
-	u8 cpu_port;
 	u8 vta_regs[3];
 	u8 arl_bins;
 	u16 arl_buckets;
@@ -3298,7 +3297,6 @@ static const struct b53_chip_data b53_switch_chips[] = {
 		.vlans = 4096,
 		.enabled_ports = 0x12f,
 		.imp_port = 8,
-		.cpu_port = B53_CPU_PORT,
 		.vta_regs = B53_VTA_REGS,
 		.arl_bins = 4,
 		.arl_buckets = 1024,
-- 
2.51.0

