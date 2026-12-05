Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508194;
	b=5CSUb2d/xR1Yo/XESVsgnIxd9ZFzZq6RWktf+nufycb9S6BzshWt0Adw4g3FV3SjDQzR
	 6Hxopwi1ZIyYR0k1e25g818WoMgipUaUqSwikEHm8XK4C7oA7oE8TCn9DU2K/0zKDdLPK
	 EAdwEr4Q861kVxVePNzJAeZT9adRza2zqsKT4pq2EwbNU/xJUZYTa7jNAmUr6TSuvNROM
	 yu3+Ud1K1cRChSowmxSpYz44Fs3dLQNuAeYfmzyZ3AF3jsDuIgZ+uvkASJ0sTlyX2k7NB
	 L4SIcl2bDrBPM4ktMoIfHOZF7QxQ2IAgTN2LtefQPR70y1ti3IRcJ3hbdgBOYHkfqVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UeNAxO8tFP1uLsXKTd6grX1Zv/ZlVsbQBheRe65Pfzo=;
	b=1oAuF1knaPQaXDYyu1//NUH/TkJzET22V11KYjIKLFyWY8uky2wpRO0Vl6+NTVNPdTvT
	 1k0JLiYn/9jsKAbVdakzOvQN5AvLX6TbL1kuAq1TgZN2LAleBwsdpm4W+nwQwnVmLeVQT
	 /v/tUqTL+s6AJP1Yxxa7s1Jun4u4cTFvZA+acUfourpcwqDnuYmgP/BZtK1Wd9uExN39q
	 NaBEDQSwt4j5B8+7bWXZoAHQYotWGrddebogVmgp1kSs3l1zl2FoONYJ9RkQaDk5zxWZ4
	 Sv7MdJSCsrWUUx3oI2Pxk/AZ0m5M0+nlB5mbG2SRWKKOnvlbxf43VOTSzg3V+pTp+oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qw2S3GkV;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE32606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 22:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE32606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qw2S3GkV
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-1b5e3f5d364so53076c88.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 14:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508193; x=1797112993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UeNAxO8tFP1uLsXKTd6grX1Zv/ZlVsbQBheRe65Pfzo=;
        b=qw2S3GkV7mmOmccvL67P52LT4sYQ8shG1gTMz5nrpHjrnHOthjaiawWW5wWbeu9o30
         /X9TeTU/Nt6KQgL9Drr3jSyzgn4O1Waj8j1WdVQJHcJEuUST494BuERHzeil8SQUk8ii
         88REvzfolAylSe5rel9whORwX1Cr9ejSmZtShYPmJv9aLbVWGK2Y0ijwha9cvOO+ew/P
         783OCDKuxnE6f11/HbMpwQuhyqBkQM+j6q+goHAqkiE61uPO4/jHhknDSHFu0WXNjlEI
         +o5eHUOvTwZa7z4B0HzEBWddDZJzUeMRbLOI3LMI+kyKEFrhnp4gLl89x6E7PvyCAkJ/
         0AQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508193; x=1797112993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeNAxO8tFP1uLsXKTd6grX1Zv/ZlVsbQBheRe65Pfzo=;
        b=UHeYuDIcEr0vNgZgZTLBdmHlgPANiBLSy2j3Y5JYQdEqmULe8uLdoJg/YO94qQA43s
         hLRh3Kk1aHQ15MzD2dAjV6jIpB/HdKKyLp3TZpkq+W4m1HqvPpkZZmBehD0GrHRfBOIt
         L6/PVp2iULyVAnZgdwH2nSLQYbrtoxbh5f1u2kn8yOdULdVXciESDYCpcv5VAdfXwnsc
         61z6VQUHryELxhawPveilSY5WHenfrmhC4YvVqOt8bNXfA7ElKKNy6e2OHc4QwbHsS1z
         Vt0zaopFwVRV6d+fEo0Gt6DjEsiyyKCKvN7bd/LGDmOzLWCUYEgGqHmsRlX/xbihVrzZ
         DTlw==
X-Gm-Message-State: AB4q+uGfmlycivjAjOrLI9WxQ4+vsCRo+N4fA0S3z9sQ3562mwOdeow4
	catiRe+UrnBgNsZqU0T23vIe3WYRYind7nTRkBySzGnWm7EuDrCXUJqRSIgUZEYo
X-Gm-Gg: AZFdTZfcs4raIU0Ugcmi4vBoLiaGggNLdKqEzOLL1Vnt6JgayUWEWu8TlbyXwXZwywE
	Gt5pTxoqm7RLXF4hugj9zhcmTyOUHNoIYzmJXzbEjGbV3ltkqR8D05HW2m61o9yJm/qALtsBKCA
	JUs6vI0a5bhQLO9EFgZwJlDHv7Q74yLX4a9zub1Eu0PawlfUdI1ZYUZAKrG4rSRW7EFg4BYUT8C
	6enKL1Z4cmw/sbLomR+XB0buZpePb333/Uw7rzS/M6EQ9Jpr1a41S5jgf5pg1/0jROBlXzc1pMD
	o/onUFDnONdQeCdco9hLbt2eyKcgRsk6VV56Iz/u5q/8wbEBYrY9lhs0UzdqpwfoeEtPP2B8tgi
	hBoCL5MpuB3kjhbRF4Fq6F/olK0XLOwtU7rfkxfynRSzzR2MOByCyHMlMn8DYoNprXr0lVJw0p9
	chqLIePJP1X2Y+QpVuzTRB1mZyyXUqQESNT+7fJbmEnKCt4VCS3wteJOSntg/TO96d72cVcOgWA
	yVrRsbplTRTYE3zphOEuy9Q7ruzj2zUsRzRfqdbcJjrhDKZlG7CkDnpCWMdlvpMjUcVEbV8lCNp
	8/DJEWJFHAKefAespw8omJG0Ap8lNntEvwQJXl2ixAh5Lt5+xFxjaUw6uLreU14JxxCZvyz68IS
	bgT7RkWiwdtRJnbH6aIPlskpRa6Y/gos2JIhlS4pPId9Wg//o+YTzb/Jfr10Piunfrb2XKXZYnU
	syUFtYXEBvZeYmRpXRPkY=
X-Received: by 2002:a05:7300:14c2:b0:386:b12f:c693 with SMTP id 5a478bee46e88-3875221805dmr7049914eec.39.1796508193066;
        Sat, 05 Dec 2026 14:03:13 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm26460934eec.0.2026.12.05.14.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:03:12 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: netdev@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	stable@vger.kernel.org,
	Michael Grzeschik <mgr@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH] net: arcnet: fix packet length calculations in capmode/rfc1051/rfc1201
Date: Sat,  5 Dec 2026 14:02:57 -0800
Message-ID: <20261205220304.399676-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Two off-by-one bugs in packet length calculations were fixed in
arc-rawmode.c by commit 52edc17f94f7 ("bugfixes and new hardware
support for arcnet driver").

From its commit message:

      rx():
      - Fixed error in received packet lengths; 256 byte packets were
        being received as 257 bytes packets.

      prepare_tx():
      - Fixed error in transmit length calcs; 257 byte packets were being
        transmitted as 260 byte packets.

However, these fixes were never applied to the other protocol drivers.
Do so.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/net/arcnet/capmode.c | 4 ++--
 drivers/net/arcnet/rfc1051.c | 4 ++--
 drivers/net/arcnet/rfc1201.c | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/arcnet/capmode.c b/drivers/net/arcnet/capmode.c
index 7a0a79973769..b566313dc87e 100644
--- a/drivers/net/arcnet/capmode.c
+++ b/drivers/net/arcnet/capmode.c
@@ -51,7 +51,7 @@ static void rx(struct net_device *dev, int bufnum,
 	arc_printk(D_DURING, dev, "it's a raw(cap) packet (length=%d)\n",
 		   length);
 
-	if (length >= MinTU)
+	if (length > MTU)
 		ofs = 512 - length;
 	else
 		ofs = 256 - length;
@@ -153,7 +153,7 @@ static int prepare_tx(struct net_device *dev, struct archdr *pkt, int length,
 			   length, XMTU);
 		length = XMTU;
 	}
-	if (length > MinTU) {
+	if (length >= MinTU) {
 		hard->offset[0] = 0;
 		hard->offset[1] = ofs = 512 - length;
 	} else if (length > MTU) {
diff --git a/drivers/net/arcnet/rfc1051.c b/drivers/net/arcnet/rfc1051.c
index 46519ca63a0a..b8e558366682 100644
--- a/drivers/net/arcnet/rfc1051.c
+++ b/drivers/net/arcnet/rfc1051.c
@@ -129,7 +129,7 @@ static void rx(struct net_device *dev, int bufnum,
 
 	arc_printk(D_DURING, dev, "it's a raw packet (length=%d)\n", length);
 
-	if (length >= MinTU)
+	if (length > MTU)
 		ofs = 512 - length;
 	else
 		ofs = 256 - length;
@@ -224,7 +224,7 @@ static int prepare_tx(struct net_device *dev, struct archdr *pkt, int length,
 			   length, XMTU);
 		length = XMTU;
 	}
-	if (length > MinTU) {
+	if (length >= MinTU) {
 		hard->offset[0] = 0;
 		hard->offset[1] = ofs = 512 - length;
 	} else if (length > MTU) {
diff --git a/drivers/net/arcnet/rfc1201.c b/drivers/net/arcnet/rfc1201.c
index f2ec58d06fc3..f8c0d7e125ee 100644
--- a/drivers/net/arcnet/rfc1201.c
+++ b/drivers/net/arcnet/rfc1201.c
@@ -143,7 +143,7 @@ static void rx(struct net_device *dev, int bufnum,
 	arc_printk(D_DURING, dev, "it's an RFC1201 packet (length=%d)\n",
 		   length);
 
-	if (length >= MinTU)
+	if (length > MTU)
 		ofs = 512 - length;
 	else
 		ofs = 256 - length;
@@ -448,7 +448,7 @@ static void load_pkt(struct net_device *dev, struct arc_hardware *hard,
 
 	/* assume length <= XMTU: someone should have handled that by now. */
 
-	if (softlen > MinTU) {
+	if (softlen >= MinTU) {
 		hard->offset[0] = 0;
 		hard->offset[1] = ofs = 512 - softlen;
 	} else if (softlen > MTU) {	/* exception packet - add an extra header */
-- 
2.43.0

