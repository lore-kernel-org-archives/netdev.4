Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203132;
	b=lV47y3irmiUH+ZVGeZFMl5coifWoG2CYAD/+uxO0VQhmdBcE0yfW/xFH+hIoPkbI+Q+2
	 UsSbdaLcAvZGUSNwCi9mEMxda9Lj8QCsFijJ98JNxHuGZscWI5QXveyiRunZd3RPrnQLr
	 GSwR0WDX5mUloQyAtXxr1ZOVFPK2XSwjH/eul84VdVrZzA9fAUCY1c5Pe2elXSveiFAmx
	 EHVe1NG3w/fm2nIGYMLv3wNN1uNZ1aC7HKtBF7yaz0LSIUI5QALAvWM5lWWzaLBeEpvCL
	 LC5w5TPKQpcYMhNk8GrdqWQU9ZrDKYK6op88lCTk3w5Szr7oK7NqoMWmquNZzAQHthg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qGKFM8y0o+6zjtYD/NtlJcXShieNuGzWfCEc9lCQSaI=;
	b=rT6GgDGuRYBwUGn5k3JsM80Sbm97vJsbUVjNQPho4v8AjScf40JSziZXBSaHJCZHLwc+
	 8BqRTBjqILFQQMUULS9C/yy4TeEyTmNg+l4d15Xtf2VSbWhWvTwEeTgps2CwXfPqsfIC6
	 ABT4wX0d4srifEAL8d+hN/VkyG+bJWhPbF0xN+GESoJEIFeBbMnOueSv2G44CNYC668ZA
	 FuXov9M00sHAYPF8V0yYXvBqVYPnWMJyZrIa1x+HiJuTWtDtzOUZS0KlChi1jbuS37fwS
	 oda3qZb61io81LxzDWvCajlw5pXLR3oF0FeTrAj3NiTXFg2efaaerNiuy0LKac7yeiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBuSj3Od;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C4A606A32E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C4A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBuSj3Od
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2af4c8d00so4923548c88.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 15:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203131; x=1797807931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qGKFM8y0o+6zjtYD/NtlJcXShieNuGzWfCEc9lCQSaI=;
        b=XBuSj3OdH3zCFSGEcQTiTYv1srgtaoJ86fjBUByJAQjvPwbGxySm+m+YDi80oJ0iho
         Ij+JYlROeBaOlReD07ZPyg2zDp79vdQp4thaRAXcoJ6u5YDwdCXTHlUi3NcG8wBfbrHx
         VhhhvVNy1OyypQwlgsQ08TnnywACPGPAcIGyDrl91n45HLkhuwRry3oo7Mb+ZKeqjdzB
         zToFDjeVij2sUjS2vy9bJK0SgoLZushYKTzYaGSzOtz8puhJ0jyT59mQHp7VU4Ku3CDd
         7EwseijNEwHSD7YqSIkp3H0/wAcoLgEmm81miP92somMxCdCEq+bv1WyAr3Eh/1WLEfm
         SxQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203131; x=1797807931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qGKFM8y0o+6zjtYD/NtlJcXShieNuGzWfCEc9lCQSaI=;
        b=p2nd3HWAD9E3iEl6lvn2Vt6jCYkP9xhHttlWhkP3idOWqeRXIVIcrO2xPCM4r2RNIc
         6CJlYv9GNg/25OuxC+dqPi/p3fptLGP8/T0RVbq/eNdamgewvyCkw/HP1mt/LpuYTbrD
         PFd87ujLn4CMYDbuJTn9+zwOozx65UAFNVOsJwxIY8EHSy740VwYuwy7h3m0fWCaFSMJ
         V6ZEkY4Sp3L3r5PWT/4SGH8kM5SZ/TohfMb14yzyEaASBx07H/Aue9RNUtCipPja+6/F
         /oYfaZ5wiElOmQ1PXSd9qotvn3HvSJcbduIg3vzJQasvQnFjgoZt6mR6+n135G6064jJ
         jZAQ==
X-Gm-Message-State: APuU4Z/M5Co0hgBU84VUaw2MJy+Ta1PjcnUVsBb1L7SSIF/5iKurU5pA
	sgNXqV1e2vcoklzmvivAo9kwleMpLfnPcoXE5ZMNsEnmTCbLZbxb+KrXH4ofJw==
X-Gm-Gg: AZFdTZdgoB4eGNtANnCLyC8P3JfuEs77IBf+r661BmSITC/fRFw+WeFh7Mkfyd0tlLm
	TSI9hHWuYPI9Q3K0/eq/kGzixWix8LF9TSdrP6984FL3VhhzCHkPvN/oQu8jtQsH6FRV8qR2rJH
	wmE1+WeL7qe/12WdW3jZG7pDPrIOidqu6B+n3h3J1JPRuZt2toifjZ0mdbMVUIpOcpw4XoNY5b+
	7FzMw3WuWWxXCVt9zRVzD5ouuTWdVwWEgaSzYnwRO/Ow3jHC/qkDfpnllS1878NxC1I0gpw0oeg
	VNZTqZg3CIjkOcppW6oOYCNEwgq8HYhXjCmjzkno1Lvv5xrFRDC70NfQWOcnLx8legerrylqZPs
	cQ8b/5oBQyzKR6+0H6VDLc8Zwo+0tOOIHkfhs01jA9Cmyyhpls63GtcH+YH248TrgTbWl6O+3Do
	bHtVLoJBH3ziLhOUOWFEmVxLOxtb0QWMZqYeQJw26sPDT+fSgaCGB4+YJgKsSfryekzCZDxoHyx
	BvIKaGMZhGCLRXUo4ZJ4MNPp7N08ugK0uwcADCQnlRlnuYPwDgKzFZhQH+splEjK0hLQ8rY7Z3j
	G+Un5t131WuZT+cDwE1Jhd53SXOZUHsFSS0mOtHaytDsddJUY8EWszCrCWe9ejFWm4ZkvB/ZKBn
	btWdDFYcw8TD65e56g5737hME6K5CS+o/6KsMYQxK3nyjDA==
X-Received: by 2002:a05:7023:a47:20b0:1b6:15cc:b81e with SMTP id a92af1059eb24-1b62532bd9fmr3290093c88.26.1797203131311;
        Sun, 13 Dec 2026 15:05:31 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:f1fd:eb00:2fcf:8370])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm17902188c88.10.2026.12.13.15.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:05:31 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 01/15] ip: seg6: reject an invalid hmac key id
Date: Sun, 13 Dec 2026 15:05:15 -0800
Message-ID: <20261213230529.2107201-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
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

The seg6 and seg6local parsers ignore the result of get_u32() for
"hmac", so an invalid key id is ignored. The id stays 0, which means no
HMAC, and the route is installed without one:

  # ip -6 route add 2001:db8:5::/64 dev lo encap seg6 mode encap \
      segs 2001:db8::1 hmac x

Reject the value instead. "hmac 0" is unchanged: it still installs the
route without HMAC.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Tested on x86-64 with seg6 and seg6local End.B6. Before, "hmac"
followed by x, 5x, an empty word or 4294967296 exits 0 and installs the
route with no hmac. Now each is refused. 0, 5, 0x10 and 4294967295 work
as before.

While testing I found that get_u32() takes some negative numbers:
strtoul() negates them, so "hmac -18446744073709551611" installs key 5.
That is in the helper and changes every caller, so I will send it
separately.

 ip/iproute_lwtunnel.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/ip/iproute_lwtunnel.c b/ip/iproute_lwtunnel.c
index b8454c7d..91cc772e 100644
--- a/ip/iproute_lwtunnel.c
+++ b/ip/iproute_lwtunnel.c
@@ -1013,7 +1013,8 @@ static int parse_encap_seg6(struct rtattr *rta, size_t len, int *argcp,
 			NEXT_ARG();
 			if (hmac_ok++)
 				duparg2("hmac", *argv);
-			get_u32(&hmac, *argv, 0);
+			if (get_u32(&hmac, *argv, 0))
+				invarg("\"hmac\" value is invalid\n", *argv);
 		} else if (strcmp(*argv, "lookup") == 0) {
 			NEXT_ARG();
 			if (lookup_ok++)
@@ -1569,7 +1570,8 @@ static int parse_encap_seg6local(struct rtattr *rta, size_t len, int *argcp,
 				NEXT_ARG();
 				if (hmac_ok++)
 					duparg2("hmac", *argv);
-				get_u32(&hmac, *argv, 0);
+				if (get_u32(&hmac, *argv, 0))
+					invarg("\"hmac\" value is invalid\n", *argv);
 			} else {
 				continue;
 			}
-- 
2.56.0

