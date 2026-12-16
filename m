Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401535;
	b=c8bVx1DVuUrAkT4X7EzIUo3aTfoXt8A1EjyVFjeBFS2SIJFmmSS4sMn8/PHFXIMpxhFF
	 DXEyN74sLQxf9XMcW9IHU+gL73A2dWR53VXUdjEyZV1Z+BTCdIVdsxZJE7/K9xiTQa5Dc
	 HEcLr1N0+cFdnPChJ0G1g+0igQ2nEsR1l+KF2/Q89RzV1RufavG5MUyl1hID0oTBGk4xa
	 Ul6nNWPg4qHPTWxasEC2c4G1MljUBQdHIqeZSiNfV5Pw6DNzpIDO2fJft+2ecyNF4xwRG
	 sJ9KH5Zutc5mWwHseE0vnqE7OWwCm1OHA7ReYhL8iHSm6F8yux2wU+Zz/1RilvlHAnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HDMKu6ks3GuIVwChH40YQW44ATq/XDNAomxVmsiW3RY=;
	b=ono2IDoX8M5+A8wiMmzj1nZfBD1CgL8EX61vF1S9/l9UnTuVSvHMXJHa4eo8oUxDphas
	 Fu5rzvj613CKZPORSL2BLv+N7MtirjSHTLt1jScuDhsNXbQOXGgksOe9HogkxDJMB3V6h
	 Yc5nWoN0QnRUpz2bm45ayGJuKsbsjoq+B5T7a6Zi2keUUMrIq6Y8Ex4NSc8EpqMPtG1JK
	 BpF81FZFxnlF1bUu5MvJ8j5RjBl/2FQRUOx1iQptPhu8RoYj5ifXz7OcdbDu7ODjmJODr
	 scWtSCpeCC7HP2Z1SgGzi2zRFCiDEVOWQVI0THtpTMmreqa6zfbh/fJORQbSdFDjk4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ieopSRuV;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A7260A260B
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A7260A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ieopSRuV
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1604336a91.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401535; x=1798006335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HDMKu6ks3GuIVwChH40YQW44ATq/XDNAomxVmsiW3RY=;
        b=ieopSRuVjwg4a1vaV1Rs6doS+9r+juKAujwwym5cbr++xDHOhD5GTgBbZWqbPd6XVK
         sriwpBrekjqAP11u5QsmfdC6a1+EpQiRZyNyQmJz9RVYCsLhUCcDm3HQph5ExgDoee1f
         4OYU3P/7svae7b2J/EURNgdyKW1Mtwc1244pugs/Qb4a9QXZjqfoTLdS+MYQkjg9v86Z
         U+EID8a0Y52fmKrt0emgE5+y52wT8+Ppr55E69dLYyAKdUjaM1p02plJLubVkDQxiBNO
         I/IoZsSJ/VCttEEJSa6vtuLgxYMEZL3rXCKQFp20I3/kxdx9B0aKrndCZ89gMPaa3JYN
         TC1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401535; x=1798006335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HDMKu6ks3GuIVwChH40YQW44ATq/XDNAomxVmsiW3RY=;
        b=bCoRERJW+gIaqPOmW8Pf8KZ7PN/zgXFeK3FDu6J1VQeIEQXJavohV3db/fsBbVr/Xk
         m6Rp8XWAcRBJDxkff5/0faap9HUTI2k5q50M4jnflQu5Tdkg0woXLHUR5f+bVf1aMp2K
         gX2hGT9sgaojntLCKqUU0OxYKQXO3Rm5B7eaa1tfWvqCY6/OnZvTMynDDaUxMowpS90A
         kBsCZIoJyPQ802oAUByu+gA0KDc/dXqka2MGu2AT2IUQ6dtyy9lHEDvNBMxkf96LcVQU
         EigZzJIEZ9wo8Bo2omWG7U6CoGpCrelEXm21rood3S9gtCXmijgZotrsFEMXJcs3ejMY
         R0vg==
X-Gm-Message-State: AB4q+uH4n2MAansSutWM7MT2LrYE0DESaQw+JoZsjiyBuIFSoCrjKIOu
	2hZYeYufnRbm/6rGhvgoBVDY+8lUsRPCo5FNyKcTo2s/5UVfXhBdGpLih8872KyePvP/29UtnoR
	NHno0
X-Gm-Gg: AZFdTZdqJ+EofDnXr86Gyy7V93qissxdErJDHK87RUAV2F7FVWpWGSDx9HSPGm57WBM
	pY1cxwkN07Ss9fRbK9tlvN/X9i4BkJr8E+CJ28ePMk/fcEWSgsvFMCOgpX19H6fKh8WB6nnzMei
	qd1ce3+uIEmII9kPscHHc5n1nS4xRsVpHXYlY86CMM1bEQF7ohCQOcrsdB1tBFDoxA1QA1oRcPM
	eUpwE+6YaZka89tacyogZbD2YdcrDIs4lT+O34jGW96tnbJJ/3i+IpMkIekdLysrA5v26gk8/XL
	sOjp4YvL48jpYIGKHbf9vbcULv64EUUp995hFpyB3SIW3bFSQl/yj+dkcM5nWSd4gFJaShhXLJ5
	b7FdFg/ojKir8lLKOu+xlVRrckX2QoV4ezK+5jBn8qi4gA154YRVBo4fWtfYhsZRQ8zzFzpc48E
	BdF8JoFLDnvje7UhomvGD+fzD5OknKID4LRvW8xhYxvOrnyIjmYj11oV27mWqNjqig98hIlKHvP
	wLqrBrpqqDoB5FAFseQv+ifZmLgihfVXCn/p4nN2X2FPmBceW69z7yyY0/pZmZYlVOLytPkThRk
	DW11DdQEwEwL/SFQD+DROkJTfZL7H0Ti1rSdWzADBq08hB/dMrOUQ1p6ZqormR1u7wusnyheCL6
	mz7y9ydyb0Fsbqg==
X-Received: by 2002:a17:90b:3b46:b0:3b3:f97d:608c with SMTP id 98e67ed59e1d1-3b94c72f19cmr706755a91.7.1797401534999;
        Tue, 15 Dec 2026 22:12:14 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:14 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 14/17] ifstat: validate scan interval and time constant
Date: Tue, 15 Dec 2026 22:04:27 -0800
Message-ID: <20261216061203.430016-15-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216061203.430016-1-stephen@networkplumber.org>
References: <20261216061203.430016-1-stephen@networkplumber.org>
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

atoi() accepts "-d 5x" and "-t 60x".  Both values are scaled by 1000
after the range check, so "-t 2147484" wraps to a negative time
constant and a negative smoothing weight.

Use get_integer() and scale after checking.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 misc/ifstat.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/misc/ifstat.c b/misc/ifstat.c
index 319fc332..c434d8f2 100644
--- a/misc/ifstat.c
+++ b/misc/ifstat.c
@@ -11,6 +11,7 @@
 #include <fcntl.h>
 #include <string.h>
 #include <errno.h>
+#include <limits.h>
 #include <time.h>
 #include <sys/time.h>
 #include <fnmatch.h>
@@ -874,18 +875,22 @@ int main(int argc, char *argv[])
 			pretty = 1;
 			break;
 		case 'd':
-			scan_interval = atoi(optarg) * 1000;
-			if (scan_interval <= 0) {
+			if (get_integer(&scan_interval, optarg, 0) ||
+			    scan_interval <= 0 ||
+			    scan_interval > INT_MAX / 1000) {
 				fprintf(stderr, "ifstat: invalid scan interval\n");
 				exit(-1);
 			}
+			scan_interval *= 1000;
 			break;
 		case 't':
-			time_constant = atoi(optarg);
-			if (time_constant <= 0) {
+			if (get_integer(&time_constant, optarg, 0) ||
+			    time_constant <= 0 ||
+			    time_constant > INT_MAX / 1000) {
 				fprintf(stderr, "ifstat: invalid time constant divisor\n");
 				exit(-1);
 			}
+			time_constant *= 1000;
 			break;
 		case 'x':
 			stats_type = optarg;
@@ -917,8 +922,7 @@ int main(int argc, char *argv[])
 
 	if (scan_interval > 0) {
 		if (time_constant == 0)
-			time_constant = 60;
-		time_constant *= 1000;
+			time_constant = 60 * 1000;
 		W = 1 - 1/exp(log(10)*(double)scan_interval/time_constant);
 		if ((fd = socket(AF_UNIX, SOCK_STREAM, 0)) < 0) {
 			perror("ifstat: socket");
-- 
2.53.0

