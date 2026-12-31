Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693119;
	b=JtoIhwfnPsB1YFouxXAbMfvFQF8n7zvm/8aGpNeJI9stMYVJHBlPiaDFed3VUXMIqf5W
	 feUv7XdfpOhvTstifIHBgfTpfZjK/pzU71IoB0i1weHf1YJFrCZgI5VO/zb1AWoBbzBIh
	 aq+DrdehlzqKkb+n67yTkgriiFc6swzeIEcVYhpiCaVjQ41rkWs2bmtqL2aP0TBnCRVRb
	 eLydVhpZ0UUrM/C9Bn8nPwWLZyZZQrFdP1LcqkF1qS1VNblgIiAqP02/tFp7BSdvrkvXR
	 qbjzsvnu9fnDfb9HMpnyaV7h1NAd68tiIWsmT0O4R2ipVzZkXrXwSw9mPpm9lbLP8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2s1mhQRDzC2NRVeRrWEIHrzGnamqK1dczUSnSz0By24=;
	b=skieiHv68QTTb3593jO2Gni5EcL8bbHYtpw8V4/JrmpVc3dn1FXueO4XXNZk/eziHMGP
	 CizVaMQXVqTnUXLs+R/EABmmIoaG5WZobArZ6XTB3c/atyfUse8d3CTieHBVV+/z704+Q
	 KJaBIVVAvfr/xvw1nCvEpB5GEwpgqoBCrBQyVQqoOVjUsDgjyefEjthLt9h+Lxu5o7EF9
	 F9jgBI+I9duJHAyjWwslkTdv169jPZ4QEMgGSeQYh8qisvlJrXaiIQr2y3+EtoznqjCb5
	 4NOXpxx/IBUCM5jTJb8MDSZMcouOgaTVkTmLR6amqUwqCa/oK+mDgN7wlYblircp6cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4RBuhNG;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7C2606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 04:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB7C2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4RBuhNG
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa42d64daso13071310eec.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693118; x=1799297918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2s1mhQRDzC2NRVeRrWEIHrzGnamqK1dczUSnSz0By24=;
        b=B4RBuhNGfXwal7duO/cpwtqAfs8zT9t1M/rYMt9aQ6FGiZjG3odNzCYJO6GFoN0Adi
         K5iacsCbuFtPND0RwtAfseyMxRP6j18J8UpkYvQIcKTO8gxnbqsgMkD/1IJKzHexEXDD
         v9DEINRLAMrAEp5qCaNe5FMn/XPvHs/HRRF1OjBp98MN46xQmWrZPur+GJKSY1ldU6QK
         AA1wZ8ciwOxoP6cyMC1P9Yy3NkbJY8Y4QhLgbeKnpvn5jGWKG6+KkfrQ4vKu6fpHOKBY
         0Tcu3+V2CJlnoeMPNBUVG9NZfnqjXTtZ/rbjyxcNO0SnC7D4V5cUTNCKyXA3Xob+8fU4
         dCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693118; x=1799297918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2s1mhQRDzC2NRVeRrWEIHrzGnamqK1dczUSnSz0By24=;
        b=Xbgsyy/3TYvfoifHpdSlPyCMpKhgUKWrmwPZf+QqBcQR/ogJcK6gMuV6wS916ovPC+
         BbvJfZa4+HnsuJjt+rW521FgL0Gu8yB5u+EUUIztV010Fm9bgEmmFjBmQEo66mjJr3x5
         IsV9voA438GF2Xf2K73UBOXkmmbRL6230MxT3/F8B4QBAS/rlUYCQb6afJMdi/IexCi0
         086juHMvEwuipZMzMVrTF6GwV1W1iZTzb3a00maKS3JM1zNzOw5PNyCb9K3Gwf1mpXKD
         jznITBVkCoSNwXs/yo9N3OXJHceSQlVkjzyZNc2jyyZvaGiV2OHQGNoce6czGK/6F281
         E1CA==
X-Gm-Message-State: AB4q+uFjoVMmtqZFdB5fsdCip+B/G8UewTZxjzNDE0A1r7jOvCXdQQ93
	+o10mDx3ttMhvSx5afaCvcZjvfARjZoplTbLhkZ77vWSgZM3K5Y7moSB86eK5w==
X-Gm-Gg: AZFdTZehz4ztP2DOnvScHBGf4gpOZI3zK44H6s63iEMZCw2b7Ddu9dClx0frN9LXxlj
	+Bfez0laauliUloQ9BW4N4uyGY6N1jvkwMr9FhmipZydGN0HI7O3lYXLtBCiraX2Xcx5zckiONq
	wk6eSdpU15TCg3T8yqve0T1xZH3PEYdWOM1HFeeZA8/ruHWJuwEZBEvKACSQzrtNw/lv17Benxp
	tjur/17cB97u1KxxY6DEM/bdamVQwZtkggOQ/oXfs6W17iGzNsbZPnzzorYJemRoQOCDwaTokMa
	Fx8Z7lJdgX08p4bpVRfpwdMlioMAkM2K+qzPyr64MkUyDF3XRLArzr4vJtvr9VogctJQOFpxiKa
	MAogbDMGe+vPyFgS4hOCWNCDvbCtrKJx/0+RsNEhlj0cht8LecK74645vi4wgOk+LAxY+qsfM3s
	HGyVXSJWaff51mbECNxZzSwryP3eKF9Eh9WqdVT1mi7jNFwN+T2dStxZVYaIWxDoF4paXqByHbn
	/QUX1KYa8h34aDDt0H9UIQsnsYHICofH3A9T5cyTlh5W7WeYbxueQW8tW9ClVC5PwkSTD67DPvo
	7/Mx//aMk3BkWHY2uWSsNTEQC04oQ+MEN0qlRyT1w+8sPQ==
X-Received: by 2002:a05:701a:699f:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c9b8b31eb3mr27014621c88.19.1798693117824;
        Wed, 30 Dec 2026 20:58:37 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm109122968c88.0.2026.12.30.20.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:58:37 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: slip: handle negative return from tty->ops->write()
Date: Thu, 31 Dec 2026 11:58:31 +0700
Message-Id: <20261231045831.535518-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

sl_encaps() and slip_transmit() pass the return value of
sl->tty->ops->write() directly into arithmetic on sl->xleft and
sl->xhead without checking for negative error codes.

If the underlying TTY driver returns a negative errno, sl->xleft grows
beyond the remaining buffer length and sl->xhead moves before sl->xbuff,
leading to out-of-bounds reads on subsequent writes or buffer
reallocation in sl_realloc_bufs().

Check for actual < 0 in both sl_encaps() and slip_transmit(). On error,
clear TTY_DO_WRITE_WAKEUP, reset sl->xleft to 0, increment tx_errors,
and wake the netdev TX queue.

Found by code inspection; compile-tested with W=1
(not triggered at runtime).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/net/slip/slip.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/net/slip/slip.c b/drivers/net/slip/slip.c
index baa205a50826..da136c012a6a 100644
--- a/drivers/net/slip/slip.c
+++ b/drivers/net/slip/slip.c
@@ -407,6 +407,13 @@ static void sl_encaps(struct slip *sl, unsigned char *icp, int len)
 	 */
 	set_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
 	actual = sl->tty->ops->write(sl->tty, sl->xbuff, count);
+	if (actual < 0) {
+		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
+		sl->xleft = 0;
+		sl->dev->stats.tx_errors++;
+		sl_unlock(sl);
+		return;
+	}
 #ifdef SL_CHECK_TRANSMIT
 	netif_trans_update(sl->dev);
 #endif
@@ -442,6 +449,14 @@ static void slip_transmit(struct work_struct *work)
 	}
 
 	actual = sl->tty->ops->write(sl->tty, sl->xhead, sl->xleft);
+	if (actual < 0) {
+		clear_bit(TTY_DO_WRITE_WAKEUP, &sl->tty->flags);
+		sl->xleft = 0;
+		sl->dev->stats.tx_errors++;
+		spin_unlock_bh(&sl->lock);
+		sl_unlock(sl);
+		return;
+	}
 	sl->xleft -= actual;
 	sl->xhead += actual;
 	spin_unlock_bh(&sl->lock);
-- 
2.25.1

