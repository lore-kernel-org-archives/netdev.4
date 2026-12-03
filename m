Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280020;
	b=D8H995RUiU9rjXmzZNktWWdk9R8IT5PDTIE4Kxlv1bl5xY9GYibLxwE2KU/xRtNqaicI
	 6968QYTP73Ss4qzTKF80tDHDVOExk3F3sG5m0OudKBJ7lW2vaVpLO2Mm9SJ7YvsVeyLN3
	 bpvaCFt3PzulbUsQ/eoU9YdjpB72KjKs5craKqIL7MlcHZJfHS/HfkOeHrZk0rrk4ErEI
	 xLw62TMNzjUnUI5NWMnKps183QmautTqYl2hAvDo4q100nt2Hy/g8ueGFDucy/ZlKZdZ9
	 /Y72lmKxISX4CX13etDKek5gl/fyF6hm5lI07oYZZFIjb6qpaj6JTbN7NVe3WS34buA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kVG7VvYFLRUrCbg1tNxAJfPFF5cKUqvXj4EPjZBgcqM=;
	b=yD5I15ZeLZBe5RCAC0Rh7BqQb7FxAVdwGvU7JET03s5cm+3QMJ4RoTnM7ev7eRjNe3FM
	 nE7a0MbEHH2kj8h4GhIngxrOxhdsXPqypQaAywMIGJydTy7yOwDRhsR2TKLzuDx+VlcYq
	 e3OZDtazG+kSTxRupZE6Ok+nBuLV6/knosWC/+U/cJYZZpf2QY7q/yU9Fr2H8ZoLAQRha
	 ABHF0aTIRsWcK5ieqdFaKP/RwBDE/zjFZGixuMddWyypINdYaVKdX8kKN0X8nBobnPZr9
	 YGLa3yUoLng7em6IY7wthwDkUlUJ5/Tve265s0FKOiu6bhbyzmRXmbeReWjqtgY+MRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPPpVCUK;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4145606A32C
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 06:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4145606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPPpVCUK
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so19297709eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 22:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280019; x=1796884819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kVG7VvYFLRUrCbg1tNxAJfPFF5cKUqvXj4EPjZBgcqM=;
        b=wPPpVCUK/ACTjJaxxvZ9yoDPqPEhe4KwY+69l2N62W88VdbnlLhBGyXzLa8f4Da259
         d2GWqZxLJpZFcI+e4F2CIzo8ea8fcHu+bYT2jb/TaXHYzydtypZXsdXouPriltPCBuiE
         Non2DC2sAKANgdEKja3uiGe5ZuO8hEQRx9ATegejPT758O8HJT7TvPF74wRCx8hMAMIb
         aFYmCjBhwfXjgVuf/ttbwf2xNalGqTeZGqc70Y9M+1wK7rX8nLk27BVYd6bxujLayPY2
         QC/svKIm2N5onujlCYyUlGgOtbjZATkLo4TS35DeawjAwOtiiPnYUrVX5Yc66WeS1wtw
         B3MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280019; x=1796884819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kVG7VvYFLRUrCbg1tNxAJfPFF5cKUqvXj4EPjZBgcqM=;
        b=h2fJrMayfSgjL3YtiKOD7yT10f4JXomwXjxIXbfFZVzW7RB/mL3CjbdD4RKo4OUi0h
         NTn4Rw9nC4U3wa5yjNMp010fk5YjVwLQ95xJO4y+pNJTwRGHtfkkb2/bgNiCzyb39F1a
         iJ159k3GbF2KL5wlCwxVW8+AGcDKg44GVJ45jHPzte6N0XnRdv3P4VyjZGpVkQOrZPrJ
         twTf6ShKHWwMHBHFW4hMHtzS+Fj6lCSj784pNZ+nS3eFfPWUS6h2W7kOFsZpjF0idJp4
         c6c+DF3pZYcJSDP+6nb09dUxbXPrlDcJJ/PBHoQOy4jFiJQiK9teqdPiu5VU/VCkCgGZ
         9Lkw==
X-Gm-Message-State: APuU4Z8N0bUZmdLAiBouKBrx84pGPNFytwfT7+kjtA+FOAl/02D5xHR/
	lW7qvaqJ1Rb5t2zGiZwu7cKBn+trS/O9eSjbkYYR+6NmiSuMMmsWT3G3oWXrgg==
X-Gm-Gg: AZFdTZfJ+2iCvKdTmENJf+gocnFAB97cS0uV02tjspYKjQbP3lxv5SSwmszKgwk0Foh
	hmxJGpq2yNTSM6Vbdv+Ju3SXXhH3WOJq6C9r6VE6q+U31iPPehLO7YSzB4Ka/DlKLBE/8JUcWWc
	qf/vD+TM1BkOd366KULUzDLj3Mua05FbXyce5oqIBXzYD99vdE9rw+MlVNK5F2VbMno5yU4mN9+
	8tQkPeI9QOVSwnTLKQq3IYSfYm8Q7HIT1QN84xN3HxEJ1xYBXiVVNFwhh1243wlwuLHmBsbeeMw
	R8t9AVNuErKCS47/7s6IjvW1scJmvNRII72da0uCPdW+U6kIv1IIxK9N9ECBuOeU5TQGXqFhYhE
	tfZ/jBV+0Er6DnHQjP5MwuvuZZg6HGDe6iWGLZPWu89IdEgUn1zoAF+gFx7+HKnbem1AHllOX8F
	ufo94RjXjiQuBYo14LS1yvcHg/c43sb7u1d+JPcGW8o0k4KIp56Yr4XZOADAsZ6S+URnsvpjpL7
	57tpM0sjYaS9H4hhpfacNn6b2P+SDJGgYrUpO5Jl+V9zd0h9zCc6TPOkh3FxbLiBf+z+nvUMBjJ
	mReOSSpHoOUxwatMMgmABi0hHAJSEPHpyduzomyQHP36ARigeOJzvGqSWpNWxFpKbVOKU+N+kku
	zdZd8QAeJaF2TWnYtaUPIzabDBpB563L/zUZJZI6Qdd3T
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr37385100eec.11.1796280018787;
        Wed, 02 Dec 2026 22:40:18 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:96f2:cc7b:ccf:89d0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm154823913eec.10.2026.12.02.22.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:40:18 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Odin Ugedal <odin@uged.al>
Subject: [PATCH iproute2 3/5] lib: test for overflow before converting a rate or size
Date: Wed,  2 Dec 2026 22:40:12 -0800
Message-ID: <20261203064014.2272012-4-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
References: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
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

get_rate() and get_size64() convert the value to an integer and then
test whether it survived. Converting a double that is out of range is
undefined: on arm64 it saturates, so get_size64() accepts a size of
2^64 and returns UINT64_MAX. Test before converting, as get_rate64()
now does. Built with -fsanitize=float-cast-overflow,

  # tc qdisc add dev lo root tbf rate 1mbit burst 1e30 limit 10k

reports the conversion in get_size64().

Fixes: a303853e844c ("get_rate: detect 32bit overflows")
Fixes: e07c57e94e27 ("tc_util: detect overflow in get_size")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 lib/utils_math.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/lib/utils_math.c b/lib/utils_math.c
index d9bf3aa0..9cad9409 100644
--- a/lib/utils_math.c
+++ b/lib/utils_math.c
@@ -63,10 +63,10 @@ int get_rate(unsigned int *rate, const char *str)
 		return -1; /* unknown suffix */
 
 	bps /= 8; /* -> bytes per second */
-	*rate = bps;
-	/* detect if an overflow happened */
-	if (*rate != floor(bps))
+	if (isnan(bps) || floor(bps) > UINT_MAX)
 		return -1;
+
+	*rate = bps;
 	return 0;
 }
 
@@ -136,12 +136,10 @@ int get_size64(__u64 *size, const char *str)
 			return -1;
 	}
 
-	*size = sz;
-
-	/* detect if an overflow happened */
-	if (*size != floor(sz))
+	if (isnan(sz) || sz >= (double)ULLONG_MAX)
 		return -1;
 
+	*size = sz;
 	return 0;
 }
 
-- 
2.56.0

