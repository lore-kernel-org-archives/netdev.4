Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174465;
	b=bCqJgMNEw956R1GE9w14ImAyfinHufUgtkT8kRsUyU69AnOeMQcVsWHnEIgd47oTnqyN
	 JjTost1IBUFVomdX79zHqOnSb8khg6soJ2mgz+lMawwGYTtqVr1eREUMTy1YeiMPqNR35
	 YJkUwwNPZaCCtR8Nu2nepf10I4YjMj74+I89G34qqUTuyEWvIwsDRRJ+VqfqCGNUD0XxZ
	 R/Tnxd+Rgbqy1Ki7Ry0bBtA56C7tPcprzrTgp0JXeCkC6hbYMMY1doQhUQyh6jhdAFsZW
	 EL9riUhJIH6sVYL3MAYvu/uZd6oUaq258nhyuhM/Gj0Jx6FoGqgP6HsghS1FFkm6VzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SxnpKG9Y9dc+h+lGgheesO0Nn9VXwPHmK3xZyk3Mk00=;
	b=lYOoUrOTzcwQxuAP66VTvCZGewCLzvvKL4ihITWPeVa3wxgkX3Cenhvstjs9bdq5epMv
	 X2LrOacPpZuPzJq804AXwub0M9vhev8KH7PmVqYNTFf5SFemdAjkms9q8ZMioJnPY+a6G
	 hsz2gIL57J8mfmT0KQAisZozFQ2FdJCmpjQ+3NmZUj4I1NV9hU1FzODfHBMAkyg7ZJED6
	 arhXO/wRIwtCPkyyH044jAG1NlxVFa/pElo3dhLOfx1NzAFgwsnBAT449rBybr3vnIk3U
	 LeFyBKTVbteqAnGxmDjtqr6GTj4hG+dM8fPKtNkyf6VesHE30tzgWVI+x8EXNNcfYOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYumoeBE;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C53C606A329
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C53C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yYumoeBE
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso26659135e9.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 07:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174464; x=1797779264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SxnpKG9Y9dc+h+lGgheesO0Nn9VXwPHmK3xZyk3Mk00=;
        b=yYumoeBEChoGU93weblBwyeXigUcyg6QAgdHMEC2uBiSqtjqCYxbtt50bo3SzSRhQ0
         IqOxE6szrc2vx5elO2FRVVNkwp6OOhYy2whwhUa2jBz2tXkkYkrAk3E65HPWtzOypqdy
         o0iKgtynn1dmD+PI7HH5NoqWIiuzZyXehLqCyz6rn8dF71Rbs2D8pcg1E/NDKu3Z7BqF
         JP1B/XVsALJmwquEmh2O7zN+5SQwJQ0gSs7Td/0nr6j5/6d6r3rHg7VVEHQm63+H+EQR
         vU+A1IYFfSFBH6loROfEHifiqGDXOhIZ0ikrKg6gcDnhJPhEvUdNaMa6NIn86z8cOOzR
         +ZLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174464; x=1797779264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SxnpKG9Y9dc+h+lGgheesO0Nn9VXwPHmK3xZyk3Mk00=;
        b=kGsbypMYX5M+w2QWQQPxT34Nl8KfGED8LmphRz0sdYWWA6+KPnwq02+yq0ZwJ2bFSH
         b8N5+J6heW3XIQF7NwvrHYlcByQmH7VEmAQ69707lCj7XEQ+Ku5FqJTgMPmw/sW2B9CE
         nlzjixX/GUs4XUEaDxOxeD+PWZgmjEwO8RYQqtPWv9g8FVGqzqZm6mK01mfaeqlbwkxL
         JgsgsYFRAR30mRtn8lF67G7dqA6+MZ6fYTHhL2cJoNL5FxBvsSaiDlPi720otBBZcC3p
         rAY7Fgo8So4gNrogUTeL2G8k24p+/OCQE6tpTTwbVBBXb0XDyerxs7dQSCoz1eu1ZRfl
         pBEw==
X-Gm-Message-State: APuU4Z+u8StMqwSF8IqCScKyjW81WPMWL6NEEJZxuaXXkqvxQD6Aw0oy
	B189hm5EHgyy2Hb4Cta44r6Hs5s8d1r2p9Tkfursf60fj/Xij8kCJRAw
X-Gm-Gg: AZFdTZc1+a6HYTf83rIGRBqyzSUyOuXGjzal46+Kxq51PUZ7Z4XdnKEfZKarRC83pl4
	WAm5vGvuPNG+r4VAi6ciJHfKcGTM4MEjwK8wrZmYV8iZGerX5WF9FUqtH7EkTiAqdmLfQXKF95X
	iuJp8oC9EikJ4ffcvDQbo1Iu58Q1Yk9x1GfTpGba+uFSuvvA7EHSgoGstdd70wwZHSoFDoeNLsy
	uJD2P2lc0UpMIV7mPGl9w4ZoTc8VW8NG3QbzDhgWvggYn6OLxqxzydd/KMy4Sv4s24V620zpYx2
	nJjAiENJVg1UAZpyhLRMob4SMkjx4hf0X1kfEUC4ARCzmo65qr+Pggu20Eq4bBM33wiEUhZi03/
	4PtoP3UWXPCgLG9HzvLXyPztjDHozUqTmuqq4T7X9A/S/sBYouSBroOd8Pez/qinSYNrta9uA0P
	p2f1XgY6qgZDI+VRgENOH96bOqBc7a+MFo/lSiY8ure3KusQendtxB6NuPSaYVcbaIGUjvesD7+
	6leaAVfD88J8NVWHsTdHsybSzK/nwVVoQ+YvUx2jh6mYu653SnGdMikXB2QE6gkYQheU2AGI5N/
	yAKf8mjoAEh+QbgaDYfs6q1zsn9vw3sbMKWToZzoA6tZEA==
X-Received: by 2002:a05:600c:350f:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bc36891fabmr67377585e9.23.1797174463900;
        Sun, 13 Dec 2026 07:07:43 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm144826405e9.2.2026.12.13.07.07.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:43 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Yangbo Lu <yangbo.lu@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] ptp: Protect max_vclocks reads with n_vclocks_mux
Date: Sun, 13 Dec 2026 18:07:39 +0300
Message-ID: <20261213150739.916-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

ptp->max_vclocks is updated under ptp->n_vclocks_mux in
max_vclocks_store(), and n_vclocks_show() already acquires
ptp->n_vclocks_mux before reading ptp->n_vclocks.

However, max_vclocks_show() reads ptp->max_vclocks without holding
ptp->n_vclocks_mux, and max_vclocks_store() performs its early
max == ptp->max_vclocks check before acquiring ptp->n_vclocks_mux,
causing a data race and a TOCTOU window under concurrent sysfs updates.

Acquire ptp->n_vclocks_mux in max_vclocks_show() and move the
max == ptp->max_vclocks check inside the mutex-protected section of
max_vclocks_store().

Fixes: 73f37068d540 ("ptp: support ptp physical/virtual clocks conversion")
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested in QEMU/KVM on linux-next (7.4.0-rc6-next-20261211) with
CONFIG_PROVE_LOCKING=y and CONFIG_PTP_1588_CLOCK_KVM=y under concurrent
4-thread max_vclocks sysfs read/write stress (1200 operations) with zero
errors and zero lockdep warnings. Also verified clean apply on net/main
(035e85510185).

 drivers/ptp/ptp_sysfs.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/ptp/ptp_sysfs.c b/drivers/ptp/ptp_sysfs.c
index 8e0e0aa09..f547c1dc6 100644
--- a/drivers/ptp/ptp_sysfs.c
+++ b/drivers/ptp/ptp_sysfs.c
@@ -287,8 +287,13 @@ static ssize_t max_vclocks_show(struct device *dev,
 	struct ptp_clock *ptp = dev_get_drvdata(dev);
 	ssize_t size;
 
+	if (mutex_lock_interruptible(&ptp->n_vclocks_mux))
+		return -ERESTARTSYS;
+
 	size = sysfs_emit(page, "%u\n", ptp->max_vclocks);
 
+	mutex_unlock(&ptp->n_vclocks_mux);
+
 	return size;
 }
 
@@ -305,12 +310,14 @@ static ssize_t max_vclocks_store(struct device *dev,
 	if (kstrtou32(buf, 0, &max) || max == 0 || max > PTP_MAX_VCLOCKS_LIMIT)
 		return -EINVAL;
 
-	if (max == ptp->max_vclocks)
-		return count;
-
 	if (mutex_lock_interruptible(&ptp->n_vclocks_mux))
 		return -ERESTARTSYS;
 
+	if (max == ptp->max_vclocks) {
+		mutex_unlock(&ptp->n_vclocks_mux);
+		return count;
+	}
+
 	if (max < ptp->n_vclocks)
 		goto out;
 
-- 
2.53.0.windows.1

