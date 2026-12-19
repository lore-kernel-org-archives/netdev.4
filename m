Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675603;
	b=RxYTUds2u9p/2EtwinkjhZyioxtYCD+f33678SiYrE5WZMiUi8fs/jytNoc1DtHSEiol
	 pO6W/2XAOl17cnooHQ8AEvsxpvI23kXfodjBKvh3oLiiPdO+avfbcwr+xr8oIfU9JIzaE
	 YQL1Jj5iRr0dJpZedPnxq2c9qOTWOib0MykO4Paz/fexzVVkn+jnvA7Jxk1F1xE10TFpc
	 HQ8+Q1//yX9j9JLp+hKaYv5TghruHds2Q8xbVLUzT2V1YozShF6l5ctnIqYfDDmy01cUj
	 vlRyHpjumRPxTAuj4q+Nk9IsSU6opvxtp0YJSXJqpyi5Lu3HIbTtVh2zfvfQBSvqzMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kP9Im9rKfgScukQ2P/YOhUXAFBFyYGxkLjYCn9x97vU=;
	b=m6ENSC40Po3o+luf3VvGFH4ge3sdAWxKJMDuNIRsXmb70bPjGvtZbjXcdkr4bwowzCsM
	 AW3LR18vINroQX8z720UBFyGbaOuGQmUtbluwVepUCesB2jGzkUYDGdrZj1K0qGYTfOmf
	 Gd7MiubD04EgBgmLPPZ1OMF/CwvRJ0/n+odUgNMdNxESmqCc3/BOB7Tx71+bWN92vPony
	 jsgo8EY0nPlsA7Q4J71vKWQ+F1ZzEyhu5qo/obdPmrENBbGYbw25uWl1rLcAmrm7tNjLt
	 2QOPbz1h0T0u8Kb4Nv+spok+AmrZqhSkbpzDBs5seYxJf3IMJ81MKI1q82FKKgkamjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjfvIso+;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1104606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 10:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1104606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjfvIso+
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso2209780f8f.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 02:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675601; x=1798280401; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kP9Im9rKfgScukQ2P/YOhUXAFBFyYGxkLjYCn9x97vU=;
        b=jjfvIso+igvgJdhFcHGs8Fvzn7ZMfMzCAI4SfFlYxwElumjf4kjb2V8N446BlqocG+
         nwPbcbAZhCzVltQ0RLeI1RES9RZH96luMKO/zMAcSFPunX08Zc6eNhvLPHctq6iAOht3
         YmVkc/61eEEi5Xd7gIM4tQavzR9ASzDsGYWIZusIdf/nexri/f6JyuoUw1S2txLr3Utj
         DVJNqoO06G7I58IxP8jGvHISRj9R5d3t+2058D71oubfLAx4+QPyq0cot30X5dzsBD9F
         yo/RLKpTd8WghxIdGPd16XifSjKbqMGJZ6iEFKd41NFqBfL61HTFGiHV4OXAx2xKHPLd
         D86Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675601; x=1798280401;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kP9Im9rKfgScukQ2P/YOhUXAFBFyYGxkLjYCn9x97vU=;
        b=Y23jZYQsqFxKYAztsW1P81L55liXG8908HXm7bKX951ZcXy7GXVx5SqUgYlA3mugUJ
         Zn/WCoPxVfs9fTw2kNeQbAp/SaxMbOeyihncMHUKQ6rbwHiwGzo9UrZMKRx7QEDQ/3E8
         LU+YxFiKOXVUYU4DT6k2SO/LzNLjcwRTSSNWxp6wRGjH7NOrL+4/6wLwvm5828VtGem0
         eLO4LThtf5TW9xyqCtesyOgsLmmzczF5cjaSb13jLRyNLwKIiwsGcB64dhMGj8Gs/JZs
         Nj8CqTjKOWDKCduZJyNqoLouSxQ2QDeTx6e+lBEurGNKKEparsFBa+DBvw5oH0zIHCKg
         voBw==
X-Forwarded-Encrypted: i=1; AL+hErGYu9T7verZgfWIivUWdt6/EtV2SIdTsNypWjXpRiYarwI2x1ueXxjAmQPU8VIRVcHwUhWeeN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBmxmaEx6YnyHAnvja6m80De8loq2XBUwifZkf8iVsWjc7HZa3
	jeS08UFGIWHfbMDUBuv6ascgQcU80f67C3BsNeGXAD1EVcMDgM7zmT+P
X-Gm-Gg: AZFdTZeLefriRQ9LEUujdeMAe6pLeviBtzchBOffQZXk5R6Ll9O9ifxjyHl2cy/1w+e
	JOMo4Gd/fJbGHe7AXYHKgLa9mFC2gR+kp704Pdk2XQ0krfrKrUoOLK/bZ+iLN3yjG2GqYnZOp2K
	vFhTbuEoyDD+Re42xHiB5NfjFR/z84GzGmJrnIFyKV3DTRw18/T5Yna/9pPmt64CDMzK969Lx5E
	9pHlGCWg8odGoiRGHN6ukX9uI84SEbzA4LPUFXWabREKTny0Upu9XllEn4i+iyBgkjqtMgdAami
	nJshdw1lRnX4iSy2ChynIGmaV7xqGtYI6d4OEYfAmq3mE121MBWdQjZajjSZc1cXupyCjNjCVPD
	gIBsMK5urB76Ib4tptEqpxQBmQggKCV1kqzL4vA/5Ypc34wLRKWqaGnxJlFKwl9wgNdvIQd/KlL
	jNJwzd0VZx5T135h+4IMuqLpwCQUdRa7EO55PNAl3xFFICGURhBqiorVkT6Dym8rLk/4ZFLzQ1h
	mMzjCgbnnT6TZavohtHN0B9iAknaSCeEOxqcQ/rV7KzGCta8RdYcDT/j62OSMYAt813K+nhxU8I
	u6yz5eQ4og0vQBQjG2euQnsZKhPi6OxL/xJyOfgFFoWD9o0ObY/Ha9sz0/Z2ePscXh4=
X-Received: by 2002:a5d:59c3:0:b0:4ee:4d5b:94b with SMTP id ffacd0b85a97d-4eef68e282emr1761869f8f.29.1797675601054;
        Sat, 19 Dec 2026 02:20:01 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.134])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce828sm3232608f8f.45.2026.12.19.02.19.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:20:00 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v2] ptp: Annotate lockless max_vclocks reads and updates with READ_ONCE()/WRITE_ONCE()
Date: Sat, 19 Dec 2026 13:19:54 +0300
Message-ID: <20261219101955.1945-1-kerem300yt@gmail.com>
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
max_vclocks_store(), while max_vclocks_show() and the early check in
max_vclocks_store() read ptp->max_vclocks locklessly.

Annotate the lockless reads with READ_ONCE() and the update in
max_vclocks_store() with WRITE_ONCE() so concurrent sysfs accesses do
not cause KCSAN data races or load/store tearing, without taking a
sleeping mutex in max_vclocks_show().

Found via code inspection while reviewing drivers/ptp/ sysfs locking.

Fixes: 73f37068d540 ("ptp: support ptp physical/virtual clocks conversion")
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Changes in v2:
- Drop the sleeping mutex_lock_interruptible() in max_vclocks_show() and
  keep the lockless early sanity check in max_vclocks_store(), using
  READ_ONCE()/WRITE_ONCE() instead, as suggested by Willem de Bruijn.
- Drop Vadim Fedorenko's Reviewed-by from v1 since the implementation
  changed from mutex locking to READ_ONCE()/WRITE_ONCE().
v1: https://lore.kernel.org/all/20261213150739.916-1-kerem300yt@gmail.com/

 drivers/ptp/ptp_sysfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/ptp/ptp_sysfs.c b/drivers/ptp/ptp_sysfs.c
index 8e0e0aa09..ce0a96315 100644
--- a/drivers/ptp/ptp_sysfs.c
+++ b/drivers/ptp/ptp_sysfs.c
@@ -287,7 +287,7 @@ static ssize_t max_vclocks_show(struct device *dev,
 	struct ptp_clock *ptp = dev_get_drvdata(dev);
 	ssize_t size;
 
-	size = sysfs_emit(page, "%u\n", ptp->max_vclocks);
+	size = sysfs_emit(page, "%u\n", READ_ONCE(ptp->max_vclocks));
 
 	return size;
 }
@@ -305,7 +305,7 @@ static ssize_t max_vclocks_store(struct device *dev,
 	if (kstrtou32(buf, 0, &max) || max == 0 || max > PTP_MAX_VCLOCKS_LIMIT)
 		return -EINVAL;
 
-	if (max == ptp->max_vclocks)
+	if (max == READ_ONCE(ptp->max_vclocks))
 		return count;
 
 	if (mutex_lock_interruptible(&ptp->n_vclocks_mux))
@@ -325,7 +325,7 @@ static ssize_t max_vclocks_store(struct device *dev,
 
 	kfree(ptp->vclock_index);
 	ptp->vclock_index = vclock_index;
-	ptp->max_vclocks = max;
+	WRITE_ONCE(ptp->max_vclocks, max);
 
 	mutex_unlock(&ptp->n_vclocks_mux);
 
-- 
2.53.0.windows.1

