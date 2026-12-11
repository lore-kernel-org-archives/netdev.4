Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999122;
	b=HNjqTjjltX20tGra4KQYSVgYhGT5jvSu+kWYOOk+kf9Bj/ewe/sN549l/L544o36/KFB
	 AFbuIC+02Km++kBaWekTNAoRFSUm4WgUpLx00aOfUp5jVobJF2M+UUgKksYdBetP6Og2/
	 r7LYKxlR6IsWsc47o0AWx0ni7/wmqp5M7AjHdLY1IQtufpo1TUYlSutuGhBHdRJFu9DG4
	 lBtUY0xw+OpiqfPVxWumIp9YRR1e/qPanPHbq2ATH+xSbHpU1KA1axXTMCSbdFdlrFQ14
	 URmyRbR4lL0BwInjW7vp6mG2j8U8lBMk3Hsa18bxNpl0ysUkLM6khyHBp0rhAh6l6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
	b=FfGmMnys3msQ2TtOlKN50Rvyuznjv7AZzFx6sfR82xWIuJrPtrUHYuB51SnClCmf8Ljy
	 U7lu8VAN+YSJCx80hzg1IkM+oWDEnqjq5n34rl3osdTKp611WNJtS5ly2cDeX/KQtfuPl
	 i6gT5abVCwX0RqjDbGrNW8O33/DpHBM52ukIdeGIOj4TgdDRuS+ITRCFyGtfjdc4HnoGD
	 KaJgH8gptlnSCYbNiSLxuuXguJfrOw9ayIm0AQMINaQW9onS49AHQp1GkvV/IV9XGTRLP
	 i4pcoHzSUR/PIxEDcSSvrjCDXEOKRseQgldBykwsSFOM+BLRLxk7lsB2tYI7efihQYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tO0qtp6j;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0AD606A339
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0AD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tO0qtp6j
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5365d26ccbdso9502981cf.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 06:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796999121; x=1797603921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
        b=tO0qtp6j5MfNlOfR9Id/qtrJBt4ZaFG2UuC2PQs1+unTY9A55jlw7KDYDc8v7rvw4Y
         CN9ZimkbOCQbGmWItDOyaejH05lGdQregTomRs6yNvtPTXYBDhq7FBq6Mgz9Lg22zQS7
         nslQXOKmVArcdkzEnlAzh3bAz9B+0QPrRZ+UZoCB7t2npr5iwetKFrf2LmNGcR2GFQrb
         cFmlIi7rswckPUF13WEoRB+bfskvSOGgnFlyUUbzq1+TLXNOKsmWAum/D2e3MYtByjsR
         Ub4z9LkL/heN5P3wC5bLil0PSYzkEzGn1Je6dXWQrbRApjdAlpXxUX+cFolNXDNOqE9+
         P56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999121; x=1797603921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8tjdclN2fR4yoNV5OayJSk6RqFL9Sv8wIn0uMYt8sc=;
        b=HTSFFznxt/kR4oJR06ZvSa2+dKzc6x8gnYtLVi7S8v21oetb79wN/LRU8qY2jiKGmh
         OoDRGL8eh4bt8+5myAC8UKxYaK/ihK1rsXhSpT1vFrL6jyTHstxWlS+fxzviZgwQSVbn
         bw9C9FljqTbqlIIp6ktQJDPgVyodiuRd4hYUE5pYyO+0yUu47r0gGqVFTqf1MmQHrYMV
         KeolyzKNYUMnfxKQiEmnQuXegiDu6Mxrn1n/J2Qa0qFGNfhOlUsvDqPzPBq3S6DisNZl
         hqOHyM9ptH33TdiqbeOfxgh+V22ULxWVs8EviaOIHykqzL3y6G/7P5enlmxytD7KhBpd
         g1Ew==
X-Forwarded-Encrypted: i=1; AL+hErG5nzYXxKQzmYWzlsdiYKqLeai1TcG0vWsGu7Z48MehumBjSXNVhMNtpnYnc0peG/lSf2TR3Ss=@vger.kernel.org
X-Gm-Message-State: APuU4Z9L+D8oVe56wg9qDSAPGkuq5/OXwAZRzJuDqtM2CXptsJEIzyf0
	ZWJz/XhO6Ljs8tutWcoT9bx2xhDKaHzEs8DjmHedKBo0+KOa7WfnbDknL/N2sRI+5NQ=
X-Gm-Gg: AZFdTZfwdKncfxJe+Zp6rfgg3Pju2bQuHTW0Q6oeHkl9MsRZMe4qpmGFXJ+hAk/E4Oc
	UopTnRbFnoyn9U79weaziJztxl0aE/TxSWA3SlJ67pALF/zvQlOeYFLHAXleu9XO7qSsygfQUj5
	beTzTaaHfmA8fXpW7ZAQzhNCFtRf9KfL/tpqGFCPHun7WDlshfIPWEJIIOlUmwUR1PoYaZFoZrA
	n0eMLmP1FOQOaioMptX4OkipE2xl2nl1GMNwv9z8UEJsLZj+HvE4UScALjcJIRMfg6YNz/lC6so
	vic9+7s1E+QV+5AtH8eZOjL69tBLi/HJfjPVL33EabrLlYx5GGJ2IM4+P3HWvCqXVf+awjBVFyc
	cD1h3xTRHHcicf6hP2Nc9Z7zU7K/ZuVSMWZehhPNaheay4Wbry3Gmen/JQsLNYtzUXpM7UL7CHV
	XPOPRxwWTppqcLXlSNQC2RljfEf+Sk/smwH0KLaXniA1Ncdv6LTacBlzpWO+yhvo2+0SSIZ/M8c
	tNF0oaLiv9Fljekl3QnLYw5pynO7qR475Sez+Q1ddn2PUQYT5G/q3/j4wb0OzfRc/4T4WCPZ+wH
	0aNfFDQHDIIQDyPwl13SLh9OCojgQL4+l24yK9O6abawglPR0XPKycpnnyxgbnloSuM0b+Uk
X-Received: by 2002:a05:622a:164f:b0:537:b9f5:cd69 with SMTP id d75a77b69052e-55e9913a0d4mr53422481cf.75.1796999120607;
        Fri, 11 Dec 2026 06:25:20 -0800 (PST)
Received: from localhost.localdomain ([2600:4041:5c28:200:c579:420e:c171:2146])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3efcd95sm22146616d6.36.2026.12.11.06.25.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:25:20 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vhost: log all IOTLB segments of used-ring writes
Date: Fri, 11 Dec 2026 09:25:19 -0500
Message-ID: <20261211142519.94248-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

With a device IOTLB, log_used() stores the segment count from
translate_desc() in ret and then reuses ret for each log_write_hva()
result. The first successful call sets ret to 0 and ends the loop, so
when dirty logging is on and a used-ring write spans more than one
device-IOTLB mapping, only the first segment is marked in the dirty log.

Keep the segment count in a separate variable.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; both were reviewed by me.

Fixes: cc5e71075947 ("vhost: log dirty page correctly")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline b3b75d4f18c4 (after 7.4-rc6) in arm64 QEMU with
KASAN: with dirty logging on and a used-ring write split across two
IOTLB mappings, the second page was written but its dirty bit stayed
clear before the change and was set after it.

A reproducer is available on request.

 drivers/vhost/vhost.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..2fa4e8a46a41 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *vq, u64 hva, u64 len)
 static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len)
 {
 	struct iovec *iov = vq->log_iov;
-	int i, ret;
+	int i, n, ret;
 
 	if (!vq->iotlb)
 		return log_write(vq->log_base, vq->log_addr + used_offset, len);
 
-	ret = translate_desc(vq, (uintptr_t)vq->used + used_offset,
-			     len, iov, 64, VHOST_ACCESS_WO);
-	if (ret < 0)
-		return ret;
+	n = translate_desc(vq, (uintptr_t)vq->used + used_offset,
+			   len, iov, 64, VHOST_ACCESS_WO);
+	if (n < 0)
+		return n;
 
-	for (i = 0; i < ret; i++) {
+	for (i = 0; i < n; i++) {
 		ret = log_write_hva(vq,	(uintptr_t)iov[i].iov_base,
 				    iov[i].iov_len);
 		if (ret)
-- 
2.53.0

