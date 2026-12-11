Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011528;
	b=ccXBbTNgzeJDSCrGazoiX8WXwr5HnV8CVAxVSn1Bo9o8dcUVap5Cn1wWJxk57tG0IyI7
	 kyeqd4WyrsvN40nXRfSu4ylLUDmY+dVKOLeCXBRsc0XX9EmmaGeig/RkQ/syQkx/5kg9X
	 bT0VBrZTB1NOCe3DuHDkX7Qa1m6F84THnYUwNogJ+XGmvasZULaPbaJ4tCyGFYWJJPw3a
	 UGReXqSgLf3o8qcMYbrV4MkAHpYrgfX6Exb5uQmvyxYH8xu4Wyx5jIHtgAuDKKX0MN65C
	 XUqPO+rM2nfqFejozCaq8j6m4z5+qSeNugfF48FUGIOPaZMOQuSvY0SyEbQDFgTFKIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
	b=YM5Y6b8iP9/gj9Ldj6pLddKMSoLlEbAEGs5MbJojpiqAcrlmO/vpwro9S6oT/F3NtlvV
	 ZS8gK+VbiILCe8IHmYWqNnMHdGn2ZOZhqn38G+cg5gzdfEYTg4HTRxeFRH0d9O9jUayJD
	 tljQ5dH5vpAa/EW4rVqYUOOzJbYIU7a3sCkzeVcRlgYKtuHIZxqK8PqkATfNat1XzNnhP
	 yhQwKFLOeZQn0vCvmYXK7nb6YnQEyw3hheoFgicnS++wVaWclNuyRjVhgg0aN8KoV+pEQ
	 IQPmrxi1hpBZiBIhn/ECBkPRhYH63HTmVKPXLkS0o/0+btTfa9asIjehYrhiab1qRaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=y0kimCzu;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73DA60A2625
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B73DA60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=y0kimCzu
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc20334795so11415745e9.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011526; x=1797616326; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
        b=y0kimCzuioMdvQ46utAwzAhqG17ozp3ID9e0TxsOZeh3A4mAvAg6BhcWFsxgRnKP3y
         LpTpl0SIUmyQ6g6JpJ3U8+Ol3WDofla8nkmEJQhzt5DCGqL6KepOJx1SWD8T91eHb70M
         7n+1VRzkWd3CDYrAGy+UagHfwVG32xJVwxJMUxYYQ6DtxzthTbQX343dJlel5kDeOvm4
         fUqRZQrBpMRo9cSmAMvlwwGGu4jcBHUcrqMLXogIM63XMh+bZEDpn+jKcA7Yyf1y+BCU
         BRVHMPkpRkwOdTdFTCdds+4YGPgMVW8KnZ9HpmzKi4c6V//tiPXXHk1k6fx25D5PX9Qo
         BOmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011526; x=1797616326;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=akvgUybXAuyxBOr10jirbqrTdR3Bu5UDiv5Jmaxn8l0=;
        b=oyFGLPck8VhfqAsjnZKd0MvOpwnOn/bWhfoasWFInXx+hBwhoBCuHgvhBS8YYDReVl
         4bHKm4m6CYhsu1HKS2Uk1Re/hw3PBtFQ3MTvEm5d+N7PGWYa9z2yzWhH1H+lI1V1ysGu
         O3GqI2I/PD7OaAdqqWETdMGzP+A4/RAlwLb6rq0yQljugvvduZSuBEB7yEOm/rNMquDt
         /kz7RG+vNs+PH5smuX3/kwQJjeyRKjeG5bdnrNgRZ58CdcXUSHfkXJHooOGCwSVWUopc
         KZgkH93i5FwXjQhG0W3GhxHcz7atH4AH2tv96OGEFujsN9JlxtaBJqzus9QzPVThF7BP
         3WZQ==
X-Forwarded-Encrypted: i=1; AL+hErHD1djXfBp8yKE3z2eI4Pj7TS7wb0EvtZpg5fyvQfk9+lZfbB93xhPGMziyCXKvzqpWuGr2GEQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FQmUQtDzLjWPpzu9FE9xxz1kDgwmq+f4cL9ieRFuBMdy5KGDY
	Xa5B/milJ7L2lVArjG6iVwkMjzgZVZN70cOdRA0qEXbbSbzkTX+FG8/QNhRy+e3m73I=
X-Gm-Gg: AZFdTZd6ezbk8et00z4LJKZmMpLA3usHCTbF8Klz7bFowD6meSWqAd3C0gVXIX/NH/V
	LqEcB16OIH99e/8uGqrVCdMmzwOFPI6MSrnGPbeZ8J5lJ4B8rkbPr7iMFO2aXB9qAlx6+ajV7ZO
	RumDS9VbnohYZ16PYl5YdB2xM+XGr9k4UGnyPXBX/j3eE06jAe/vis4eQ0CP7s+HojYnujiemi8
	TjxFm6TWL9K47tjff5OeuxTFQHaka7mPuYlfk3aW+yWTQuq+JgPcIlSurjnSOIoQQTLHYe7p0K2
	sKwjvLjRDFI2N99IVezHO5C1P87tGsrcKRIXXOgs0kAQeLgwNDqxb1Nyq2F/PD5vxynDCC2AuW6
	xV6Vb7eworKkecwHqp/rw9OQZmYzCrb+ERA2+6Ua/Fqu6HMsb0uazh/juJgc7tLHdb9PEx7D/zv
	+84JSUJUnCPE0iw6rU56vt04VPTr9ubgj5evMEiCLyt3xMPsoStpnM9/xFe+zcVTLg1E8HI99bL
	OfCBuNd/qveoPABTFBNgjnd/tui+Qw7cn54e0Dt0EpXoc8yXLQxs/XDuN35r8mpX0T/mBxXQd/U
	WFdm+UuMv4Xf1+s23J8FPLyvNkcNtDyoPYx8RoCl6F+PtKgkUXaarQNaPA052pdKgYmKxtsSWw=
	=
X-Received: by 2002:a05:600c:34c3:b0:4bc:696:ee71 with SMTP id 5b1f17b1804b1-4bc27b82c12mr63695795e9.23.1797011526178;
        Fri, 11 Dec 2026 09:52:06 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:52:05 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH v6 06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
Date: Fri, 11 Dec 2026 18:51:31 +0100
Message-ID: <20261211175147.688458-7-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NET_HANDSHAKE is available only to the subsystems it lists: the SUNRPC
client and the NVMe/TCP host and target. The DRBD TCP transport uses
the handshake API for TLS-encrypted replication in the same way as
NVMe/TCP: its BLK_DEV_DRBD_TCP_TLS option selects NET_HANDSHAKE.

Add BLK_DEV_DRBD_TCP to the list, as NVME_TCP is there for
NVME_TCP_TLS. Otherwise that select would enable NET_HANDSHAKE with
an unmet dependency.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-7-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 net/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44aa439a..db53f7474b7f 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -92,7 +92,7 @@ source "net/xdp/Kconfig"
 
 config NET_HANDSHAKE
 	bool
-	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP
+	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP || BLK_DEV_DRBD_TCP
 	default y
 
 config NET_HANDSHAKE_KUNIT_TEST
-- 
2.56.0

