Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877576;
	b=NDOrGOShzKG736pxAjndUiErXSmj9fvcQNJxbfvmjI2IRXhMucmr3cfiOLpA9y8/JXZa
	 Z6ClmEKy4eUpU2t6ENK6HtilGxm93Cm9Kp9xqMgG4iDC+F8yQTRqRZyj7n6ImaK5u1D96
	 o252uAlj/pTt9xXls0T8rRGXER8ZOYd1PNsM78xiCXucugqc70IKFXsbTneFpHGiQ9/FZ
	 cONZtgFI05qqLhxUwUKlsRxW0iZbbedi3bqjgtZVDaprJyMcgNLokjx993twdgiSCke3w
	 24BJz8KbsvIF34YtMi5yonEccoUJaFAzzyxihjsJEJ2yB45dHqcbHgQuPT7G5BU3BnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7Je1PxEMgY3rXPN5Ja3C+kUkLVtUdbj7GxKe++5L4aM=;
	b=urCqeW67rBKcwylKs//3xcdiN+oR7AvWMqD74o82O7yP8w9j94m9ahxN1dZKbjhD1WtI
	 Fi7hkkTkeGxRT4+pxwOpvKrYcLA1m+BakUf4/q4mxNAaL5nxor76JZLym9QFq0KOwwoni
	 zzPldhmHMMiBB0CciyUBF5F7XivlvxWYs8UyO1y9H+9HmPQdxf/ZdiFqtXfxiYY3rkyqx
	 xtPMpSU1ZNOQzDFO0K6VZzIs4++1wsSgPSDJZsMOImF10Ag5R7/QAbKymdOsFSulTw6FV
	 Cn4jP79F/gLtGudiWYKne37HMlXgUhZU0Inp8+p+A4jnzMtErBps0VlK0IgmA3ey6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMaas3dJ;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E20F607EB28
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 18:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E20F607EB28
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMaas3dJ
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-951589aea94so258500185a.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 10:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877575; x=1798482375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Je1PxEMgY3rXPN5Ja3C+kUkLVtUdbj7GxKe++5L4aM=;
        b=xMaas3dJiKiFQlJUXV3IB3DZZOGN2C8xYhiRdfBP/JkqtUNlhfItjlLzmGHT/PniTa
         lv+4sU+3PNQvTzjyikQ56zyt7z4lRBcPDeDrNRj9h4RzQ51vlDK9URVfzm0U0fdwMm6v
         WwLCcT+qLDlu/NPpZkBASlxqxJTKDjhSSl8FSaeV548POXoErZStlwr1vp8i27zz9xll
         Hfno9I7P2IRe/5dk/7+snx8+v79PgAcukWjxOXuDg6HDRRC66dTP/B+NJsqvQm0Q4N0D
         8RJIi7ugfN/7buj8//W5Wv0V4zR3l8bpBtkX4x1lmhUy6ai+rqRwiIDOOxs9s+8TlTal
         eYHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877575; x=1798482375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Je1PxEMgY3rXPN5Ja3C+kUkLVtUdbj7GxKe++5L4aM=;
        b=Vc7JtRiK7L394/M237pmncHuzkIj6jzU7YbN8OkWznV8UdrNtABP6Q7xcWbie7ErKd
         KgLZxX7SpyxhSqUkJTi6IHcfIanPiEv/y3mR+JaZxya+12N9a5N0Pj8PBzQ6SqgDOa2v
         vFsqsN5rRZMHP9Qir2trwh6KPSWa3j2yiaI2eq17JtDSSVrHuCGAmjtFArBkJUorPexM
         EPMjINgtwAw0ioRUrZQUhM4poVaGJoxga3s84hSRxVZzBd74zu909Q/4b7xiTM+ixT6e
         qU0UCELvz3ZBO7SA2PpQCpzznzmz/8E5dPz8eLFG2EatFAz7LkvRtE+2v1tXP/r3ibsq
         zqVA==
X-Gm-Message-State: AB4q+uHVA4CpAUpL4hiD22vi/gbLSdFGh/zrFhp7p9EEC32HPoTcMCv4
	nP4ZBaRuu7eDtttDFiTDhodlZGjUP9RgvFiB4AMVv4WWQAVirML8mcCY
X-Gm-Gg: AZFdTZcNnz7e8EwY8cNm2y6foz/zireWwf/77izcLQczG7qZCx5Ubexfvmv1ltUeXrv
	bCt//db/8lekVIbqiKaj9wdfdiNgX/ZZnmY5LbCEwi5v1agHdTvba+bu/Pc3IU6hYzBlU4EXlyE
	fj+IG6VyH/49hIZX6kBLB2JjIkY9L3SPFEo/QjR933dH3LinYW7Tcr7DqBneUVpoKy02uszl00q
	z8QfQdMyfFPRuJ0X0XEW0Qo0/3UC1T5BhoKwlSnz5Oso1afILIpJNHx+cSPXcaC0C/gAWpyXg9h
	uuHmn1YcCetOC/AmOMHLTemUku0TpbMsnF/We9Iu0enNSdjDFTQ60378tbgX/bSMNunmSJMWcpi
	f76BDrlbp29b7RxeVWoQQ5Yg7xCUv7DfiuyomZ0+SfvNXuzp9kAM9J7fsK5X7f4mPZ+nwdiCi1R
	p5IwA34O3+kBG8uiGxgbs7Q+2nixmA/esNRxv7s/tfH/Nbv0BF2XNq4tH4yCx3B/SFaKc7yUfoe
	Ie85Foaw3hRvDUxWBHntGmQaGovqe0smVKaodKJPnec/pkE4/fkq/N8owikNUz/PwGu9vY1uZZp
	hKvB07TSEO3vlw4yUbp2xO0I5rE1AfrVzFAHs7bh/Mcw39fEASlFGP6VH8VEYw0o/0m9hXUnRm6
	QRwgezHqnXxT/qNC1YC/EJm/35Uk=
X-Received: by 2002:a05:620a:9447:b0:955:a5b7:c7a5 with SMTP id af79cd13be357-955a5b7c808mr141612085a.75.1797877575491;
        Mon, 21 Dec 2026 10:26:15 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953486285aesm408982885a.28.2026.12.21.10.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:26:15 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net v2 5/6] net: mctp: serial: recover from tx write errors
Date: Mon, 21 Dec 2026 21:25:59 +0300
Message-ID: <20261221182600.50250-6-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221182600.50250-1-ndokutovich@gmail.com>
References: <20261221182600.50250-1-ndokutovich@gmail.com>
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

mctp_serial_tx_work() only completes STATE_DONE. A negative tty write
leaves STATE_ERR with TTY_DO_WRITE_WAKEUP still set and the netdev queue
stopped. A later wakeup hits the invalid-state default, and the
interface stalls permanently: netif_wake_queue() is never called, so the
core never invokes ndo_start_xmit again; a link down/up does not clear
the driver's stopped queue, only detaching and reattaching N_MCTP
allocates a fresh device.

Finish STATE_ERR like STATE_DONE: count tx_errors, clear the wakeup bit,
reset to STATE_IDLE and wake the queue so the next frame can be
transmitted. Ignore a wakeup while already idle, which can happen when
write_wakeup races with frame completion.

Set TTY_DO_WRITE_WAKEUP while publishing STATE_START under dev->lock in
mctp_serial_tx(), so a pending tx_work invocation cannot complete the new
frame and clear the bit before the producer sets it and schedules stray
idle work.

Fixes: a0c2ccd9b5ad ("mctp: Add MCTP-over-serial transport binding")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/net/mctp/mctp-serial.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
index d084efd59a46..9cc3ff4acabf 100644
--- a/drivers/net/mctp/mctp-serial.c
+++ b/drivers/net/mctp/mctp-serial.c
@@ -216,14 +216,20 @@ static void mctp_serial_tx_work(struct work_struct *work)
 			}
 		}
 		break;
+	case STATE_IDLE:
+		break;
 	default:
 		netdev_err_once(dev->netdev, "invalid tx state %d\n",
 				dev->txstate);
 	}
 
-	if (dev->txstate == STATE_DONE) {
-		dev->netdev->stats.tx_packets++;
-		dev->netdev->stats.tx_bytes += dev->txlen;
+	if (dev->txstate == STATE_DONE || dev->txstate == STATE_ERR) {
+		if (dev->txstate == STATE_ERR) {
+			dev->netdev->stats.tx_errors++;
+		} else {
+			dev->netdev->stats.tx_packets++;
+			dev->netdev->stats.tx_bytes += dev->txlen;
+		}
 		dev->txlen = 0;
 		dev->txpos = 0;
 		clear_bit(TTY_DO_WRITE_WAKEUP, &dev->tty->flags);
@@ -254,9 +260,9 @@ static netdev_tx_t mctp_serial_tx(struct sk_buff *skb, struct net_device *ndev)
 	dev->txpos = 0;
 	dev->txlen = skb->len;
 	dev->txstate = STATE_START;
+	set_bit(TTY_DO_WRITE_WAKEUP, &dev->tty->flags);
 	spin_unlock_irqrestore(&dev->lock, flags);
 
-	set_bit(TTY_DO_WRITE_WAKEUP, &dev->tty->flags);
 	schedule_work(&dev->tx_work);
 
 out:
-- 
2.43.0

