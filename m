Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098554;
	b=wibFSnANjLmGDhveORWnw9BJUkhXR8n2I/MmaHzxzzceaQTs41od0qUieNuuM+/5Lb5J
	 h3YICJB2WGRqJpUb6sqXJtGiPaeKoEO4amqsHFiqraLL2PmzM/8hRCof7o6aANZ99Mb8t
	 DsHAF6JaL0BnPyyyXrYKvAd2jNC7hGvPdwGWwii1cedVxVsKufBOivaQNBh6tltVPBn69
	 oBU/XLUfLY2YjrnXAtwaX/BIRo+4sE4H1X0ZG7uK6iDkLXpr2v87eqc4hXrqwcA7xQl6v
	 fRXHyCY1urbDr7W+e44sR+Vfc65w2HkGhpmRxXTELpt1r5b1iZgarNFEHjSph7hy4BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=kzrL+AQ1fo6mAjRizAwwsd2XF3ZVs0WBn1c6719jo94=;
	b=AtyPHFEko1Cg1gynmVMjei0bctTQLlR5aEPXe/O//OOhdWdBUk6yeVXk6/hAQ1HODIDO
	 fZlzJDU3kVwx8DfZvcBbWvpIbYB0PtH7aaflcbk5uMBJc4J7bX3TJGmkdA8udaOm5bXc3
	 V3a75ycKzcCFUkhyFkcVKqU51C5sKiVuRMXXsnhFkZo/YomC5jnRaPVMUvfWvs91Ds9Z4
	 lY02rTw2HXhv84B9B2X0X3NYnnD764s5T9MTUbqF6RdS69oONTMHBu49Oi08GA7WnQPK7
	 LlbAbtTnkKg+9pX9WL1keD+1+pqnjzuhegq/Ebbg8C5G9yeVhYbNW7OS3Ei27XD0WjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEWQZJ4X;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D91606A324
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D91606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEWQZJ4X
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so1658896a12.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 23:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098554; x=1798703354; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzrL+AQ1fo6mAjRizAwwsd2XF3ZVs0WBn1c6719jo94=;
        b=gEWQZJ4XQu+ojGI96O7h7tmYfeG0r5pDTkNAQDbE0jhtIvxqLbz0Mo9ruApz2elsik
         PCW6JRVuhh1U8EFYGtZPB/EfKO2X+jy3MBikMs79L5Ow+QbyZCIy3UYFI8nQUsIjbvw8
         oUamHbuI3mTTWUn4HH9A/2LsybQSWskjeLQ/Cm3CYcfpyETi+XIpTrIIrMbkavfble7W
         gIQw9MYXw8SKsiE/DZyeBh/iy434kSaHP2SrsLePH8voZu+Ns/WGD61OuDXWjO/xEIhj
         9x1Zv0qjC3iXB9p8b+ucEaz8AC2cKMo73wgNrre7ioUQRU0XWTIJjF4sDpccz1wD+43K
         MCSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098554; x=1798703354;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzrL+AQ1fo6mAjRizAwwsd2XF3ZVs0WBn1c6719jo94=;
        b=n75FM0MuU8Lo1OvrmCzbszI41KTkr+It3jNNfP6QSPyLZGG1iQkM+qoMLSpF+DBsQw
         GARalslOTzjsz8scT/TvPFHnH+eptWHACUGDLno50FnAnrRCHaLjoCEz0GIIw7Z5bMyQ
         ChVlkL+sk2GeO3d0lbjwFe0vahuOpxbkcEk7KgqwHfNSqWggbY0zhPFOBSLSlhUXsWDI
         n+Hd0nAWqIBcXo0j+PRtNAi8gqW/0OfnwMMPQxswCKMDU0jzv1801mApsdRRJU2LT3al
         illD0PryB6ox09H00S0AIv6kxWyw+lvm8/07QFQwg4gLHLPgtz6v7+doU3jdIIYRYijY
         PN8g==
X-Forwarded-Encrypted: i=1; AL+hErEZH6kpNS9JhnzwDV4feEi1JQ++JrbAm8PQnLou4ckxc0WND+l+nI5JW7u5xZKB3pAXz15hSPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkSOrj4MDlqba2I8Po5DBAwTziDDm0yLgAZPxDfBrUF60eQ36Y
	crAc6V60bKAJiHdXvg02JzgXJpemCQVkydDEZZuOusKck5Nx6ZHh08W3
X-Gm-Gg: AZFdTZcy0+3vbRpmWTWGKIa7KAONXj2Ts1biPnI0e3k+5R7QY3AV70yV5zuukM+WpIQ
	JBrjhrjnT4o0O4024icBBbcJVPoUZhciyWFCzS6kPvWaY6D2O5pupzxFaR5Or/RPBTGSZAbNl+b
	5KgDJtM8ywu8dvPkkkXPPYVlgIPU1TT57bH2IZqhxJIy0nPAHiUbYgDTFFbuuijzUWlew92HO+E
	Kr+39OhLEbz2w1caflYzqGlV/nufYjCvlJDHfZG1EacsEabQWpX8thtNLintD6AyQjMbCf2mhkC
	MP134RthpW7VOUwt9rqZuWqXLfxBLt0CHRs24rf5NNwd/KhAgJlRFGICj5fARdaICWWE9aJKVaW
	5LryJlQQLYu6AgXFDa6nU3KKXEX4hDl4mlpqFUJpMGrpa5op+cOTn+zrmRzkNhPsoplX/9w4S7D
	Jxnft4eujspFLcZ7wZ+SOrF4CnRTfGBEDBgqRzyK9DtmpwcvuFG1MyCyCMc3BRmFAb3hN50PZ0d
	7CVaNAtSxPzzI5UkteR/VeNWRFjtfbMYgjIGjCOwkDVmET/Xhu6APYsuPTzI3x0g/mnK3rxoJeW
	DVZXHTxdFYkxTNN7hhPWbm85my62NejLGKHbOyNL0pJ+iTHi+bKJa/aDdJOl+Q==
X-Received: by 2002:a05:6a21:3b8f:b0:3e2:8e5b:2a8a with SMTP id adf61e73a8af0-430dce3a2ccmr7928876637.31.1798098553869;
        Wed, 23 Dec 2026 23:49:13 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4264993fcsm11319670a12.28.2026.12.23.23.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:49:13 -0800 (PST)
Subject: [PATCH net v2] net: dsa: sja1105: reset the PTP clock before
 registering it
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <olteanv@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Vadim Fedorenko <vadim.fedorenko@linux.dev>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org
Date: Thu, 24 Dec 2026 07:49:07 +0000
Message-ID: <179809854756.3833856.14245160008834113727@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

sja1105_ptp_clock_register() registers the PHC with ptp_clock_register()
and then returns the result of sja1105_ptp_reset(), which writes to the
switch over SPI and can fail. In that case the clock stays registered, but
sja1105_setup() treats the failure as 'not registered' and unwinds from
out_flower_teardown, skipping sja1105_ptp_clock_unregister().

The PHC is then left registered while the driver's private data is torn
down, and the ptp_clock object is leaked.

The clock is not usable before the reset has completed, so it should not
be visible to user space until then either. Set up the PTP command and
the extts timer and reset the clock first, and call ptp_clock_register()
as the last step. Nothing has to be undone when the reset fails.

Fixes: bb77f36ac21d ("net: dsa: sja1105: Add support for the PTP clock")
Suggested-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Reset the clock before registering it instead of unregistering it when
      the reset fails (Vadim Fedorenko). New subject to match.
    - v1: https://lore.kernel.org/r/179801222589.3130495.14977763803577291865@gmail.com
    
    sja1105_ptp_reset() does not use ptp_data->clock. It only needs
    ptp_data->lock, which is initialized in sja1105_probe(), and
    ptp_data->cmd, which is now filled in before the call.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/dsa/sja1105/sja1105_ptp.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
index 350f958dcb2a..36042251db55 100644
--- a/drivers/net/dsa/sja1105/sja1105_ptp.c
+++ b/drivers/net/dsa/sja1105/sja1105_ptp.c
@@ -879,6 +879,7 @@ int sja1105_ptp_clock_register(struct dsa_switch *ds)
 {
 	struct sja1105_private *priv = ds->priv;
 	struct sja1105_ptp_data *ptp_data = &priv->ptp_data;
+	int rc;
 
 	ptp_data->caps = (struct ptp_clock_info) {
 		.owner		= THIS_MODULE,
@@ -905,16 +906,18 @@ int sja1105_ptp_clock_register(struct dsa_switch *ds)
 	/* Only used on SJA1110 */
 	skb_queue_head_init(&ptp_data->skb_txtstamp_queue);
 
-	ptp_data->clock = ptp_clock_register(&ptp_data->caps, ds->dev);
-	if (IS_ERR_OR_NULL(ptp_data->clock))
-		return PTR_ERR(ptp_data->clock);
-
 	ptp_data->cmd.corrclk4ts = true;
 	ptp_data->cmd.ptpclkadd = PTP_SET_MODE;
 
 	timer_setup(&ptp_data->extts_timer, sja1105_ptp_extts_timer, 0);
 
-	return sja1105_ptp_reset(ds);
+	rc = sja1105_ptp_reset(ds);
+	if (rc)
+		return rc;
+
+	ptp_data->clock = ptp_clock_register(&ptp_data->caps, ds->dev);
+
+	return PTR_ERR_OR_ZERO(ptp_data->clock);
 }
 
 void sja1105_ptp_clock_unregister(struct dsa_switch *ds)
-- 
2.43.0

