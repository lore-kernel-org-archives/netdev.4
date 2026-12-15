Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356152;
	b=yI2/ctjVsvoMmREzC0fTDg4EWYmN44kZm7iYhhaY/FMTPLWST5/nZO2/eIxBl+pOx2Zp
	 9jPZkA6zq/9R1/7w/+COHsX9IFyWW5q+L49hkU1z1IRxZU1cFaHO0NYRTHps6P9bXqcsR
	 cdEB2LzkT6Y4AkHV+Q8DmGWSue/4Q03Mh/XpUQteA4tiatn7g5HxPl1weB2R5hwLpo4qu
	 h/7QWvt/2ruHa07m36IuDZ2wCAV0Id8ZXvBxXROyR+dcRCVg2oAAvP3Xffhb4+zstyTda
	 Akdvls28Zi33Yq/i0SvUpe8XwgxTGz6zTB51BkePb1CE7YM5rE9HHvzbMkkjVWf2oWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=boAo67pKLe8NhsLyMBfqgeGmt1+lc9bMjtXgJ/6uVAQ=;
	b=2W5wU66SNBZKHJpt+ZhMhtg097xUQ+aTwSu8BCAGEW3FG+m1eO8yELg6kC/BXcyJ52y5
	 gjLBayT9pmEABJhkQZfb+O+XG2/KhOq7idkz6x+MJzWSvWCEoNM8doVUnCvSF0wwKxGez
	 tyfrLeNaiefY6lPeTucZeSRX3J94stAsNG7rhnkIO9e5TAikCwBCihU0C/d/eHreBayAq
	 FCxQZ97aVFFzMJimKxJQGOKuVLafG/y7dkK3daJe1AdHZR9adSzkaJFUUx1P2744ds8lt
	 SuABtVpRXvLEn2OGre2PnV50liWoj8FlVFGsuvzTTfEUN/VL7O19CtLPRS3/Uw0tUpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="qs/+tsNz";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D39606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qs/+tsNz
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0213202fdso6397705ad.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 09:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797356151; x=1797960951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=boAo67pKLe8NhsLyMBfqgeGmt1+lc9bMjtXgJ/6uVAQ=;
        b=qs/+tsNzlm5ez7feU+OuiGbqQyvIEI01raJMCBxT3t7DA0bTfOLfLxPXbR6hcumrta
         0OvBK4zsiON7q+pisDjM1uIE5pdNpCnoNrA8vvcmoEJ0B2vQkieWiK0RtXlbrtt0X3k3
         LFoyZhqr3CfZ1W+uJQX9D4qHDE3+vMuGovGlTbDzdJHAStLE0E0BuPaDb2QmfJ/DTwjh
         UVYHqP9ZBmiu5fUEr9ZONkJETU+XBYZ2VBDmgsHOWRN0LCajqHLJ696dRehNJr/0XeRf
         AF1GJKfBiYAe9ZFCc3+a14KqKM/9V427Iq/zl1F0E8jgwymQjC9oVKc6+Z+2uGwtzNbX
         folg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797356151; x=1797960951;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=boAo67pKLe8NhsLyMBfqgeGmt1+lc9bMjtXgJ/6uVAQ=;
        b=i7atZTpCVHKXQRy1LFO2SVz6qX5Ztx3D5rFrYTvkHRCzLiHxxSEixHCc44btseWYxI
         slecKsPuBhPZAY8Vhgee6OYuoXV9MFTAUy3YEsw01/TB3lBtchfvXMe9xPmCgba4yu0c
         Es3Jxcw1HpTRZazv3nSyjcZub2UJxK73BkztM9iZyZcgUMs3+MvNLHWYObRNOKLu1yUJ
         X/pOlKHsMZPigVcd90P9GBqBXcf5SRnfcQjih4exrLziDQajY2p4lbmpQxxjoTq5cREe
         nUuir0G0jAv87TslrimW2fSn8wp9TibkNfq4FqfyDLJ/Y2UHXQPLxH4X2PQM501764gC
         6teA==
X-Gm-Message-State: AB4q+uH7rSOf5o9HjO0KGqDyM4BgGvPtRxlftkITTBpjKag4fkCJirLK
	OCZANM1Yg9VFmW+eDZR3PijHEbKFG6i/ZPXjP5g5s5YRv9p/T7oYdKHcp2k9LELfAtQHfyOmHdx
	0Qeh4PRA=
X-Gm-Gg: AZFdTZf+dneSUgxB05F/NsavP9aelqttKvKN+qNF/LRS+BjU0QZ4nVUdwlCePLgoCZ4
	oRvuAYqqUKgPh74Log1ms7v4D0CG61UPsooY1Jri2ZFAurtiAEJwKxt7OwrDiJ9F1f6mgqXt7UH
	3DxuLX71EpHDlKDbLbwGFku84eISJ4qJho0tm0zE6gzjXAg/1mUIca/aTzv2eqKg4IEFnCElAGz
	EeswICMeMzKUOgsBmS+/ht7/gLtpZRvH8ePKlcX/Z31AbiTidZOsehzmq67Tq3gSU0G/tvoxoxc
	MRZBzGspsKBZcesPAz3k4dLfRfKeu7hh3868GtCb7xqCC82/MKABrZ5aYRkKpiSCWIwCUbqqUi3
	3dIFxFrjH92g91gE8xemqvnrDv1DgtSFu54cA5AzfkO97XujhEc1tjaDyBq0Q2IZ30TECMEQ1g/
	OTjvqv0SMjGctzP3GAmioAEKuXQ7ZtsikCt4TUCeZfLXRVwbocBeFEHAG0yK2MAQEFi8+mHHRjQ
	gKCoB1WyudQ+jDyGqxBemfsjZjS0U8ivx7Cewa9QRg9gV8siOWwQepyHQFwX/FLZrbA33+5V2p5
	RJSlfxMDEXFG2MwW63eey6E611uQY+FFaLpQmG+FC9QlHuZLOgryqElhhZ7x6Q+lxyQz
X-Received: by 2002:a17:903:3204:b0:2f0:2c63:8bff with SMTP id d9443c01a7336-2f51fed5502mr10205ad.39.1797356151512;
        Tue, 15 Dec 2026 09:35:51 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm3290935ad.76.2026.12.15.09.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:35:51 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>,
	"Claude Opus 5 (1M context)" <noreply@anthropic.com>
Subject: [PATCH 01/16] rtacct: use the common generic_proc_open
Date: Tue, 15 Dec 2026 09:35:49 -0800
Message-ID: <20261215173549.460239-1-stephen@networkplumber.org>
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

rtacct carried its own copy of generic_proc_open() that differed from
the one in lib/utils.c only in returning a file descriptor instead of
a FILE *. The path resolution was duplicated, and the local copy
shadowed the prototype in utils.h, so the header could not be
included at all.

Drop the private copy and use the common function. Its single caller
read a fixed size table, which fread() does directly, so the raw
descriptor was not needed. nread() is kept for the socket read that
still uses it.

Output is unchanged for a readable table. A short read used to exit
with an error from nread(); it now leaves the table zeroed, which is
what a missing file already did.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 misc/rtacct.c | 32 ++++++++++++--------------------
 1 file changed, 12 insertions(+), 20 deletions(-)

diff --git a/misc/rtacct.c b/misc/rtacct.c
index cd84b7f0..c1d738b5 100644
--- a/misc/rtacct.c
+++ b/misc/rtacct.c
@@ -24,6 +24,7 @@
 #include <math.h>
 
 #include "rt_names.h"
+#include "utils.h"
 
 #include "version.h"
 
@@ -37,20 +38,7 @@ int dump_zeros;
 unsigned long magic_number;
 double W;
 
-static int generic_proc_open(const char *env, const char *name)
-{
-	char store[1024];
-	char *p = getenv(env);
-
-	if (!p) {
-		p = getenv("PROC_ROOT") ? : "/proc";
-		snprintf(store, sizeof(store)-1, "%s/%s", p, name);
-		p = store;
-	}
-	return open(p, O_RDONLY);
-}
-
-static int net_rtacct_open(void)
+static FILE *net_rtacct_open(void)
 {
 	return generic_proc_open("PROC_NET_RTACCT", "net/rt_acct");
 }
@@ -91,6 +79,7 @@ static void nread(int fd, char *buf, int tot)
 static __u32 *read_kern_table(__u32 *tbl)
 {
 	static __u32 *tbl_ptr;
+	FILE *fp;
 	int fd;
 
 	if (magic_number) {
@@ -114,13 +103,16 @@ static __u32 *read_kern_table(__u32 *tbl)
 		return tbl_ptr;
 	}
 
-	fd = net_rtacct_open();
-	if (fd >= 0) {
-		nread(fd, (char *)tbl, 256*16);
-		close(fd);
-	} else {
-		memset(tbl, 0, 256*16);
+	/* leave the table zeroed if the kernel data cannot be read */
+	memset(tbl, 0, 256*16);
+
+	fp = net_rtacct_open();
+	if (fp) {
+		if (fread(tbl, 256*16, 1, fp) != 1)
+			memset(tbl, 0, 256*16);
+		fclose(fp);
 	}
+
 	return tbl;
 }
 
-- 
2.53.0

