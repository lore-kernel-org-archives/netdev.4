Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591882;
	b=GP96N81SgjkaakNmHIJqwp3huh0Z06Y7olBTAi9eZd1IPuDhT1S8Ev4jlFZrAO5LDJLa
	 jHOq3lcwHyoy8WDCzJa61csriMjotjW2xybNuK7TulIbBjYcJJccC2MeAEPh6//OGKxFu
	 XF+JfOBLgNop/zA5jxF1lqWbt9J68LXwTjkrouOMbi6cfavHh7Y7WifQHgKtW6hf0zj7Q
	 3VRSv3m2nMP7V7GJw6n3OX+FYBIyN2FxHt/szv+UtyWewsn8PYwIxY41k+m99bq3P3ote
	 fp1o87X+bvwLiv65PF0osSzB3YpzPqZ/jXyagQllLTVAbfbXhgjfKyw4/GOCXqnzTqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591882;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=CQHbRJ7/HaXGwsvoIKRCahHnkB9oJWGqiPuD46LMl+0=;
	b=c2AYt1LsMRS9d1TSi+JMwXNycO3VqFBaebhU85sx7baOGToiuC9Zrl4HcVUgKbyRo0zF
	 dRa73dnSDDNNfKEfYaD1r2Re8ca7nnKlRwjJQqYr47+E4u6rRV/aiaqXoDoulL6AAOnKf
	 AEQVd6QYG/zDDN8f2NuOzzHbXZGETyasWrbg4M3ksQcpieH9GnOvKy+G5ZpyBdJzMkTNo
	 SLkbynRInfMCwbeWyH7XNAdGqIfRWA4ULliBfRtGrGMMbSyM1Flm5S1JSAGFxL3jnoReS
	 qK5aUX6qTCHW33WCmPiH1f2NEVeVnx8eFID48TEfV9hQoLeJ2z0j3VgsoKmLn0N7FzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=C+BGgH6J;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6960606A32E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 11:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6960606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=C+BGgH6J
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A1FED1A1B21;
	Fri, 18 Dec 2026 11:04:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 70A5D6054E;
	Fri, 18 Dec 2026 11:04:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3E8F1103C1FA9;
	Fri, 18 Dec 2026 12:04:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797591875; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CQHbRJ7/HaXGwsvoIKRCahHnkB9oJWGqiPuD46LMl+0=;
	b=C+BGgH6JCySxihxVYsdjYKZyhsibsSBcI626TZBYML1Q7HoQ7SUYQmCazo1czQDK2VGhYC
	7zQjZmSqGnpRH1soEc9FidWAcftITRC+fQJWUEZwZU6XhQAo5H4YmL8EGOuGUQxDOiw5hs
	AcickORCEoEQsqg1tikPMXKfzrHRho53zkEcZOrYNTOLyrDSIIFdQUW9FyfxatsKec/QxP
	3498AqSTWlbXJCM98dDOZM+C7tJIZ9+b19uZka3NAS1QQquIjPDZf8trSnbk/49BK1TMbx
	FWlIHJY95To1bB5mvgIJGJE+HEvyzqeXxz8qfdp+ZDLqihr6Y2DxpnWpyWWN5A==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Fri, 18 Dec 2026 12:04:07 +0100
Subject: [PATCH net-next v4 4/9] net: pse-pd: tps23881: Use new mW/uA
 conversion helpers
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-feat_tps23861-v4-4-932bd38b723d@bootlin.com>
References: <20261218-feat_tps23861-v4-0-932bd38b723d@bootlin.com>
In-Reply-To: <20261218-feat_tps23861-v4-0-932bd38b723d@bootlin.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: roman@damex.org, maxime.chevallier@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com, 
 devicetree@vger.kernel.org, 
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Now that we have helpers for the mW/uA conversion, use them in the
tps23881 driver to avoid duplicating the code.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
 drivers/net/pse-pd/tps23881.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index f5d5ebef901ea..2daad7bbce623 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -444,7 +444,6 @@ tps23881_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 {
 	struct tps23881_priv *priv = to_tps23881_priv(pcdev);
 	int ret, uV, uA;
-	u64 tmp_64;
 	u8 chan;
 
 	ret = tps23881_pi_get_voltage(&priv->pcdev, id);
@@ -466,10 +465,7 @@ tps23881_pi_get_actual_pw(struct pse_controller_dev *pcdev, int id)
 		uA += ret;
 	}
 
-	tmp_64 = uV;
-	tmp_64 *= uA;
-	/* mW = uV * uA / 1000000000 */
-	return DIV_ROUND_CLOSEST_ULL(tmp_64, 1000000000);
+	return pse_uA_to_mW(uA, uV);
 }
 
 static int

-- 
2.43.0

