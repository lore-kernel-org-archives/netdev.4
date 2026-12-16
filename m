Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445824;
	b=krY7B3YiL79s/OQCr/eJhUQq/vPBQIFXXV0wgWd8DZKF/OLNL2JV6N49qi7y+bzvGZJy
	 8U6OykXvOcWUVZthHxjG02CXtJs7iyMp8HKbCRPwgMj30aNMnKNBUS8oYn/Nc5SyYyCPY
	 mo3CEaiY1cHcNma/PShdCwSKTwFKzWFsgODTT+V34dXwky2g4BUMD2f4Rbgl8ZuIvx0Ow
	 qim9/qbNWvuxxTZ9vSv5PGK18xpcwkknE0trfP7cfq30yzs+28p1O+HPFwmaMy2bNX2ky
	 OLZCDW3YsVIAXBwHWT+/fo9/YRV3QC4iI0ShrV5fyziDp7PHRUBR6UmBkChsXvWrHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+pq3N2av8xmDafArfObBBnoqNps8ahR5+rfkNBnTQdY=;
	b=3HCLrDlsTET4ARHvMNa9AhED86XDOQs7FOZJ/WFgomPdG1g9X7sIqmennsi/PfnbSg8D
	 7RW3dJo5O6x3uay2tvHs+AAfsyn8UTgKNjLm2VNc61mbeMj/mehbMVtCA8jhtbm8T/Cfr
	 YzvfgWFIcUgKRQaE7lCTswKXSohOX5Umx2lfVdXaYZFrbko1aGwW+PuGVKssPo1mdB6/w
	 CaS+ek/wnwqa65auPPVfUXjU3j+h42XcgLeQ+U9oiSRQrtv4snfM+ikJx9uSJx0Sp8gg/
	 n4ZY8145458Z8IeXEjrSnTBee3nSbC8NuIbSwDoxQRWmMH2qSLeAG3fJKMK3Z+ncZkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNJWegz5;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD52606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oNJWegz5
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94bc68130cfso208846385a.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445823; x=1798050623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pq3N2av8xmDafArfObBBnoqNps8ahR5+rfkNBnTQdY=;
        b=oNJWegz5CYoNsuk7DNBsSfutDZQMpWAKuP6OG7HG6fHyCsfPt2j+JwDDJlzxtc9wp7
         FXXn5kJhLHwB1khDdtu62N4yW3u1zlLlsTU5pQEpQtU4QkvpIrGAdc3xOpj+qoD+heg4
         6oVwqKFyFms2f9zNNy6K1YD6igQRBdD5HqbObfucokzfkLlDo4bwyQO8FJ+1TsssXeuN
         A7qiKGJ8GgauOZl8xJCMyRLCZRqgpjoYBu3WRyJuTavM59zibaSMzE3QRG9aFJmMiLFW
         gVYTmfLw/tHRG94RjJDV0kZSfOp6vYWXQBEH1fCcDG1E2STveu2TAR7THLPHzjeBRm2g
         BKig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445823; x=1798050623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pq3N2av8xmDafArfObBBnoqNps8ahR5+rfkNBnTQdY=;
        b=KziPh3J3OSfgy16NogIRgQRA92jH/TahP/xgYHuLxaFpKN0G+ky+hFUd5zZe+2YZ/d
         5NRumOMY5hlkrq+UlXsC+qECSnUGlVvNDo/a/KHI4pGthraBkk4uEaZ6XfYvtTbxbQt1
         eb0MxmEa/bAcxYz+yN5YIu/sBRk5wZky4YQaDnjdSr/i9+bb91WSVunaLGq89S26UCtE
         PJ8wTJuzQGyXDgCb9tqZssKtgZRYC+6D2b8N+ZICom6O8YiiG84HUM+YhzJFsMwKk92M
         3oRuV7qn36PNxpedTOZGlScxPviTsXanmK1J9GOdJPjhSM1FmYLPPX5mIas7RslPQ6vx
         Cy8A==
X-Gm-Message-State: AB4q+uGJ/no0cUxmHHdR5hDo6crLDw4vPJLNS4n18yfsKgFott9u8JjI
	UbjzuyQc/1qpWrZFhsT6JNF8ZXH3rJo0BmOdXrkujs3y0p/Uu3MIyMu4
X-Gm-Gg: AZFdTZeU39A1TfnXwbIwa/qDjoVuYu1zrM2vMLqyWGCiBHyock6enBEARZmPgpKToJt
	WkhEyNTAIC5XZ2oGp5Eojvvim+BKNuRcRTCuJ9U7z7qUMAXC3FJpgeu5TNTydjph+3Gdws0L3jx
	VhBh0E0X7rSzPqped89QI+gg52vBHSaZlSdSjXIjoW6s8V8P7bxNoCFGLNrapeoxyBBhiUfUDM/
	KE9ytddWvGbhFRr6KAP4PSb/gJ9PeNfjB+sp+izls6hLC0SODR0YTnxBkRYGU83PDJGxI0dx3FD
	1He6On8Le1IgaXUQho7Hc3Y6fxGj7AzFxkmqD5Azw9YHFHVRTD1K1M9PY8F66f/W43rHwp+l5pf
	wbNX9okIwT6uh/861Ss3TkAbp5fxoT6GOg3hCckjFua7Ddkh2Jc2IHKqMBRIIMThP0Mdo8OoPmM
	hJznO/ltKQly9uIuZQzmPnH9HcBJ/YXBOy16hpkIRmkiAOFXPDWDlDON73Vvbrd03pBc+C7sR0i
	gyow/coFQW/jQkH33HK4ErT0dBw9mCXq98sXFWBTfvrmV2QgksnHjLVIEMiGqJk6w+MijlTMU6S
	B30HTN+yRrJhAyuv8O7JGNmajq4+g81puTdDObUx1jX5SR4N1/6J8iOjIm45y9HJIqZxassUHkD
	iEKMIUm7/pucBR7FYgIcJW9yVc0ycuaPsmmopz6ZS/ts16pE=
X-Received: by 2002:a05:620a:3b86:b0:94e:5509:ea05 with SMTP id af79cd13be357-94e5509ec37mr169243285a.83.1797445822889;
        Wed, 16 Dec 2026 10:30:22 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ab75e19sm234586885a.4.2026.12.16.10.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:30:22 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net 5/6] net: mctp: serial: recover from tx write errors
Date: Wed, 16 Dec 2026 21:30:06 +0300
Message-ID: <20261216183007.55-6-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216183007.55-1-ndokutovich@gmail.com>
References: <20261216183007.55-1-ndokutovich@gmail.com>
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
stopped. A later wakeup hits the invalid-state default, and reopening
the link trips the WARN_ON(dev->txstate != STATE_IDLE) check in
mctp_serial_tx().

Finish STATE_ERR like STATE_DONE: count tx_errors, clear the wakeup bit,
reset to STATE_IDLE and wake the queue so the next frame can be
transmitted. Ignore a wakeup while already idle, which can happen when
write_wakeup races with frame completion.

Fixes: a0c2ccd9b5ad ("mctp: Add MCTP-over-serial transport binding")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/net/mctp/mctp-serial.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
index c07f6fcb4036..02a6469205e0 100644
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
-- 
2.43.0

