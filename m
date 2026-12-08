Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756171;
	b=4AT1SntApjrcNdofjex7bMQWG/DBLk/pGM35llzv+FrGlBAq1L4wDMlrzQ7Z42RmIn0K
	 IBksuBNMzxXmGliuPlKKJTcpT/GA8VrySY2Haq2oAHIornrbapCIWpWMn0N8y3AxTpHfP
	 BYvkafsLNoX3cLAwNxdeuI8khyRgyaEBjsiZmZUGEFZ1diMkUZeyEIVOFQHItP0nUGdGW
	 lF3VrPkka5yEtqnYYvHNNCoFiSohHqdqC2nFZm6BpjH/jUxQICaNxAvHImsBKx6TZOleJ
	 4nDUcVrlkE2paTWaOvYRYgDrttp01nBmKvT56y2yO84gKJ+25O6RJklH2UZG4Dg9cug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D0KzeAcN64ERvXQl/bBURf974aoeRRnJBEwMU48M4jM=;
	b=IfLdut1PQtsS/f9/AQtKUJnj7oipEPQRlGhwr+Zlf1zbpVp25v6QXv32I/am9khKYR44
	 VD/HqWDEmwp2UrZTbICAFMDgnOyl+tfW6+ouGBNn50hP+48xGn3R2CTgydlLGfbsuKTDT
	 +Or4i+st8FC5oBwouYla1DuXg8RA3h+HxrTkk6HpH3+PmbXFiV4KpoXtWg4y1RN4FHBK+
	 vIKEw83KmRNWLM2NT2Nn617wreWWLmev17cFvAT9Kl3t05G55HK/IuwEOrFruxQ1bYvpU
	 4+hmscrsW2ILB9EUy8lg4L+KYMEWcxb7HtOSjMLFs6wGWqr5ZUB4mesSJFwaRmGEAZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSbSELlG;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BD7606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSbSELlG
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so97321a91.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756171; x=1797360971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0KzeAcN64ERvXQl/bBURf974aoeRRnJBEwMU48M4jM=;
        b=aSbSELlG/+1lZcL+O3nvS3wvU74Sq/Ni6ol3dJGSx0n0lrVrIwQQnD3swrJFWlke7S
         F3CQakeTTEB9YECdxtRkNEfN1WFtXsIvSHFDYuFg9Z76kT0dCHvQPw2IJAzLrBXq6jyR
         MkscnBfNGsxKt2n4cmZvxv4BZvQmgUdUwdPtkFYMqG2Z8g8T6M5D5ma8qvSB9eU+q5K0
         jUYLS+kXKAwq1HeBNcetkBQ1gBSJAJe8HUBeW7ca6CaKdhbC5RzyTRU/ubhQrSRh6rXG
         MS2FLIJ0BhB3xS4p4hALZr0rtU8wc1+B0kR0l2NuxPlI/f1zjSkvPP5ouCm0MgPb9ROE
         wsOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756171; x=1797360971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0KzeAcN64ERvXQl/bBURf974aoeRRnJBEwMU48M4jM=;
        b=bruujDNoCtsSCvN/hzMqccj8OmmoUSrO+NVR6DcTfIYQgQfpMPNofJmYrZhlY3STOf
         WHvTwxBlzkH5B+FExN9jgj4gtgHsEWA4oBs3OrvjC2k0k1f8s94MZ42gnmr9lEVy8rQa
         ifILXCcIIbyEEha0lvjcyPuT5yD2OleRQR1vXuWEcblG/9C9EzDRfuxtOPENz7ur2GT7
         Omi0lx4W43Ah1DuwZqjGli3mhu4rTON6LeCK2Ch6eLJEQ8JdMqrd0UHzpoXN1SUMQkOU
         MPTQ9Zfl3TQkt764+dlGE5cjEsqAJO3TprH53iBP+uDSqOX7CwVNktFssiTkIqNWlqtZ
         O+3A==
X-Gm-Message-State: AB4q+uHc4v6pwddI43SPpmjkVG/zt5OdwPoAqaaLhJEHq+GXRcHwr4NA
	DUhkg24eqEs/SupDO8FXyulcR1y1F30rhRQ0ouz6qRjrloTCf0OGOdnnIVGUHg==
X-Gm-Gg: AZFdTZcq3Lnz3JRAAuZdNJD4D1yVy+K9elvvVdD17oBBpJkJEyrMeGTLmWWFLxoJE3m
	BLxBwGIdk59zYJbztUOxnO05ULzL+qs78CUD7xvvaDkPv+xx90uZMzlmg7uEln0LidJb6Yj4faT
	FOJYzLaScfHUysqONtOY1t3MzbYbWvaeubbXB79idgS6iHNaC4ssv3XD36A4qVUpddiOIiWcMXs
	B7O5Qhg126YmLCKNwUAGeiczsW/npFA+qOr9HK1uhRHx29ei7kIE1D5o2gI2Pftzie4zdx5eBBH
	MxNu8ML5l4PCTEZnRApgU70gE3h7FCXFvxITDdLyo/nPdamC0119a0sjZJLjKE54LKcBW9pLBga
	0lRb1x0bPSE3LzIkj0Zc/tYWBdEDRUPWtA0caEFFqwslqSrVjccOF5y1y+8ocJk3NGf34TJxJuc
	gmp0p0BossHEYMaXr/W7kBEj9uDuB4B9nmXg3YLeZvrqrDbvN2VCWqjhIjHPr8gvC7qnee7mLpi
	nRE/curZAuCQEAu3VlgS4WZm7TUL3ABfl1C0+scJHG0n/txjQ9DhiANkjvBqWqS5t/z4wHpOBex
	31HbrpoERs6tLjxbvs+WQgFqJftm/tKSKyeU6SEqDeE4prYCe7ixbQZk
X-Received: by 2002:a17:90b:2b4b:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b86f7331d9mr460923a91.50.1796756170589;
        Tue, 08 Dec 2026 10:56:10 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:6618:1232::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87162b3fbsm148991a91.0.2026.12.08.10.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:56:10 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net 1/2] net: dsa: destroy bridge port before the leave on join error path
Date: Wed,  9 Dec 2026 02:54:20 +0800
Message-ID: <20261208185553.621547-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208185553.621547-1-mmyangfl@gmail.com>
References: <20261208185553.621547-1-mmyangfl@gmail.com>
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

The join error path broadcasts DSA_NOTIFIER_BRIDGE_LEAVE before the
bridge port is destroyed, so drivers' .port_bridge_leave() handlers
see the port still bridged. The join and the leave paths, on the
other hand, promise that the effective configuration is already
applied when that method is called; mxl862xx_port_bridge_leave() and
mv88e6xxx_port_bridge_leave() both rely on it.

Mirror dsa_port_bridge_leave() and destroy the bridge port before
broadcasting the leave.

Fixes: 5961d6a12c13 ("net: dsa: inherit the actual bridge port flags at join time")
Signed-off-by: David Yang <mmyangfl@gmail.com>
Reviewed-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/dsa/port.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/dsa/port.c b/net/dsa/port.c
index 1f5536c0dffc..98f0abc64ac4 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -503,8 +503,10 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 
 	info.bridge = *dp->bridge;
 	err = dsa_broadcast(DSA_NOTIFIER_BRIDGE_JOIN, &info);
-	if (err)
-		goto out_rollback;
+	if (err) {
+		dsa_port_bridge_destroy(dp, br);
+		return err;
+	}
 
 	/* Drivers which support bridge TX forwarding should set this */
 	dp->bridge->tx_fwd_offload = info.tx_fwd_offload;
@@ -528,9 +530,11 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 					&dsa_user_switchdev_blocking_notifier);
 	dsa_flush_workqueue();
 out_rollback_unbridge:
-	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
-out_rollback:
+	/* Mirror dsa_port_bridge_leave(), so drivers' .port_bridge_leave()
+	 * handlers see the port unbridged.
+	 */
 	dsa_port_bridge_destroy(dp, br);
+	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
 	return err;
 }
 
-- 
2.53.0

