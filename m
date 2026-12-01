Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152399;
	b=gUJCh+RwP6G8BRjzNdTJ8rsHOjEQfrUcU8LkU8NYbCsGcqcNEaMbpPTv2vZDXFf3p6vj
	 1/hW4cWowzcp/e8mW7wUZFaMLhBhsqBvaNyjbGBQLcqCM5g+MdbaFTIyvfJPbtajN03bw
	 ZyZOpHpJiCAANpL3DvV71ffysfvg2gXihLFSoEvfaX3oacUEtWgTVUqIa/is39x95AA56
	 yiD5nhKmgqorm2f581CfK3OOLAkNvQE3lkYisKlaCbkz89YTIadMePM6yP5d5uxDhEjm7
	 i5rEAzFJUm+PHGuy89G7+Yng5Q7hwATh4Ilaax1eUDjWeSOknuc1eWocvIHx0hsqvog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152399;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YxGn4XpNYoHq02KvZG8bLEz7cVQ2F/ze6SafvJDpLDM=;
	b=OeBKgCnPfDhBl+QTglZSPluGbjd12sGR4lffBnfzmuGnrjzALCPoOC+kVD3CqtcwX0fP
	 NudGw80domECvemXVFfD+tLdKO5n05YGbKI7h1q8Vk7PJPFXY3ECUC8o6Aykc4glgYaXG
	 5vBiKbxeIn5Frg5YPny5HB1cUcw6iHLSJ1xvJmkUkwtgi2ov0dBMy/o8engYUax2eLzpq
	 qNiagxdrc8b1y2AOr84wdUTpJIOn3QH/H9FcvLfCmUDY9kU+59V3dc9dFwXrlXtqImsyB
	 cPfg0lAUYS6pc8++AWf2mvVeHa7r8wMBDNjkM01/2YZPU5M6l6Lr1d2vWWYeGsqGK8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka9UMrbg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589E9606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 19:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka9UMrbg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152398;
	b=vO7t4naW3xcniVMh1eJxqQdL5gGAv6UydaXtaTVSU2xmSRNqnY2ra99TQ6mLUHN7ZS+W
	 hgkX1H0fZIOgWinE/zdsSH47RyfwsfCooUSfjYP6l5G5A+o2hhE+msbg1SEnPq8o8jmwj
	 0HpD2nRe1Z/tQpPgWOowZArtZOZcWZNoeKjkxZASXxhz+fRxHsHLZByP+hAbd7cECzMSb
	 fV7/JknBzsQfYKKJbRJATk3a19p2s6RNDsPx66o+0lOmRkTTUhv5j/2s5jB1yvH1c9ejh
	 sHthicdtC1nsLtw07C4myg7xQuEF1IPKLikmWkC8JuBB+ZFCbxs9d8O7F8qUP+rBPzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152398;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YxGn4XpNYoHq02KvZG8bLEz7cVQ2F/ze6SafvJDpLDM=;
	b=oMFefy2Wjhr1xQkY5u1vXVhFkc8gC9LQl2DKJc7UKsuhsFLa2MNk+URRzyqlmGCxzv2h
	 L/P1+BP/3/oJ4Ue4ONtfZaXZIvgKJNacNzTyA+/BWwK4TO/CDnJNFjm1k7j99uNyb+KZs
	 TwS1orJa+4CCT9wM8+DC8swXU4s3QsAOXSQMsyJScj3rkzkUk/UG0phSiPyw09A7yNHeh
	 nKfCpCO8kFKHkdslheVtmD9vId0KlHSlU+W2ghQUfEsUjLkp+JbeZctmgFLi5VH1JQxHg
	 ofwnTYTq8BoRb13aGEWGuX5KWKol2SLcjBSpeCvEoWZO3P1TPcssBP4r7NV8A00pEaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 720171F008A0;
	Tue,  1 Dec 2026 19:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152398;
	bh=YxGn4XpNYoHq02KvZG8bLEz7cVQ2F/ze6SafvJDpLDM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ka9UMrbgYGN4EPymJtaL4cqpi15kriDGPjxD4kc5RlsRKSLkJI/CpCuTyRZq1dFFy
	 qhjjFEH1xGW1sgC3qP+aY0HgXga8kTLeWCZUJKBRk41TK+oyb/wpOUWWu5eMQQgIU8
	 2Ez0Q+gDjKkyWdKmWfo0yz/1JbbqS9OltNRE3K9F4p/Q2I3l9zizCWGL6i9QXeu9aj
	 +W84KGhfvNdrBmDXoly0oUYGZXdiLIMpwFW7vAKfu9ctZ5ZHbQ8CVZZD3SuyR7KBPJ
	 wrWC27J2fbojYG0jXuZyjUzVXtQcnXZPnL5kvlE+/hemPSeNPwbSJP8SDwmRYOhi6/
	 FOsrXxxS5Pc1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 02FA44EF8C;
	Tue,  1 Dec 2026 19:13:04 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:13:01 +0400
Subject: [PATCH net 2/3] xirc2ps_cs: free the net device when
 xirc2ps_config() fails
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-net2-v1-2-53345764a1dc@mbzuai.ac.ae>
References: <20261201-s2p-net2-v1-0-53345764a1dc@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-net2-v1-0-53345764a1dc@mbzuai.ac.ae>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Chris Zankel <chris@zankel.net>, 
 Dominik Brodowski <linux@dominikbrodowski.net>, 
 Po-Yu Chuang <ratbert.chuang@gmail.com>
Cc: netdev@vger.kernel.org, Max Filippov <jcmvbkbc@gmail.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152382; l=1616;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=RtsypteCnsJg1664KfPSUPagX/zc7u0ruTAjG3ZMrHY=;
 b=1PhVt6AM4A0FDKBKdXiikXj9HAt6sUuyUQ6cmHzEGAFBOlgu+U9n9JcgXuQ7OE5WIfN8xmz3a
 Lq/StT0m8nfDBQ5B/qu0K3Do+wj6nJyQ36ZcTgWEEyMf9QRcnsjQsdl
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

xirc2ps_probe() allocates the net device with alloc_etherdev() and
returns the result of xirc2ps_config(). When xirc2ps_config() fails,
the net device is never freed. xirc2ps_detach() is the only caller of
free_netdev() and the PCMCIA core does not call the remove callback
after a failed probe.

Free the net device in xirc2ps_probe() when xirc2ps_config() returns
an error. The interrupt that was requested with the net device as
dev_id is already gone at that point, because the config_error path
calls xirc2ps_release() and pcmcia_disable_device() frees it.

Fixes: 15b99ac17295 ("[PATCH] pcmcia: add return value to _config() functions")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/net/ethernet/xircom/xirc2ps_cs.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/xircom/xirc2ps_cs.c b/drivers/net/ethernet/xircom/xirc2ps_cs.c
index 97e88886253f..4e57b7657d94 100644
--- a/drivers/net/ethernet/xircom/xirc2ps_cs.c
+++ b/drivers/net/ethernet/xircom/xirc2ps_cs.c
@@ -475,6 +475,7 @@ xirc2ps_probe(struct pcmcia_device *link)
 {
     struct net_device *dev;
     struct local_info *local;
+    int err;
 
     dev_dbg(&link->dev, "attach()\n");
 
@@ -496,7 +497,11 @@ xirc2ps_probe(struct pcmcia_device *link)
     dev->watchdog_timeo = TX_TIMEOUT;
     INIT_WORK(&local->tx_timeout_task, xirc2ps_tx_timeout_task);
 
-    return xirc2ps_config(link);
+    err = xirc2ps_config(link);
+    if (err)
+	free_netdev(dev);
+
+    return err;
 } /* xirc2ps_attach */
 
 static void

-- 
Git-157)


