Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401527;
	b=3X7sAgA0cozwUpdPW02ydP1StJn8M0TkHe7PMkSp/dpSZ9muSt4k2L94ljdivr1Et33j
	 6LnkNN1fNvP1eOGcqh+E7OAnS2jghLTZZtTnP1WMNXH5D3yWqltA1MXWiXlOOLKXhZ8pZ
	 Zsbaw5oc6fx2HlmwfsPfKwnt5mTn1OT67+wn7RPxclIjAtq2fgypXu3E92uKgTF+UOTs9
	 y4up6Oufh5EQJjK2XGWYbRLjWDidzvKvlCmV4iF1FwG4af9Hxsg7SIRnA1ewljPQG92N6
	 ANJ24daPSPKRlrdYpdLUXW8lplYNQdbCoR2OF62LbJO0/TJ0NlO+qTxAYJ0AMm85O2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rj90w7Nea71U42g+S6PKDJhwWQiQMDwxE2TWfeIACHw=;
	b=z8KUa8M0G/GnJ3CA5GRNX98KDji00F4ctVo81FF9ZiMutNxSGusmcyatIpD6QwDjGgG1
	 IgWo+SpefB6ZZ0/tCY3hHa/oaRT5a1tCXg2/occamTWx+Oj8xDAwhDMTRE6girupXmd6v
	 Q9lkpDrnnlVOkbklXuM3XaaFVov9pHeXWohH4JcAqiEVcmmloFfBPZ3n+6ePqEmKvs7oK
	 oWrPrKcXc5ECSlw703QHLIWNa2Z7wEnkKv/LogDCgYoU7SEi4EipgwDA70myOWNVHynDH
	 SQ8pDq88wHfaxzz4XxzsJn9iTnyIErmvnrjr/XUadAZeF+r7zq6BEapEJmUm4zB/Wvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H2cUGkuU;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1177606A32F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 06:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1177606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H2cUGkuU
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so733568b3a.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 22:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797401526; x=1798006326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rj90w7Nea71U42g+S6PKDJhwWQiQMDwxE2TWfeIACHw=;
        b=H2cUGkuUUhgQCfU5c63lV4NbHUZbtGpGHKeZ7rJoU8N1MHg+ew6YTJzkzrORoC+3HJ
         Wp2bD4XEIVJ/HOgmlZ/nmRXW0S++rA8NqeccKFq4Mku6TxkyUfrA+tYoMdPfnCUO3J0c
         dwr0iR6eL1XZ4BWEBiXgm3cXGnrv22pmmAsg9RcAhoEHTpPRIRlvpQoUgKNK1vbXxHwH
         RuFV2dS5/5XiHxqI7zE68OpY3NDoR+3VO4EezTdYHm1pSVah2572I6pSFWG9G2iB2s2R
         s+ioEeQd0MMhAINGAIUOmMITXN5kaDCEtGyOjbnZ1gsTb+y7rttiTAbRvERJOXrjDo7P
         Y1PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401526; x=1798006326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rj90w7Nea71U42g+S6PKDJhwWQiQMDwxE2TWfeIACHw=;
        b=swXGXrKWqd9vI9IBxMMK2N3AWEwlwQZ/gPiIlQRZ0XkrIh+DwUdrQEI5/uTIahJYIB
         V2ziiyAF83bo4UMgudsSxl3qe5i8zF6Z08pNl/pMbXZ7ZTaMQTzCjk4goX9zryjbGcof
         8C/6W7ZFy/YR32wa1EN6U0cbxHvLlk0tg25wKI8Fe9NSiI+j5QStd4aiy+gyFmURfQHG
         cEqJNyw0V7ABQy2TX8Buu+Ct4YsXYMtFoilpuOEiQWVvWb6hBZvaqz4WD7gGyzd/Qnuv
         VEO5Wvy+/VhB/AamJcoub+Gc8GWvQKSaxxm9SKtwCHaKWg95as9RAwKVbif/xF74fooa
         lIHg==
X-Gm-Message-State: AB4q+uF1H1g6xBLCtwWKMY6aDtRe9RR/9oBzDmS/xtc5tTBJHila8Mgh
	Ic9FNXhsyfX4AjFndWUNuXeiELsL/MU/jLEhkvUaOYCusGNEadAXTmwXqvDi4nagA78iUAerDHq
	ekwUFH3U=
X-Gm-Gg: AZFdTZeKYZ/1w9O6rVd51XI7Lf46Vmb7UL/E3oR/Q9zIU0Bj6+0f38VRcy5WzcncFRj
	wxFgOWTMntpWAezB07fVp6CPHpAneCKBu/sJep2hBfo73hSEpncJ1Z0/nNrdIHEy+v3l7XCqzAx
	5UvjFu21tLPZ9ASNLYV4d/X+vTEPlzRrK1Xa+EePwS1zYM9+AEFj3Ji7DsUddkiPAPs3ck6LRnH
	tTkY1Q8KXcmc23eHw0bDUAKGTEYjjxJ1QCo/FEhtZ7ODo0Xc/ZQJonVoyWkvm4NgJ9kuX4SZSIt
	4LQHfUTHsb7dTu64MfWCoflM2UBgpaaVKHYxbbPth4Zzxuu7jpKkwhBPf1M3DRK5/lMXWpb8HIO
	RVxwonCWj6bEplwjCrKey5Cx4fslQmfWPZFOkJ11K/Iww8acsgbPvHkh8R/4EtiDw7NG8wUZnuN
	Xy7hZdST1btsy6UxlMob+XwdjkM5lMa7SUtSS89ghP8FRhPp2ixVt5/zUb73skISXGAWc73r+H+
	Fj3qKXuVTqDzg5wecz/OVnjm0Ca1Ivr0a4kKoyMlXCSdHosoJgEB/WBxSpSYvcDyhoye/uLp0mn
	mixTrDkkkZq/fmSeZU0wIJftDLft8WngOeSyK58ivBQ8hzFawmNOZWzAKzLUhTVJaHpMPCJ/4z9
	VFp/2mwCT9UuA16HyS53QRExOs0k6XuM8bL0=
X-Received: by 2002:a05:6a00:9088:b0:8e1:21a1:75b1 with SMTP id d2e1a72fcca58-8f08db972e0mr1038540b3a.45.1797401525982;
        Tue, 15 Dec 2026 22:12:05 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm3950754b3a.25.2026.12.15.22.12.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:05 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2-next 01/17] rtacct: use the common generic_proc_open
Date: Tue, 15 Dec 2026 22:04:14 -0800
Message-ID: <20261216061203.430016-2-stephen@networkplumber.org>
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

rtacct has a private generic_proc_open() that differs from the one in
lib/utils.c only in returning a descriptor, and it shadows the
prototype in utils.h.  Its one caller reads a fixed size table, which
fread() does directly.

Drop the copy and use the common function.  A short read now leaves
the table zeroed, as a missing file already did.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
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

