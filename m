Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410624;
	b=pIZkPu9T3ZpTqrbr9+Pb2xvRbduX84h8VaMvvHWWxgfP/ry2fkB3//HZXH0pnx9LYzIP
	 3JLL4qGeeamsXT4ezln+xmI7e2Rc/s9jN8wsdOAwPv6OscEgNnYURSg1dauxwAAF2X9fu
	 q+IOOlx+yrJRfxPOYHMwUtr/reI2I+D7AEVZPFJgUtIifraX5tKm/FeGs7z0toLGSdeHL
	 qH+Hvtli9WF2XV3MKWUt/o83kH/IaBjyNafnjYqQ00X16QmDiBX4Xz7+tO7s8gtPu6X/7
	 ShkzJAMH88vb5AjPYtOWP2PR/0Do/4+SgMUKEQYF78SyXqZJ9Pper55tsLyB7REREQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5R+9nsKiQhrbUae34WfPRAMdfEeGJvXOxGsBXSdf3f4=;
	b=t4LN4GaGElEl71Se8x9F6lYX/eFQ1CVV9MAWn7KkoGk0V/X7y7H8EeBDzTKKkHsVdE5y
	 xeLmY6kffv2efIdG/Lx5NoeUiZu7l63BKTjJo57xf0N98yQffp9gszgDplE2PhXyTX28u
	 7wt3VqJw1xRdAbFoZSxGnSnTGOukKkiH0eOwCuAlJ1k2y0e3fjLG5gOtcnJnWQaElChiQ
	 o4jKtFC4lwaOX1+y7X6qYFSv6oWp+w8zp7MwoWNEVlETMJOmkrEcvhZNWGbaS0NKQYeeX
	 c7HIFDlL+L6jYWAOhK6QP6J+yzMsYkmlHRim3p9uE/kuHJO5L/+pcO4dwikwkt7d4sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeOhQYaw;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17AD606A69B
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E17AD606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeOhQYaw
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so1569616a12.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410622; x=1797015422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5R+9nsKiQhrbUae34WfPRAMdfEeGJvXOxGsBXSdf3f4=;
        b=qeOhQYawfX0q9BWB4rXMPds9Xdyt2BE9A11x8RuJMIsDkp7NNEXZTmoJVyvCmG7Zud
         +2hmycpCsayWZBKFSlnkhv+9Os5bLnCZgLY3EdiYvX7fD2K7vfDHVe+/Oi1nSIHSrvf5
         GH/af004EiyMN6pgpm0KWJkkVj4qQWax+/YH0MOtoxHi+CnT1VFS8vxgh0xxLhueXUgr
         8Rl4Aiq2EA4uYBW4lQ5iA6JizgdTfmMIZfqDtZKWfJA/dYnM+elDO5MabXzafct2PGdW
         mKYFwTRRA7lvzZhdNMrB1bbrfX1m+zkoZilJeWF9j1QO578eesRaoTHtHLktRpP+faoO
         GHSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410622; x=1797015422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5R+9nsKiQhrbUae34WfPRAMdfEeGJvXOxGsBXSdf3f4=;
        b=aty4KLu8GB+WZUVBUnW518MDWLAxuTqy6hi0Yd0tcE1jTFF1Uw9J5G2RYe0gKgVD4l
         +CMRiQNp7rB+IHKbmiPEBnQfbiWaoxdnffvxfSb2GzJbrTSIpuBrVn5mhKe9p0MayFWA
         ndN2IB++cAjGn2xqaY9uN/a2yAkNGgqDCHn8/iqi4F7UR1qZ3pzRK03e/ylBcrREhy2F
         LS8RmYbveJYih+iHytrW8vcRlSUMsFXhJp64FhIQzvm1rUgN2UVjEn73XsSzYa8z8JV6
         UTHlQRj0z0LXYGVMLSd2uVjeZ119ZNJS8/oqnbJPENyqwLtoYRSkNV1kyMKga55sgBoX
         xM9Q==
X-Gm-Message-State: APuU4Z8SUC/gGr14eDn130saIB7nFaUnJasJLI+4+iyRLuru80GnYAdk
	OXKhGCqqa7TQk5DQPvhI45qjLB1NNvLB2AYnKm217nHf40Z15o4ERuzSmmBGS5IKZAo=
X-Gm-Gg: AZFdTZdh0qPh2sw2DX4uS3RuTRCEk+yAEiurEYvFElZ3TZx4AlPGt5q/Q2NgOVqWKSi
	kDim4OZHPVMuP39bUy5bwOGLNWTvmyrSD4gMAS93f/6ByAQYehJ7z0FooL8XpcS1NO0dMNS4wXq
	f/Nw6kN1afI6ptD8gEqlFgpNtdlwS9jUprE1kskmepA2yybpuw/onbX8EHLz/+64LURmSOYymNF
	9BtUydCsqpaukmKx8Qmqzd9qc7xb+1sRKMnkNRyTNnbXn/HFK7VOakNR/c0ebbPjcODmJNkLin0
	gqbVHCoAJT49Kro+0xDZghC6IxaMmYiwXOq+xM9qkuy1w0hAMBzj+zO+7bPz90YjtKxn7XQp2d/
	caDI3cKIAXt95UT7nL63CMiMocCFAhtO/SYodz4+a0ySnEuBl7dm8nMR9sCPhlflJnQS7uMMhfL
	vXNIcJyBGutoOVNWTwa5gebystBZBj/MMKKSqQvOtAMzS6vUAlME21jAX8e/bATRPtsyx7H3nBw
	eclJYCWOPiOmSGmtl91250awc6kdb1qEzD2Jx2G1fxePxh2QsK4GLkGVFcc+djnuVQr3hTHamjx
	FTTU3d/m2+XbvfqAFwYDO6u+ZMUBQUlsiZ9jmGg9AX7d1lzPUkd5xGKHODPSmb2SG8B8qj8=
X-Received: by 2002:a05:6402:270c:b0:6bb:2049:ca80 with SMTP id 4fb4d7f45d1cf-6bcc1c14f11mr2100772a12.25.1796410622204;
        Fri, 04 Dec 2026 10:57:02 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00d2b2sm1197070a12.35.2026.12.04.10.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:57:02 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: netdev@vger.kernel.org
Cc: pavan.chebbi@broadcom.com,
	michael.chan@broadcom.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Magnus Lindholm <linmag7@gmail.com>
Subject: [PATCH net 6/6] tg3: reject an empty standard RX ring
Date: Fri,  4 Dec 2026 19:54:50 +0100
Message-ID: <20261204185640.2332668-7-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204185640.2332668-1-linmag7@gmail.com>
References: <20261204185640.2332668-1-linmag7@gmail.com>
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

tg3_set_ringparam() accepts zero standard RX entries. Ring setup then
skips the RX allocation loop and posts no standard receive buffers.
Reject zero before stopping the interface.

The ringparam case of ring_reconfig.py exposed this on a BCM5718. With
the preceding fixes, its traffic check failed at zero RX and 31 TX
entries. At the same TX depth, 64 RX entries carried traffic in both
directions. The missing lower bound is present in the initial Git
import.

With this fix the same BCM5718 returned EINVAL for zero RX entries and
kept its ring settings and carrier. Changing ring sizes resets the PHY
on this 5717-class ASIC. The ringparam traffic check timed out at 1 RX /
31 TX within its nominal five-second startup window. In a separate run,
peer reachability took 8.7 seconds at that depth. TCP then passed in
both directions.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 drivers/net/ethernet/broadcom/tg3.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/tg3.c b/drivers/net/ethernet/broadcom/tg3.c
index 7ccb78222518..0f4343a79cb7 100644
--- a/drivers/net/ethernet/broadcom/tg3.c
+++ b/drivers/net/ethernet/broadcom/tg3.c
@@ -12585,7 +12585,8 @@ static int tg3_set_ringparam(struct net_device *dev,
 	int i, irq_sync = 0, err = 0;
 	bool reset_phy = false;
 
-	if ((ering->rx_pending > tp->rx_std_ring_mask) ||
+	if (!ering->rx_pending ||
+	    (ering->rx_pending > tp->rx_std_ring_mask) ||
 	    (ering->rx_jumbo_pending > tp->rx_jmb_ring_mask) ||
 	    (ering->tx_pending > TG3_TX_RING_SIZE - 1) ||
 	    (ering->tx_pending <= MAX_SKB_FRAGS) ||
-- 
2.43.0

