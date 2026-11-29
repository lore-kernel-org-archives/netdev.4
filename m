Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994481;
	b=lLRQDtDA/h/FKr7NY9AmJYllKONBz+5mWs1CuTduP144TDSEu5hdL70QbZ6ucCDYe/R7
	 6i4xcLo9VUfuH46mVMsxh2xMJvcNI29J4UHuZNovH9okon4DYnbg5R5r6Id8DsMZHvDO7
	 4X1ylh8bUfhuVESFDrCIooDjQtkqCq0ZMARPjAvghW8skXC4LtFYjfbXBQd2QrtZ8VQnM
	 oKus2MixQ7Suuq9VLMEpK1ITrBdpOiNwQ8EeMkN/VjdCeOlPMkVNbOBvb4MzPbbKNoIxD
	 KRit95eYXIa0mrgy3QMN5X61pC1vSy8r2/r6KphzG5KOLEzNgthmfZrhBB6Ht16Nu3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6EFCkeca1WKur98sLc7f0fQeCODqz9+Uvqq/awrrj0U=;
	b=OSP+MJenNpR02/Wkr7GAkOayabEMawregclPzo96XNrdcGXovgEXUQlqxYYTCSyXTK8k
	 chYHUfKP934qjiYekVj8DCrvNPzRsvdjkmc0eCizedU+w+gDQZIeBk7/bJD3Afh+tq46T
	 Moo8aQ8mWe4CVS+DSVa2iubN2jQCIwZzVT/mSpRqSG/L3PiF2X1qE6WX+xBWkr4SXmr7P
	 4/35P7yZtnFM41sJ3KXC0XSaQiM/x3kLsB81RaLaPH5qMjyLsohOn28dYN1n9TRjPbJX0
	 aU5oA9XFfcAkazqFQ7m4P8NbCPWAoM76QMNfCXguNz6hvEdaYl3hMd0yCvl0KxvyoTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqIJ+SGV;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFAE606A336
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFAE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqIJ+SGV
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso9184273eec.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994480; x=1796599280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6EFCkeca1WKur98sLc7f0fQeCODqz9+Uvqq/awrrj0U=;
        b=lqIJ+SGVXHFwNMIno6HMckTnn6/bqjmc6M+MK0zZf5Kj7JYCUmhzd969Ju5+9Oc08s
         biNwchlTC8uj+TjKVq8E0GQc/rG/Ws2jwfRZeceXmi1IF/oOZHFGznowr1quukefShC5
         4gykQmI8MB2xiOI2xmWIk7S+VHoVTSAFBrdVH7pSK/rgVXt8JYzgIXd2pr4+2ihGnt36
         vqFiYz0OSdT+J2r5QGmCBVhwXst28O87mnSsVgSNq7JMCg2I+nU/+ogDbLrGfr99eVX7
         cBYr4go6ItqowYl5sSieCiuAw2H5bm+ngwzvD3t18xG4UEGYL/LPi5tLcdTuRqrjK6cq
         OoMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994480; x=1796599280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6EFCkeca1WKur98sLc7f0fQeCODqz9+Uvqq/awrrj0U=;
        b=ngfw7KfLvcW0ZcOUDC5HwoG38UHa2tEoT+3q7W++9qsWbHLMMK6c1L9QgBiMusqSvu
         ZE3JVWsniqEHZUqys/K2bI8SR5N3LR9LWzCoJoutq/7GZ1Xo/tqKEt6BAC2LqcKLcRgO
         WVv6xSLIaRElg8JCBcRhbbRMxmZfXrnc0DR+K7hiMcX6a0yEFFl/BUUdyI0zlBYoWTIm
         mznrN81K+fA8ckqvhihlQX9axP/yvRQiUh1gUWNk9qfC8c7W1Rfp1mv/h94yf0FznHN8
         +TjuqGiIqxc0oUcZ9xixfCEoGtgf1pLVX24z76Zr0TANGHg3vJt5nUjOEhiph2nKjFZ7
         h0eg==
X-Gm-Message-State: APuU4Z8Dj4eWn54GjtrsxwauM/fFmgxzPcZH8PNVmWUpGOJ9QdGLwste
	PGpLuHBCDYg/kgeZ88/pmut5Bt+jgB7ERjnZ/k5EXjoceh30oBHomrvRJLu8dg==
X-Gm-Gg: AZFdTZfOh9LbR3ANG+qeTsLIQdxXLA1H1MMeWhhOLB9cAV8IysBK5715MWa1DKVzOYc
	dGSBI+cebSTCbav+Jy0V3Of7CHksAKy3s4IVLgYmAnm5hwXYaXLTeJnPl5FimraHE7MC7++6YzZ
	siJxstBu5apLLHiXugzVSAjec0FOnHhl8ww3WX8+OB7eITFTQOtCJTPNbDHsBHHas+wXyI95cnY
	JwfhM6X/Zwf739glpChIS9K4TjlQhD06MGdFLKpp9crbxnt92rD3EgJWybmntZo8AFB22OTIaz7
	XZR19bhvve7qE7mlwxMcQ1KCcT2Pr62SZ97P839TJA1VEaFcUMSI+CneUi0o7pkLWpTuTx3Ww59
	L6J7me9cc+J0APwac6JESudmR/OH0xUV0OslUDRfsbr5KL9YijSkcMmCitQzvtIqYLB54xLmWaf
	xphZgEO1xMtmzUN3rTM/fEmOi/xwm9bhufF4aJkOOfUemRgygO3wfXXUCFRiyaWoyoUGqJy2ZSB
	UvuYjC66xdU4RhaVrUyhvu2eFi/jH90yJabxp93vcEPqxgb8YwPUUPnHTEh9/Env/3/7KeYJ6HU
	kORdFNu2DgnqC8arxE6hMAWome/9VI48HgEamD33tIjHWT+ywb6iCXa17BzXTQziREaDWitUQYR
	iKim9soGfUfLNS1klpZIA9REE8xGQP6w7RRRl9iMO4ZQpRw==
X-Received: by 2002:a05:7301:182e:b0:386:1901:d994 with SMTP id 5a478bee46e88-3861901db11mr28850096eec.5.1795994479727;
        Sun, 29 Nov 2026 15:21:19 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm84846061eec.29.2026.11.29.15.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:21:19 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 2/4] tc: sfq: reject avpkt 0
Date: Sun, 29 Nov 2026 15:21:14 -0800
Message-ID: <20261129232116.3399352-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129232116.3399352-1-dave.seddon.ca@gmail.com>
References: <20261129232116.3399352-1-dave.seddon.ca@gmail.com>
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

Treat "avpkt 0" as illegal. It is used as a divisor, so

  # tc qdisc add dev lo root sfq redflowlimit 100000 avpkt 0

dies with a floating point exception.

Fixes: 6987ecf0832d ("sfq: add optional RED on top of SFQ")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 tc/q_sfq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tc/q_sfq.c b/tc/q_sfq.c
index 37ebd977..5ed1ad07 100644
--- a/tc/q_sfq.c
+++ b/tc/q_sfq.c
@@ -119,7 +119,7 @@ static int sfq_parse_opt(const struct qdisc_util *qu, int argc, char **argv, str
 			red++;
 		} else if (strcmp(*argv, "avpkt") == 0) {
 			NEXT_ARG();
-			if (get_size(&avpkt, *argv)) {
+			if (get_size(&avpkt, *argv) || !avpkt) {
 				fprintf(stderr, "Illegal \"avpkt\"\n");
 				return -1;
 			}
-- 
2.56.0

