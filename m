Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369717;
	b=zLqVxEuvlUYixCyilHy9rY6XKJntUSG96F7FS6DFZrNbGjuKKqdKi2SgTJY/sOx20pC/
	 3i3m24fd5Ap3u7XOf/+5YpPqWPqdGPqkdR2y+e8VJbN57/c5Za2I2v/doJeX+qyEcosMO
	 YktwrDBidATSyovelBs9JWefijlF4lQ4VZv9+5zoBfVOEYnZO09vCj+rkXDCrOwIyu/df
	 /IIGjdyEAdIYBLeHTiWY7P3Gr34JoUQGgJCDxFo+GIeRtQglicIDix0ZnvSu8dSWd4Jiy
	 /FgXobyTK0eoedu541eRmAXe22xaeDmgHBtYXvhSlohZ4vp7+LuYQotX9tU4luGpPig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MgS9cNxFbSt7nsHcSwq7xRz3+W9ebsvesw1wZvgGm1w=;
	b=lkQZocELRv6zcxDEimLzWlzrVDlSKZ4a8zheyp+nt+evh/W1Ql7JG51Fte1C4zJ2U6xn
	 1zReMc1+/3qaqjZSjWuKorwsO4NS82OdX06ttwA3maXo+8u8dAYx5u0l+ZwIkITZK/EOJ
	 MiekbpLAzCgfcP4LqnRKhdONa4BuxyJENfVVX3gqI2g5q+i43O0tac8iUV6dI1zswwCHX
	 H+3ugEUOInwn059z3IHu8oPtVcG2uSpRPC0lIsyDyl8Lr+sM3CyZ9YTzkAzc7oyvyqjtT
	 yUHIUu8eWoacqezrMI3J7+1Wg912j7jBfG2d3/m4zgtMDFQZUwMlgSE5On17iV6VlDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=OHKHSqn9;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811EB606A691
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811EB606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=OHKHSqn9
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso332884a91.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796369717; x=1796974517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MgS9cNxFbSt7nsHcSwq7xRz3+W9ebsvesw1wZvgGm1w=;
        b=OHKHSqn9KNmEiusU1Besgfi19sn1Vx2TRLZjG2WH7Lq1sSKd4VonHrbXbmZ5kp92Pp
         lEQTBuACG04+yRGx/QF0CelKuPZZZ4lYzK4cbCiEJw8xbsGg+X2VhVJPaGTAkPCqCMKi
         bajV7jSEc2d58sB1gZOhHBGE3cHUStA6HwWIQANN7ADLEtRtWg3ZwCcaO9fEDIOSUX8s
         IHEZqfVgqXuRD4y5hJhYzdZZ/3NtfvcP5lg9Za9GX1dRwEMRTnO/SA7bzJ9DqPAg0ybT
         GB5kYvW2pmjvwRBb0D+XDzUQamg129u18qsbG/Kfmn8CEpgs07ZTeyonSzWbocFEO8xJ
         zpIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369717; x=1796974517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MgS9cNxFbSt7nsHcSwq7xRz3+W9ebsvesw1wZvgGm1w=;
        b=O9A4aI+gL+5pujldnUJ9MmZ25TG/M65c2IL/LO6Y458UzNtjUS32Vm1bAOjSMMCPG/
         eBwhfcpKr1C/HxsRZ8QDxl0RJRtVzXxBSEEeIR33InDdf+iNZZ22gmOA7G1s1Fl27Kpq
         V8asJim3gcDhRj5bSqOElc9ReWvzZBdr2p5Z++BA19y9o0eCttS9Fji4UUU+RgOxm5iD
         DzIlHcxUkXY25yp6CPXIUdcyIGR696o0NU4KuAqoaODiyS9LvAjOZ3tU4mETA98hFaDf
         A6hHkLGiLyjIBAxmFf1tCUdYqha3Dmz1KgdREP65VNqXSfidRKQ7WkZVebAI/7PScpE8
         OyGw==
X-Forwarded-Encrypted: i=1; AL+hErFdidprdaRN25Y25iRMrND1gM+DjCBIhCq4K8tUqD3ohGRf28Fq6I3TX8Ls050BmH5T6gaFWfM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7IxoCjbkd3VPzQACdEvxgiE+tkSN0C7dnt9hgQEVXi5nQYnso
	/cx9QpbPexpWxJT/9kkjf0hKV4vOkx8pLIIOjjeJucvGELyV02l11qTdoHwwXPrG4PvksExoL1A
	q69tRk5z9FF6P8zSKaNRMcRT0rQN2gX1szkyKmHNyLYEuTwOCOR2z
X-Gm-Gg: AZFdTZc0wULkeVPUkrWH73EtPThcfcwzStt1iGLHtZv63hN2jyFvcqYOOdHj9RivnKF
	rYUqanhfdAPMq9o8OZUQeWMs0F5Gz/irShC3sIPP30HkV9oZ5ePu7bnu1MLCy/KY7srX4WVcBZU
	Za4rted0oSp4yvvNXELWPrJctd9tGXdLVKNaezZCiqxyCcZgx+7fovNj5QVdxSganm9hscs1E2Z
	vrlwSPfV+Y9s3hWvACY4YHF3KWPz6lhHTuIqYZ8WGWr2qBOvhANVltVqA4gtOM5Yaq/RSUslnwp
	5L+IfxNy5xb5vm7REgAhwOn1iGt5EYN+xV6PaBQdEROvYWEZALxy7BZcn9DQhSb4NKQV1sxuidp
	RATOGZFe0+rhqKCmCZhWz8VN/I6MJhTLRh71/CahqRM6HkA==
X-Received: by 2002:a17:90b:3d90:b0:3b4:1926:9e9c with SMTP id 98e67ed59e1d1-3b5e06370damr893678a91.30.1796369716990;
        Thu, 03 Dec 2026 23:35:16 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c7bb9b71sm3381928a91.5.2026.12.03.23.35.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:35:16 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Ahern <dsahern@kernel.org>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	netdev@vger.kernel.org
Subject: [PATCH iproute2-next v2 8/9] tc: hfsc: fix overflow and divide-by-zero in umax scaling
Date: Thu,  3 Dec 2026 23:35:14 -0800
Message-ID: <f3499660-e65d-4f8c-8f5a-673549652b70@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
References: <3c88d843-f74b-4982-88c6-2bcf648348e6@mid.andrii.net>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

hfsc multiplies umax by TIME_UNITS_PER_SEC in 32 bits, so umax above
4294 bytes wraps: umax 9000b yields d 96720us instead of 28000us.
With umax and rate both zero it divides 0 by 0 and dies with SIGFPE.

Widen the multiply to 64 bits and refuse umax and rate both zero.

Fixes: f0bda7e5a52d ("Introduce TIME_UNITS_PER_SEC to represent internal clock resolution")
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
hfsc umax 9000b: was d 96720us, now d 28000us.
hfsc sc umax 0 dmax 100ms rate 0: was SIGFPE, now HFSC: umax and rate are zero.

 tc/q_hfsc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/tc/q_hfsc.c b/tc/q_hfsc.c
index f68e8351..ed051ac0 100644
--- a/tc/q_hfsc.c
+++ b/tc/q_hfsc.c
@@ -379,6 +379,11 @@ hfsc_get_sc2(int *argcp, char ***argvp, struct tc_service_curve *sc, const char
 		return -1;
 	}
 
+	if (umax == 0 && rate == 0) {
+		fprintf(stderr, "HFSC: umax and rate are zero.\n");
+		return -1;
+	}
+
 	if (dmax != 0 && ceil(1.0 * umax * TIME_UNITS_PER_SEC / dmax) > rate) {
 		/*
 		 * concave curve, slope of first segment is umax/dmax,
@@ -393,7 +398,7 @@ hfsc_get_sc2(int *argcp, char ***argvp, struct tc_service_curve *sc, const char
 		 * is at dmax - umax / rate
 		 */
 		sc->m1 = 0;
-		sc->d  = tc_core_time2ktime(ceil(dmax - umax * TIME_UNITS_PER_SEC / rate));
+		sc->d  = tc_core_time2ktime(ceil(dmax - (__u64)umax * TIME_UNITS_PER_SEC / rate));
 		sc->m2 = rate;
 	}
 
base-commit: 06b62d179bbb5b62cba965dcda48a613dbc59416
-- 
2.53.0

