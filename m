Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025080;
	b=bfUTjtaN95TI1zhwBP39JSqqR9k/GvJEKrnL2MVsC9Kib1tLcNdokI/T+Jk59wEJHq3A
	 J/3MRnLVwkbFO6wDMGaHtfstjswYPv54iEpOgPI8fu56xBeFkBFPoBNQ1uY1FLUrulc1U
	 A1wYyujvaAIbC7LJNMowgSvevnhNprRCkMeHCAE4rinY8VnXNlGYB7Vt1ox4aOFAEodO+
	 k1gCOgTfp9Nwi+sq/Jf+7j3OrWphMu/fuXB9y5KhAH3de1QporthLvls18vub1CMXceP0
	 WIKKHrrzoFqt8ECg1OH3v8Wpv3gfkRwztWQ8VgBWK39oXB2oZNFFgBWxaxqvm5e90RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LRMGcWCWgGze/dyvF3bfSUafdM2OIizvcYUlxjBeIuQ=;
	b=SUV4+KA/Nw3Eztl3YTAeKkhjC4ddYpA30zVjuXxNNbqSLcW3a3KQ3Talt8xsmNk1jv30
	 nF6OSz3WJUdE1oXETwzW0n6mboFASqsRHcnpCM7wbm/2PcfAIKySV/StTouwmvMmU8vAG
	 NR27YI4Fy0XrF5kUhjHTOSXJlWOLapEnyIMk5FNufFvwDLk4YpE+lqVS5wLYnXvEQ9Wya
	 a/1bI0J3TOyiQNUnnqHpAULnx4BwcK+Anv72uY8m8N/fhcFn2pt/22ZRuBzZh4gzllcEF
	 kOCb0m7YeI1UwCwmh4kMUShV2ejhs8LYLP4DBlkilxc3aa0jIgckUgeMVPNgnPRfCLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OR9ZvmEx;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B09B606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B09B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OR9ZvmEx
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso498541a91.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025079; x=1797629879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LRMGcWCWgGze/dyvF3bfSUafdM2OIizvcYUlxjBeIuQ=;
        b=OR9ZvmExMkELCmHGYeau6y3Q10DORSPhnA00JRyi2e8HGpQ47CQZQIGeLBkJatifJE
         //31cSUr9al/PP01aU1do5g23tgjsXYxlu6gzTkvYHB29+22lEnTPFFOZQjcRQeIk2Z6
         gDaTfcWJeJ+KGHKxxAgY0hbs/r7rWWW9LH/2coqFSHIAVmeUCglnRgDx4qsokl7+dgE1
         UvHBwPs185NJ5W8N/ePZoaETF05EmzBI3DSyJ+LWOV5UAXyyxDlkzIc6mwRSI1Vs834b
         XEkcx95oSmY6xFEZBOwrEydkR9xSIx8EpScq6MIBhjlCuk4Jb5ddXc8hDUWw3cfh0lfn
         dSEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025079; x=1797629879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LRMGcWCWgGze/dyvF3bfSUafdM2OIizvcYUlxjBeIuQ=;
        b=C0tehWqPEdy1SYGkTnOD5WtXQmmWLowhcsgTbn3HMcQz1/TmuwarHIVYX8i85ZJLix
         +lXNBRqj3eh0nBmAzATQok9krCjVgVjfdY9wDU8KiDJn6SO1JhuzrcFdfKZnontmHtPN
         mrdSPhznlCXX4tHe5UxQ7H3QzOe/Ox2aKv5jVUE86E0NZNLxaPQ+MFoFJmGTJ+41kpVD
         cZ6cYxT6u1s9k0S2TN1HURfXBSVP+UdO5fP2XFZaZMTj+bfuxOi2OxPJvPoLKNKnP38y
         oONWWeZsp+qefVUSzM/diDCyn7CDwHf6qs6BkeZpbDNqaWxLIeWFvV6WIuRl4+h4qk5Q
         pEEQ==
X-Gm-Message-State: AB4q+uFjJWv60dFgrUtQGIHAMRuYCMFjyeb+6ViEXmZe3+baBV+OZ8JJ
	yfKMBGHMLOC1YZfhLZQAeaADFHgnDEaygwYDLGQZ/6bTEiIBzpZRFtn40p/SFA==
X-Gm-Gg: AZFdTZeURUZSrLBJfkQWA0CRILHAwKVXTSAh6ncWy/KolVrQ0BdNcBBNiyy96RUaVBi
	o6O9t1uDkctxT0dXpcMGO/n4M73lxuVvCQfkM2SXOBoqw9aiodEbrNe3Dpc4rgbiDdSHkaDBYyG
	GS7PHdlEXqMyYoMpiCIKiFruTNcaWEzPx0v/OHP1X6GYH5a4I2XV+YznkFHB/cgA/kj+S0Tw1t0
	WbfsjC00ehv+YMKVudTKm9KzuSDlnDh0BS/RPx/sc2+FAiG5adxFrQgYM4ziIuLNXQwGKQfPVWv
	O5BWRV1aiIB1avv/4fGKlYOn1/kRx2upaTh9eVSZ+7kOvLk/xJ+clxf7GG9//9EDhEFQ68J/MqU
	+Wf/xvImGiUF5+bT69AZn77f69Y7WMuGkwkSiC7kWeIwj8EzH8M4QSiDYcoQdDdRKpl6UxntCj9
	vaPFkyZ25vOqkd40ncWBYsvmakTTnHcUhordlczvL2NY5MZ7d6uNuyEybOrC09QDjrcM/t53nxg
	Iun7VusWHu8XcdMkW2F/FzkFzz0wX2TZPK2ID8Wa4MIXS2iIcw7YPRQ1vSRZbJTxxTVJBjGJe4+
	bDTE0FZo0/XqUb/+JrbF1uuT7yfV6mO19Do43no8bUP1Oje8pYxcyffi
X-Received: by 2002:a17:90a:d64c:b0:3b5:d94a:fdeb with SMTP id 98e67ed59e1d1-3b8ba1df8b6mr3053038a91.6.1797025079460;
        Fri, 11 Dec 2026 13:37:59 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm5346969a91.16.2026.12.11.13.37.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:37:59 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net-next v7 5/6] net: dsa: motorcomm: Treat the whole LAG as a hairpin unit
Date: Sat, 12 Dec 2026 05:37:23 +0800
Message-ID: <20261211213729.1433287-6-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211213729.1433287-1-mmyangfl@gmail.com>
References: <20261211213729.1433287-1-mmyangfl@gmail.com>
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

The bridge port of a LAG member is the whole LAG, so with hairpin off a
frame must not loop back through any member of the group.

Fixes: 186623f4aa72 ("net: dsa: yt921x: Add support for Motorcomm YT921x")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/dsa/motorcomm/chip.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
index ed4dd55ef74c..c92051c2717f 100644
--- a/drivers/net/dsa/motorcomm/chip.c
+++ b/drivers/net/dsa/motorcomm/chip.c
@@ -1351,21 +1351,29 @@ yt921x_isolation_calc_bridge(struct yt921x_priv *priv, u16 ports_mask,
 
 	/* Block from non-cpu bridge ports ... */
 	dsa_switch_for_each_user_port(dp, ds) {
+		struct dsa_port *other_dp;
 		int port = dp->index;
+		u32 lag_mask;
 
 		if (!(ports_mask & BIT(port)))
 			continue;
 
+		lag_mask = BIT(port);
+		if (dp->lag)
+			dsa_lag_foreach_port(other_dp, ds->dst, dp->lag)
+				if (other_dp->ds == ds)
+					lag_mask |= BIT(other_dp->index);
+
 		/* to non-bridge ports */
 		ctrl = ~ports_mask;
 		/* to isolated ports when isolated */
 		if (isolated_mask & BIT(port))
 			ctrl |= isolated_mask;
-		/* to itself when non-hairpin */
+		/* to itself (or LAG members) when non-hairpin */
 		if (!(hairpin_mask & BIT(port)))
-			ctrl |= BIT(port);
+			ctrl |= lag_mask;
 		else
-			ctrl &= ~BIT(port);
+			ctrl &= ~lag_mask;
 
 		isolation_masks[port] = ctrl;
 	}
-- 
2.53.0

