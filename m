Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689971;
	b=eAFs9CnMlBxiC4e13+FesiIqpcnS5zIVwER0u34VRbj9R3G2rGjwEK8fvPYqf7tCkgQq
	 UzuVjnM1p/0KY2mN35JjWGgPuz3XTA7SdQFEEmH8hCPF4q7GxkT/zCVnhbuDJngZxneWH
	 Z83QpLYEZMpJNyW99Lb21FdofOPRtaXn2JG7hKvX7XJf+UEytrDeg2BEgZwP2w+sG/ldK
	 Por6mj5NxpBkGLMiD6+hqjqh1zGjZnOcy/dvJ4AZw10wGqAKeVycaPMew7rPccmGQNNF1
	 lG3LxS55STpsFfN5Nw/5wM8NhFBWol4GJbLEDzGgIt2wBdYiG0Uf459RSfQ8Wc0Tvsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DN9oJmvoGVpOmLBxkxRwysEatuM26rAtdNl3drx9dMQ=;
	b=nAdckdN8gjJRcKL1MeW75k1PC7BsW0uH5Na2V/IYz9LBMldkYsXeAk055ncRVup+IQp0
	 rbFdassRv3LQ0C80fbDCIXa9MUadtrIgvNFR+lnwTG2Cu5YmZrOebtOHA4skCwNTVv39F
	 hhg2zK8YNWVxSj66trAKPev4dQClZoRetm0iVKTOfzQ/APPGm0NK75t0MEukeuxylVPP3
	 2lITk3h8YoKq4lRVMN71MY/IHePAr1jFiQ21MwRmLV9GOwOw/I7J3tjogs6mALxerhf4g
	 fBRYZHj0HiJAUe3TJfaocy4mJt13Pckd276ht7gszGFOIfQNurIIiVRHNDzN33qYwjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xYzqcR4g;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E92D606A6BA
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E92D606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xYzqcR4g
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-170135e43c7so659001c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689967; x=1797294767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DN9oJmvoGVpOmLBxkxRwysEatuM26rAtdNl3drx9dMQ=;
        b=xYzqcR4ge+05IhEm/qAO4rGo8Tx3URZ8GGUu1Oa6+WxVNH4es1JILhN95xIDZzSBle
         DB3boFJedQSrZ5EcFBIL1Ru0bWXl1CUVD/oQoA1m+Hi34llQPXnEc27H/k5THExMggfX
         qQpGsyAfscjYpFJv0xClnnfz0k/7A7BSa/oM61w495gPohWzw5lHIOPUKpY7EhmvFaU8
         DNfxOJwPw04TeQhiFWWbVpikGd5orjrSD3Q1ruu1BfyAg6lVZ/4RZmGR2yAZwNGH4GXN
         LOHhSu5cUvRpZA2ERMI9KpN9AFwLyd6i15irVrDFKHqESG+ExZpuUIK1JIytVi29M+uE
         Ls+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689967; x=1797294767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DN9oJmvoGVpOmLBxkxRwysEatuM26rAtdNl3drx9dMQ=;
        b=G/t2oqDsPDUkVSTFd5y3E6lSko2HbZVbqRgWDnCvdogC9D8FgIECG2b8MA2HMaoTJZ
         ZTzQxUsQ8WmiWhUbiFenD7pj72d/JHLmU6kG4gFxjNpQXazOqtP9n5RgzKw0js0p9EJr
         LPO8uORWweX9Nf5p3d4dll39Ac+G8bUZJxuDVkc3HGXRYUKtO36sHuMm7+NwD2ZbgbHO
         ks96v2f1dlqnlTJEfPhqlfsNEn5grHZMCKq0Xd8GTOI5kofqfvdIAf31q9+zE/aesXjS
         lzxwM7rllTDeEmi5R7xewWkbpbJ4TswIUjjb83388tmBWOws3K2G7JaNr6/bEPngnJzF
         C2gA==
X-Gm-Message-State: APuU4Z9uwH1SUEZYk+y1qhYFm0ZrbltKdOKG+anrKmYHcT3VlNGnFpsl
	bGiduaDv0Ad/T9Z4lkgjRiBCWhUVnxemMeZmGjvDO+v9QzY5Ocw0X6Py2Y3QfZPOvDM=
X-Gm-Gg: AZFdTZfDElOSTCMDrLqRS0L1apdfnEFDISwI5WvAyqthB0BKS1VYwMEdC8DgaXwuzC4
	iH8DZEBooMjP122LfBf90ZSewoJxuXssRXrOe8y5lXyhMojGjJHgSK+OaYU6EbPqNhQbUIMsDyW
	8eJKUIrXTU/cYwwHmEN3fH3uGGsCOPx1bWBvOsb7BSbAkOTVZ6W6YywtM/mBu5iT81KBw39zB/e
	59hvcGX4/wRtiw9Jrd181VXmJL7erdEeQ9PRyswo8G3KcQoBUj6waodBfqzihNb2NpgR4wbaLey
	J+jo1jzUWFzkUFN45373lJRI1sG2WL56ysFctQZnE+pqIxeqHJopoWTQwTCNLFPWj84mKF7cOvc
	7iEoqIMUbnhVS648G/+DGsFGzX7eBniv8MLT/rpa/irxHeYvfVGhEI832uTZ3mEUL2/21XuKVWR
	Pptf1scO+hTCexaUd/8n2vywyHvWI8vAEBhOBacjkS0kLKhWZIq004EgkFVzPjDkktUbnfrAD56
	z/99ok/4YseFDL6p+4C9fHcEU82HSLrzb9o0TIfNzYjqOjcPyKX/mU/NEjA1iJsE70rdh7uykSs
	nmQMIumskRY6rlT0+BQTZh7axmGtz9JEn7qExWP8cXQeMhJ43RszlraIHyQ8x7YlyWkcWsx+d0T
	4LXp91lmgmDguAMFSG/GdZ2sr3CzbkmKptVWrdv4027cd1O2WJXbGz3P7VWtrzQNFlOJG3GxA9B
	I2k7m71XXAzfEjIzjt0Q==
X-Received: by 2002:a05:7022:7f0e:b0:1b3:b3de:9232 with SMTP id a92af1059eb24-1b5d70ccbdcmr11423798c88.9.1796689966544;
        Mon, 07 Dec 2026 16:32:46 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm39761061c88.4.2026.12.07.16.32.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:32:46 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	arkadiusz.kubalewski@intel.com,
	jiri@resnulli.us,
	milena.olech@intel.com
Subject: [PATCH net v8 2/8] ptp: ocp: program the encoded DPLL frequency selector
Date: Mon,  7 Dec 2026 16:32:35 -0800
Message-ID: <20261208003241.28083-3-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208003241.28083-1-ahmadexp@gmail.com>
References: <20261208003241.28083-1-ahmadexp@gmail.com>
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

The DPLL frequency setter passes the selector's array index to the
SMA accessor. The index is not the selector's register encoding.
Pass the encoded value from the table on input and output.

This discrepancy is visible by comparing the table to the setter.
Tested with the driver callback and modeled register operations,
checking the value written by the FB and ART table paths.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index d5b5e85ddf31b..8f385f177e97b 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -5906,7 +5906,8 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
 	for (i = 0; tbl[i].name; i++) {
 		if (tbl[i].frequency != frequency)
 			continue;
-		err = ptp_ocp_sma_store_val(bp, i, sma->mode, sma_nr + 1);
+		err = ptp_ocp_sma_store_val(bp, tbl[i].value, sma->mode,
+					    sma_nr + 1);
 		break;
 	}
 unlock:
