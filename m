Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449340;
	b=s+11YWX76etYUQM5lcuTjXNzsf3aoIjDBd1TYpD9yxSD9UQ1YYnZfNU7UKP3m9KNxcmJ
	 q9tUvsJZDXGLHypM6DfJ0oQ4qFw1oD5PlQF4L99xnZ0I+l8oW15LZzgfzRXS02ajPgzuH
	 uFfY7VwQhbI4825rmnyYi77ueezdSuT06xOqXi816cFGHHnwAtVn4EHLR3kCzw9nsfkJO
	 40nwnMugALiNODWaCvdZZNNY1ux6hDvtiM4t9+RYbnSRe+oITizwIju6iGSHkqF8Zx/PQ
	 jaZSLetiK6J7R6mUGBg0ALzcl1ls8B1EicPUfgM1Tm0/2GMTdo0506XwD2vbaWYkuyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NFp1B9ATgh2m0Qw1busmi4b06MTRDIIfkwdn/ACilJs=;
	b=HxQ7FoNJkq1SUDvPOgi6zXX4F/Nu96gLaBZTh7uqSl26cbxPEvpEMMWnA7FNOsTYpTaA
	 VGMgj6LnPcu6Q/iYwCYO539ZOv/LbwgheC5HOw0anQetbbtqV39EWb4juO0c3k4okLW85
	 Gujnun8XBZv5VONy0nC0HmwfsmZ4CXhuIDZC7RCwh4S/KN2oUPkTKRSiNy456wIV4+rPU
	 0p+7ooF+ZUTz55ziYmpOyeqXh1kBrCgvS6a2+HbAEASAdW6ZMmkQGmuDFOSHnBhzTFAVa
	 NRY8knUyvDkKZrcsRHmju9jPBxXIHdl9fFu93Fd53wdjP53GdgsTY91b5/AcqZXhn8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QRu7PhhV;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C405606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C405606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QRu7PhhV
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1072170b3a.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797449339; x=1798054139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NFp1B9ATgh2m0Qw1busmi4b06MTRDIIfkwdn/ACilJs=;
        b=QRu7PhhVudBlCzvKHgQ9hhIVOadpmWeMw3i4Lfb/o9czkKMCnw8mk5N4gSdq7Vzviw
         2/hspib7potEEDmYb0IQO2AForurW075qFR88vkV54o5C3BcdMPe1rF1rmhAhfzbLpGd
         g1gGWmCJQt4PudnEDITWshVSgIKxU05DfIZaUhLWqj7l3X+oHIhYjvAfVe28Lr04HrDH
         lqb/jCZ6S6NlrIafg5y51M4tHNeSMuE4fX2qpM2aK0Q+Pf4kvbD6cDn8q4t/I8SyZodF
         eGRA0uWgDzJKoyxQEfp8SurIYVQzvFumD8mJ6UjoLvYr3s3VMj/3gc4ZzfZtew0B8sVJ
         RNyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449339; x=1798054139;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NFp1B9ATgh2m0Qw1busmi4b06MTRDIIfkwdn/ACilJs=;
        b=Bs5bDZTxsx1NJIf3I/cx5DHbDFDtKsF8gEQs0woBmlA8emoxgROLnMcBiSl4PSB/Pk
         KmxFASaYO3Jnv2RDwY5AMGlHQzd/Abt8MZyNqk9CJixj74m6TtrGHLpkj2LiLIiSX5Lr
         DX+dkSmEBy2mWUwp9u2FaKmQz0ZwNldE7bsCcaXoliyEjaqD72W0UViWG6zHc7KkzFlH
         XgoLqiNAfCPeq0CIcetLijWsanLxzBoQymLw03DxWoyix7/iRBs/0uRQxu0zH7PqtJRy
         XwMlFC1ow8wC5Gbil2KVN+I65D6WmDvDcmg6ut+hbN8o+Dai/qz2mTYKjmZV1D36Rb7P
         BLeQ==
X-Gm-Message-State: AB4q+uGR5eVG3fTDLEntJfWIoACHhTgKECYk0M4RgHW3Oodvt/ZZT1Ng
	r5O/WxDofCdvglLKhrCkGR2NDe/cGIROL2LDqiPjWkEo8u24oU7rF09kGIAhL2VIBMLYDzhbLD7
	PoHxSH4c=
X-Gm-Gg: AZFdTZf+yHI4/q5eLk5h9VuTdes2cknz0SIfnlwPRfVTEaktBlRIAJQqEQjGH45VlY4
	JOilrCvgQKh77DzNu28P0bMO2VZX9l9QNgoYcA5Qs2nf2BeZ/GTvP/sZBartcE0nhXexlYQb1fu
	J4kkRlRehrhfQn2uqVyN468gHdaV+ANSGpbrbH0phnbqU9KcfUgBqvEF89GGZNlt+BeyO+phzoT
	vfOAk2oeFWzaNpNWMt8fWG9CnxiSjLuc93gevJsNY6rsa0E0pr9wQ3cNCU2XEOTVgbhTa6QTIVo
	uOaVIl6WfMe95aNu7Th5J+W+sIySo7teU0EjI2y06SQOjtk1GV+W0ampdcBcHFBhy0e+B6+/naV
	n612C6EOfKHfXGddeUZyS3IFcK0GLLfTOlkz3SNlScY5zFQBT/gkvRR1XBbZObsyMHKblPTCHn+
	wmDp6OS4ilfNGzW6mouXOJBsVavs9hjR6WOi8wFBVuSfoT6MWCpXNpRpycAnBQXUJvnPHo5fG6Y
	Jag8sn/En7AUmxw3GQMUnDNgrTEIRKytEDrNpIMA1cFe4LpHCevh63DASdqgqaOzq5888YtZy7c
	Dh2gywpwf9elT2B0+GyKV8loMHrsVHFSMWD/c5mo7m7WzSRQ9XBGdDcirYj4AXHBZ1djE8XeyjH
	sjVa2TiK5HxpuS2yI9lK48uUTOT0CTC0LGsk=
X-Received: by 2002:a05:6a00:35cf:b0:8e2:a121:fe2d with SMTP id d2e1a72fcca58-8f0a3fc72femr2741771b3a.48.1797449339457;
        Wed, 16 Dec 2026 11:28:59 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab71f45sm5900233b3a.55.2026.12.16.11.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:28:59 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] lib: grow the hostname cache to 256 entries
Date: Wed, 16 Dec 2026 11:28:54 -0800
Message-ID: <20261216192854.580098-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

A 32 slot cache is too small for a long running "ip -r monitor" on a
busy network: a single /24 overflows it, so entries are evicted while
still in use and the same reverse lookups repeat.

Use 256 slots. At 280 bytes per entry the table is 70K of bss, and the
multiplicative hash spreads a sequential /24 across all 256 buckets, so
the 4 entry probe window does not saturate.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/utils.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/utils.c b/lib/utils.c
index f4bd53ff..1ad60e73 100644
--- a/lib/utils.c
+++ b/lib/utils.c
@@ -1097,7 +1097,7 @@ const char *family_name(int family)
  * Open addressing, the oldest entry in the probe window is replaced,
  * so memory stays bounded for long running ip monitor.
  */
-#define NHASH_BITS	5
+#define NHASH_BITS	8
 #define NHASH		(1u << NHASH_BITS)
 #define NPROBE		4
 
-- 
2.53.0

