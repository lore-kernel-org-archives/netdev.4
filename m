Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445814;
	b=m8j1XvyDausnMHNx1lnj9IO1QjPceqV8qfFW5XoC34aq2LQfKDVWMFUaddYrQbOBANV2
	 Wfh9oOFLUiaX8C7cANfqx4b0kNYH3Wk188iMVZWlKe3OORHeGttiafOWK3P3v2GM5dsi4
	 MZj5j7M8Orx1hLOQiNg5x2h3+h9xDeWxs8bszhxsbsGDJ4ouoLacJn+ZbjWBBoVgpW5vS
	 G8iiRerjEv21aVpfiakshFbHPw4ADHSrjy9yz0gSBmTxOeNN6fx01N9dSw+iIBuVVL7xh
	 r3qdimlKABUphnuaJL7lsToYBsshKozRMaksggyHhcmowPUkI86sSKbkVZqPphdGORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m5KVLSXbLO73wKq+UqACH6ricZcsO/Dt3gjEkQkH4Ms=;
	b=0fBaUo5wQLSDVhoIuCXLuf3DtwQg3MxhAyvrkIj3MS0OLd9hZc5pt1+np91UegBUVp96
	 /kMnbmSUKjr1kjIownaLOVsoW8zg43Ul3WU3/wu0yV5YWksEuBgg2a3oyVi9gX3Ln1E5m
	 LVCGJIi+ogjthcrw46d/q+twvSsin/A9/AFEdXhsAz2Y3OXEJTrH60g+nLkS+Xhlrkx1M
	 JlrAXQ1yqlapv4h3FHqc3u9pGrs2gU4K2c4DWX+biPBIIXi+xsbJcqa/N+ZvDgEiOzr01
	 xLQqac11wb0fuf1pn8XG/rT+SYV3SQHuG5DqnDh3no5NCZhMHRJxaheI1OmymE2uqlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjw0OvB8;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E036606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E036606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjw0OvB8
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9213922de73so29165766d6.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:30:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445813; x=1798050613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5KVLSXbLO73wKq+UqACH6ricZcsO/Dt3gjEkQkH4Ms=;
        b=rjw0OvB8E3cPj5VJP0dgX447+L7VQtQDWEs9unGlF+Oc7JWBRfUxRZEVEq85tv3utl
         qbSDp5YOVkXfwCBf7Ix0FUIF2oHH/r4tQXRicl8x+jegNy+8MPIm3KM+Seh2ncUDzPHr
         nKjhxEY2ulGql09MYDbk4mYLh60K/2xWQpBzIlv00BRn+R4KNGkYCi5ctJnbad5YCs1Z
         uQbhEJhJEGMySz3kQQZ2zFAZegt/t6iidtt/oi4cxJRBJkU7gfkeMqUbIi4YpKmokSIL
         5oaa6i7cJLNMsbG/HDK9Oyrj/AOL+vFFS4eSwt3rNGXLEE7OcCHBC8xqPSmKEVFMc0qF
         3gGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445813; x=1798050613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m5KVLSXbLO73wKq+UqACH6ricZcsO/Dt3gjEkQkH4Ms=;
        b=yop56zBbLezntxq25H6rtUM0A41eaLigjkTS/2P1NgGE1Ar/BbHY0rlSf9xD98ZXW8
         fNXcoqMye9VkzPxI87y7TAc6wd84Gv+b04nDqJR5XdkEZoc9uJyLURT3yKHqYQ25tSl9
         5HYfquWzeheWx02rPIWuwQw3OF/CTnIlB+sHuMPMlMKyuc448dGGMjz0uFLOIUjOAzLh
         uExg/vlAbkunDcSETIcS00SYxEp7FdVEzZX1rfQ5ShINc0MX1ZVRt6Rir1mIpSUznJVb
         QeARIMIbw+c1geiKLh98i/VPWDnCtiXGdB7YYMA10PVOnvQ7GGPz62Q4wbxyYw6Jb1b9
         RIag==
X-Gm-Message-State: AB4q+uEE3p9SigVirAyPOeJXnUaHPJC1iSq57c+y455Fs6sXz2sPI0HH
	BE92x71chgcGEwiYhAPK6fJ8Q7l9cY+86OCK1MIBs4pUsk+cdZAnmEJs0bqn86tExHkSITvP
X-Gm-Gg: AZFdTZcIPq8ShJiy4w1LhN7pPAuzMfpH+0+68R14qKaZCAe3JGQ4CIOUtgSJJ76aesH
	E3KkmJOhsZj5REqLyPvHqDLSvm2hSMeMVVVFNY6kEvo3i33+7qFwQhdlhC6c0+Cywk7CpoXbfcn
	5iY+EiBwUYC4CgJ3N/XZ7Il0p7T9Nr23C0UILIVm0Jv73UHvYc8Oh15YlFcD8EZl2FmiIW7TDG9
	e/1yFn64E8LihYMkZBmndd9vT9aasWfX2lBRPiAJp5/8wUzp9P50rPlzkKGC3NdD3I2xT4M99G8
	Lk+bnjQKWVMjR+V1nmGzweTrWgeEZiOtCXymb/DVhQkhet3ZjkyNlh9TvgJYzmqH0U/vvgbfGoq
	eXRxdABKuo0EiYozLBbLYQDENhdJaWwIC7sMY1UwzNb86bSy0NqTHPhZ0BH3EmTQlbaKbramxCA
	JcfUeOvYMhRTr2Y7gOmHG+niFRKWVBkKkJaDcV/6W+/x+iQzlOrhQgDMb/M0WVq70v0RQ+vGysg
	3d4hG1oKKyYVwvU/9sY+kPm6ievC5+UVgi2kFfVw3UcTfVKqVIyT4ypWAdZt53fYHFM4LGhR3lX
	d8tovI7r14G4USbOIsfcRfv9ipvznNa+r836sr7xMWuAsTTTNt94plZQLIPvMDf3W61H32+TGYa
	xWSfwEtefONWlEClOeuSuQDomVA==
X-Received: by 2002:a05:6214:2e48:b0:921:e592:4470 with SMTP id 6a1803df08f44-924355ca75emr61913826d6.6.1797445812912;
        Wed, 16 Dec 2026 10:30:12 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435841e7asm24272946d6.34.2026.12.16.10.30.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:30:12 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>
Cc: netdev@vger.kernel.org
Subject: [PATCH net 1/6] net: mctp: serial: terminate the KUnit test case array
Date: Wed, 16 Dec 2026 21:30:02 +0300
Message-ID: <20261216183007.55-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216183007.55-1-ndokutovich@gmail.com>
References: <20261216183007.55-1-ndokutovich@gmail.com>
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

The mctp_serial_test_cases array lacks the empty sentinel entry that
KUnit uses to find the end of a suite's test cases. With
CONFIG_MCTP_SERIAL_TEST=y and KUnit enabled, kunit_filter_suites() and
kunit_debugfs_create_suite() read past the array:

  BUG: KASAN: global-out-of-bounds in kunit_filter_suites+0xc4b/0xfd0
  The buggy address belongs to the variable:
  mctp_serial_test_cases+0x48/0x80

Add the terminating empty entry.

Fixes: 4fa9c5181cfe ("net: mctp-serial: Add kunit test for next_chunk_len()")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 drivers/net/mctp/mctp-serial.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/mctp/mctp-serial.c b/drivers/net/mctp/mctp-serial.c
index a5070ffa9a95..0ef28dd3c83b 100644
--- a/drivers/net/mctp/mctp-serial.c
+++ b/drivers/net/mctp/mctp-serial.c
@@ -622,6 +622,7 @@ KUNIT_ARRAY_PARAM(chunk_tx, chunk_tx_tests, NULL);
 
 static struct kunit_case mctp_serial_test_cases[] = {
 	KUNIT_CASE_PARAM(test_next_chunk_len, chunk_tx_gen_params),
+	{}
 };
 
 static struct kunit_suite mctp_serial_test_suite = {
-- 
2.43.0

