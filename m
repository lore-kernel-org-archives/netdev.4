Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187222;
	b=ePAcU0AXmw6R7WU2xdbMwjiFjQhOG+9hbHbB7iPDk1mJQmiyNu7h7RKrxl71+yN1Ph+z
	 laljdWedEnWb2Kbr2R3+ym3r6S4Td6X+fiSCxP9ZjCsL9193eALKsSGLxAV6x5jPVpENN
	 U1Uiasvrrbb5fCzvOHYcoxGFwGi7zByc6wIOI8VMMZaQa184JOZ9LnWSsN8VjEZuLxfhC
	 83QFGNK67xddZyHhJTYvAzNZP8K/+Ua06V3M77DrqoR4lMNkK0dphLx4Z8pPPjNfZPpdN
	 v2A41z5CDyEsnmWOeoxItkoB4CLR3MC/VBukmXli/3LrQaJGIAgRxeyU5PYbfUe6lHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=D1imjZEtmQOUdBn2Z1WmCVWCkHlGMCq+SdiVTNuznXo=;
	b=RYWaQya7ki/qsig0qkfPzCoZTmniTQo9FKN+B6Hh4GT/XpirBF9N8PUNNZJxBqrE+qjj
	 /pMhQGFb4wcrG7Ul9wRSzxt17SaGiAaHoOabBSPLUom3Csl0VpsIxkhYym4Ix9KPHSHLv
	 XDMrwI0l8cs9I/zPrD78EwLZlXPUNiaa4v4RZzzej9ZRJgEoVxdp+Rag2wT8uWj6lt8Cz
	 C/OUm7qOArmYW9BM3TaDUWbKKrBhzNEKP9I6iBYstozekG6A4TteabCr6yyQEab6C8dQI
	 5QBnpNUKwesHskuGNn4nNL+LBemUT2Ma7hSTmfR5fqRje/7AktwNScBsYfAgPyl5OSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="IDsChbL/";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A605606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 18:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A605606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IDsChbL/
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1680408b3a.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 10:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797187221; x=1797792021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D1imjZEtmQOUdBn2Z1WmCVWCkHlGMCq+SdiVTNuznXo=;
        b=IDsChbL/64Dmghj0jknmrBeTMddeNBtrne+gMQN7vgfdP70+tE9Lbj3TIyv/gKjRq4
         O1ykAyQNOFuUh/A3ekyUBqduNuHEiy3JRMhuJkoFEZ5BKjEgoNALEshzpw5t0d9iGhNm
         6oVIsDUAofRWqxqwCGlWHD6/1bEYI8MYfq9m9ir7M5pFaEe4HyMVK0HjyC1GsS1yZHWJ
         8FIIl0Bd7mq4qIaSEhvBrK6PYajQiRMvCn7QIYoJCbyvp2tOGQT7Cz26v3cgeFmMbDvQ
         RKURS8Zkp9pPErhC9EUNMVyv+NDRaaZYnJJmBEO5K94NqMjeplGo70UmGCh5Es8abJuu
         04Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187221; x=1797792021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1imjZEtmQOUdBn2Z1WmCVWCkHlGMCq+SdiVTNuznXo=;
        b=XdJnlxWidc0pnjuQe4Y8dDXSdVtlzNlMxLBpjfgJ2GIHypCHY9Iwr2I34Mw6x1gMCI
         Qwsnye8hNMDF0xfPJGpz2CHazWUZIVzhYE9f3f1olGYGzwXSIaoz52Pnh8JLA9xE94mL
         sX4h6SNSkrVGPoXbXIVWt5T+1fDfh/x65Wyz/Ga+iiNFoPbiIEb7o5DrWPKTw2vJk9BD
         QN51/QUf3J4CwVDxLg+9miOKpdT31fVgIHZL13yKxOOxBRGL2CZ8j+NuUmGV/bhloYZ0
         Orz4pyWcJPC0VXzzLZAyu7f8e1ru2yrxh3klpH6KLNLEPtXpq7utXW12EFfP/B3hz/cB
         M+vw==
X-Gm-Message-State: AB4q+uHd04qdpnT9q2xlIPcG+j2aBu9IT+9u6RYHBzc/iVWULaOcyrQZ
	kZLdr7cZph1IRVgjsDvnbRaRpdBog1Z7/4K/bcFEaaTXvsIhICZcuTZ4h2Xz0XdlALHFTMLVVVj
	5wmzpCw0=
X-Gm-Gg: AZFdTZeqeSjAyvSpSkANB5bDqgNTB1C+/1LjYZ2LGg47K+ZgDOVk1yCZ/d+8Cuuxp9R
	xi8vg423PLx0UWvXi2kwoHcwOa5ebeFaomx495g/Wz0JkVhz9PlOyQLEBPiYfX+PzJUGkWkzrSW
	DCktzKtJcHs4poUQGqygFoTf2rPpwwx82fsm67kebDlZk9v9bV/LjyjXjhw501vPSehkRJQW8Ym
	Q3qjhOsLBZ5qVypjVvzx8nHz+kyXYzl0I1OzzKHPYAH5rhCofQwJDkicnqiCYnTyEu5pdgrNzmU
	GLDMKerDf2hhwpt4uppjUNf4cPrHPNQ3CJPvTpDaRsFATxO3OZnc//gyeXmoghI+djhU2pRQLFE
	pGXCio6TJz72twIhjqQM5WiIQpS2Asc2CHChecN6OxhEU+TFWCGgRzjF2L6Zs5esK7i7N98INSA
	orVd0QPfyeuimT07qWS4br111jolpWUpexyKzGxaHo8Z7sDvdjB1iLIFelM8wT1S5S+zRz3kg8d
	CKjifLclCbTu1gbZhk+r2ZaSmSE7xeQu9UXnZCjb87Yqs+NIXcyGBbPsLymQZ931XeAziNk+uV4
	uFoxk4Fz3xlzG5LOGBKPVduOce8YZVchgBviwgjLxODVKbNAtMNngGipZ7BZ2ZdyXapI
X-Received: by 2002:a17:90b:56cc:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b8e9d2bfa7mr3033781a91.8.1797187221651;
        Sun, 13 Dec 2026 10:40:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm12905847a91.0.2026.12.13.10.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:40:20 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	jiri@resnulli.us,
	parav@nvidia.com,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 1/3] devlink: fix double free in dev flash status
Date: Sun, 13 Dec 2026 10:40:15 -0800
Message-ID: <20261213184017.1027303-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

The FLASH_UPDATE_END handler frees last_msg and last_component but
leaves both pointers set. received_end only ends the outer loop, it
does not gate the callback, so a FLASH_UPDATE_STATUS arriving after
END reads the freed strings in nullstrcmp() and frees them again.

Clear the pointers after freeing.

Reported-by: Anthropic OSS scanner (ANT-2026-TCGSHIF2)
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 devlink/devlink.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/devlink/devlink.c b/devlink/devlink.c
index b6b24b49..16d636c7 100644
--- a/devlink/devlink.c
+++ b/devlink/devlink.c
@@ -4620,6 +4620,8 @@ static int cmd_dev_flash_status_cb(const struct nlmsghdr *nlh, void *data)
 		pr_out("\n");
 		free(ctx->last_msg);
 		free(ctx->last_component);
+		ctx->last_msg = NULL;
+		ctx->last_component = NULL;
 		ctx->received_end = 1;
 		return MNL_CB_STOP;
 	}
-- 
2.53.0

