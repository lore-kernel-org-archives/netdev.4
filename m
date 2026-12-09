Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778015;
	b=qA3H1recvBi7PDr+MadeyvabmzzAISy3uUmdy/Sd0uCqW+vX9tEGG2Rvewc1HAajaroT
	 T0oV1PQveSOxI4q0Dra+kJp0cIpDQ8bsFAvvZ5mIWw9GXRunN9LJ5E/01CJWmV850VLBR
	 xeZbet3/nwxDNfN4Bd84pVExZ9gNsPzHDuMjINc9l4mebXn6FNKWOBkTupiwhv4Q0VA43
	 duHX/Bkmc4lFhrJfxxrmmSQfuaeu2lC+JfyGY/kwwcLy3PnbpCAy5L6wbPNh5SOK+4noN
	 ePiKNKipeWSRjLZP07PKQdbipshkgXcq1w2XYyM9RFP0RDUK0KofiJqCuL3oGppc0RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9UmSAEYqcqD0Rw1pBTy2wNvPS5bqjxs3GyT7rAXBVL0=;
	b=mb/JR3WA46z/E5cmiNP680NSXjEcwniwJWFbV4naNIvWZCzDlGFL+KbpghcpgKqRsP8t
	 OC6Mw7C/IRJXOnQRHskUqG+5PgF4SIpXdD6M+QSQn0Aq492DyacAkvmcVCuqhrM4rDYwg
	 9W0rSSO5wjYag7khMLe26TW7DFcxFZCU2FpT5JRURfdX8l1TROx1anrEh36daUKJTijPp
	 uV7rLsq33EgjEMgokpaI+uRJS3nR1NrceKSIlyKc5Y7fn1yVOjuQufDPbmOUyhj11zef/
	 B6D0w7x4LZIR/VQ06yOBTyO/hChtYdgUVv2Genzof+/GZSdiN1CKSVy68D577uApi1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLVYMWJy;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A065606A69C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 01:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A065606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLVYMWJy
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2af4c8d00so746629c88.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 17:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796778014; x=1797382814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UmSAEYqcqD0Rw1pBTy2wNvPS5bqjxs3GyT7rAXBVL0=;
        b=SLVYMWJyLXFRR0mRqMZF74wd9yxvuW/JBWdjMjAcIE9ZpjL1MCuoBJLgd2EFJv/97q
         HJgL5WH3oen52N6ILN9oLhgocIt5re5yjb8rCzDXcr1CaM8/tTY9MkI9ZBsCaWVwX8QI
         Z11xhZCYuoCgH/td2RiFf3CgKA5ErOd/RQ7k6Zro5BK5kWt8Vf+znzUpen44jfR4KhNk
         W6whGtz0vTAN0qZiHMP8yjIIgs2a9Pwkj44QwxQGkLz5iOOVEFC2dOihCRjIqsgI6tCD
         GwL6naFWjhEsSSWCFS1+D+AhWoWYwUlJC73NnH4bHnwpbJnUVvbGPeEynGXm+DRnDtsQ
         YYYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778014; x=1797382814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9UmSAEYqcqD0Rw1pBTy2wNvPS5bqjxs3GyT7rAXBVL0=;
        b=aeMrlH6rrrSj4/+qz9phXuUbeY1cQ10mTqCgxNzYR1AG6UhllqdleJfcyBBk1b8iG+
         4/Zr/7BpMvrXKUr3qWXtSXs03FhpowlJYAEMYxmx8l4IszwWEpIUSvRRRO6TTQ28CPsB
         4ubTChK74MfFb4Hj7ofTBRL4x5hnvDztSQIzoGZ84uOimYsHHmieG44D3i5CBBP+zwHY
         evI0Gd/Pbayh5bsNsjpRlFTGvHUPT3t7MIPiOsM3t4VNWOm1AFsvCoWFqwl/4MbGvvrM
         q6bqP9vctggtRUNbyxDNqVQa85vfTSwBneds9CKAiv2emnb3k4sXbnWwmRA9L2JUOHN0
         0nFg==
X-Gm-Message-State: APuU4Z9L6AZuliM0ufzeOUgj9jBwagomQr7BvbkARPHrnWgNbR2a/nGH
	BKZa4ITW+asiO3TH9+OR0J07CKgBC5lRwcemX5VXca06lQ1WLg5F9PdJn16hrA==
X-Gm-Gg: AZFdTZc8I+3Oe3L/GXYweRlqbEkb3vT9/fItuwdxC4i8oOEQibq7hQf8ONvu+Dqxgcc
	hBoO9AVpCgzLcHD16AA9NjeqkOZLGwg7WcNzx21GBpH7hAHe5SMmqam5z9slo/7QifDy6WJo+ef
	sKe/ioB2QSWsbK5mvYw5ZME8mmcroWYOxVirQQ2Ch9Zn0HNrG+Pg+qKn/HHqhaQpF/td5Bnwu53
	jceADzYumitMwtJuMoqRbPrQMofPQy7uf642bmbUwQ8yjZa0q4hF/JfBN3b5AKMK23fIeoocFAp
	KyqtiHYZ67Y//wfsZYsed0+nrDHp1UNv7cyHr+br0GjnkEgg7HCqzOQodeQz9cJjrHPfDIjsCtS
	VWFyttxV6kQUkWqGN35eZQA65xclWOnRBjTI428MulpAxIThitAXQhc6FPa7P2d+QgfBaf6hHAt
	DKz50tBLNi7wLrAjuMXqxMq2/GTEHGs9g/waAV2b/RcMTnqerCoCCtLQ34HBv+EJG1KlOqSTs0A
	rIsGwyEMTXPJJkPIx4Gokm1wgVm6ERb4cA4/XPkR5gPTDHF0LuwxRsmKh+jv66cACWKcNj2bEhB
	UVfYrPjyKa+KibC7IA7xd6q/kTLhQiXRZb4UYZDfoTEH8dSiE9QWxA4FmEJsEMI3UDXNVZW+0b+
	qYHbHlTdEdichA3mebYc2XNwRYTTbgHPlaoORESXnpcsQ6qI2mKeno+TKZpGR1JXF9VA=
X-Received: by 2002:a05:701a:c9cb:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1b5fe6fe2e5mr750825c88.4.1796778013941;
        Tue, 08 Dec 2026 17:00:13 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2b5b:868d:da64:3608])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a1780sm2322035c88.1.2026.12.08.17.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:00:13 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2-next v2 2/5] lib: get_size: do not copy the size out when get_size64() fails
Date: Tue,  8 Dec 2026 17:00:06 -0800
Message-ID: <20261209010009.629310-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209010009.629310-1-dave.seddon.ca@gmail.com>
References: <20261209010009.629310-1-dave.seddon.ca@gmail.com>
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

Store the size only on success, as get_size_and_cell() does. All callers
check the return value, so there is no change in behaviour; it silences
a clang analyzer warning.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 lib/utils_math.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/utils_math.c b/lib/utils_math.c
index d082a391..d9bf3aa0 100644
--- a/lib/utils_math.c
+++ b/lib/utils_math.c
@@ -151,13 +151,12 @@ int get_size(unsigned int *size, const char *str)
 	int rv;
 
 	rv = get_size64(&sz64, str);
-	*size = sz64;
-
 	if (rv)
 		return rv;
 
 	if (sz64 > UINT_MAX)
 		return -1;
 
+	*size = sz64;
 	return 0;
 }
-- 
2.56.0

