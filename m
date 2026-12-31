Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721282;
	b=mC8rpvuwycji152pCpBmQMAGuOYQWdTbIg1RJW/Jn3AzWemHyNOfNHvY38ozmJiCd6p/
	 71Oub6WMuJjcQgCBwIrtMMOIfEOxyVkKJ3rLg4Y2mNd09HSr3YZQ9T79eJk9JXMB/kq7K
	 auTMVNSzpHyUlclu1yF5SKENAmqwM2SyBL/0wHKmNKD+WsIG8vdfi0aZ34hsheYt30YTd
	 lNcz87/T0ra8NW+OVkeQayWxBw5j3DUMkbTJDBTzZJ2Ik9y3xoVIKAHM9o+UyjpTOUOKD
	 RiRBkIbqTxvPVtVd1xCELK8u1H7tae3UPm3vGdb0/QsYKo5gqiUhAb2zA8adGM84sPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XFE0rmKcNTMid72xo0Cnegz5LWwYuobEfrdI0dPi0Fc=;
	b=2rPT/NHP5kpsDmpnnfUlULa0ppbmczgBW56DqtKGxwrUbgirlaZWY0m6z+SEvoltLfxp
	 K/EFBQdeYFJGJouYvg/lKQuyMyTgboDPshz3+YMX/UJPFmroxvbFTAmtgLosZK4kO0+17
	 natKh3v9nhqjggmvPXP4CPf/BvzW33RCE9A2skJUkxanFzD3XZYvFHEGnfMCqPPhhXpcp
	 3terXOmjtgbvVp5hFW47tUx3r0YE6pjIxhwzkUO1aigU5MnmnodR9FdWRVh7aNH0mx5SV
	 RzF6o08wParOB92YuWj2KMOInHwgyJu+5S25rbeivS9PKBnBIkzf+6xV3/Urhei6fmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bu5sUE7C;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C3B606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C3B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bu5sUE7C
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce3f051738eso4760727a12.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 04:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721281; x=1799326081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFE0rmKcNTMid72xo0Cnegz5LWwYuobEfrdI0dPi0Fc=;
        b=bu5sUE7CmRpmA2hrqGi647RTGEqch+eaVob/i08HxozGMHSOSmG29faUYuK2RGmgck
         T2YgqF4rWBOXmBsdBYvHxt0tuUEX28/SYSb8ZNMFRHxG9USidr1g7XNUKNK+HuI3yF3g
         8ZQc9wOmrdzQj6VHbhPukzWueqdHNitk9eQ229VkZcPwAED6asHeBCiyxLeKlAnZEtts
         +EiN2ppMQNQeRuv+D/YicB/GE/IrqEQWxNjFM7r+tsWEWfpcR3Kq5rJ04Ntf00TP6WS+
         OmFMkKDXZvaJjUbReXhPF/RxfRPIAhrn2SkJUQR+RGCoq1oxlGOkytkp0de/t0wTFkCl
         iVMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721281; x=1799326081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFE0rmKcNTMid72xo0Cnegz5LWwYuobEfrdI0dPi0Fc=;
        b=ET7dZPTWq8jd56CbCLlYK4mTHrS0tXhoR+hwz6BywMjWYgPymhinR8hJix9j7Sv43D
         3QuFnyU9Pw2ggxj/5vg2Otm39EfEjcS5lI8vadT7GZsrarcYFeKa/e1bDlrKCFkxdWHy
         EMBnGINXIHW+IYXq4VtKH6sURnG1PvySmO4gdBYwyzoLf1/vn9pHq6TuGW0KkzdOoFm/
         kR+debUeMxCoR+mFZq/OpYry6w6qGV4c9xyBITrk61T/qZ4/Tr6ZZC8W35+jpKxYdRzm
         oXntRGL4clonYUozg0rB91EwCpnA6kdb3wVP79QfwoUgeWO6jh/uIXFZfYNo2DfZuYnX
         Vrtw==
X-Forwarded-Encrypted: i=1; AL+hErEbQGOPtQ7LIwDgjQTKshK4SOu6LIX0zwegjaAS65QchDTTUfsrRUzuPOGgV8Si7hrgjSVY81k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5c/4tJz0ttGSufU6Lt52BolZSJMywAs8HZ8WbR5fKmh42iiiI
	skicHLl4voQwqvSY6/5B3fWISqCG2dq3rddKjtjbCTfjps/Rs+NM4iF2
X-Gm-Gg: AZFdTZdSlA1gJsb4MkHr+g042ai4IcLc5YOl43Q2lJeYtlKXdLIvFAP/be9rLzSn0kB
	E+au7U1ff+oBYXP0xkcEkwsIufoWFu2DxPV4EOaKmSaQ4yO7jDbNrv59s1NLS1MFFM9C3PIBoLD
	OK2TxGYFg1n/EUHdMjHi5tiWqHtUarDdqJcagx21pl68lAnbrQYr9Ltq9/dAY+jyM45u+c0R+5A
	p/CFItady2oaJPx8XMeqNaHVIvGCi+ahWoWb4ZgwJYzfMPNlAPjlKaSw52NYhUtmliTkEsE+5Jx
	520MZdiMw+6JzCH5CVGX480KWk7pA6emj65xypSsYbMDiueYrNQGgNBslLChx0dhVbIPppAaQCh
	lIrh+CTmKerjlLOAQ242NnKvtbKdS5gOx59X5fIslJsHWzNNOBhpcGivXYuLEYDzvlIIXJ3OmQG
	uBEQ2UO8HJjspqk6kcbi8crUZiWZvcN7QAYa2evWGLpdzu8uw8vLt7mewfycSLp7UB9fnXWiwrR
	oUBnmbr6osXnhMYaM1Xe+GwuQsc8ASx94wuNU0f9l3uXI3wypq/606lrs829cveX94DWZyitSlo
	1LCo28xw0/buTLRR3mQkieJR4/aC/yqdLtWpITddfY2Hgt/B1Wr+BaOrMnzt1cKtqOwwS1GRUzl
	4K5pqzGer4wLBnnKi2LhJA7E+z2n4yhnpGJO14VOS0EvO75q0XBlhBe9wzZlLd0g1ByGXktWO5P
	WfQMtbRME=
X-Received: by 2002:a17:90b:3c41:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3bbbb8de62amr22557959a91.53.1798721280572;
        Thu, 31 Dec 2026 04:48:00 -0800 (PST)
Received: from localhost.localdomain ([2406:b400:d4:2b7e:9f2f:3af6:c822:3a9a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb719a2b06sm33135590a91.2.2026.12.31.04.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:48:00 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: alex.aring@gmail.com,
	stefan@datenfreihafen.org,
	miquel.raynal@bootlin.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: [PATCH] mac802154: Declare scan event template as an event class
Date: Thu, 31 Dec 2026 18:17:16 +0530
Message-ID: <20261231124716.5633-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Commit e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
added 802154_new_scan_event as a trace event and used it as a
template for 802154_scan_event. No caller uses the template event
directly. Declare it as an event class to avoid generating an unused
tracepoint while retaining 802154_scan_event.

With the tested x86-64 configuration, size reports a reduction of
588 bytes in mac802154.o: 292 bytes in text and 296 bytes in data.

Fixes: e29e3c7ce6d4 ("mac802154: Trace the registration of new PANs")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 net/mac802154/trace.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac802154/trace.h b/net/mac802154/trace.h
index 1574ecc48075..37bca3383427 100644
--- a/net/mac802154/trace.h
+++ b/net/mac802154/trace.h
@@ -264,7 +264,7 @@ TRACE_EVENT(802154_drv_set_promiscuous_mode,
 		  BOOL_TO_STR(__entry->on))
 );
 
-TRACE_EVENT(802154_new_scan_event,
+DECLARE_EVENT_CLASS(802154_new_scan_event,
 	TP_PROTO(struct ieee802154_coord_desc *desc),
 	TP_ARGS(desc),
 	TP_STRUCT__entry(
-- 
2.47.3

