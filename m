Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404442;
	b=2TWQAwAOz4MK9rAT0jJTt0GXFEA0f4TcGr6O0YJoq/LwO7eFk4RGqAbxM204StHY1zBW
	 OPikwoXEdOpxcWl0i3IUliJhVuBgxsE/jg9Iw5ND++RtsPoPyKF6YLWTi6EW0vUKOc1mA
	 1Bbyo8hlRkJDoInPHIVTHDNNrx9/DxIVwSa/X49JKn8Cx8bzCjUkHI3jHx5Hav3m3vrR9
	 SMrTOmH9Thl8zwWVIgo8Gk9eTZvDC7eH9j2pts9finrgBaoAHpEdSvrv1FsWmnbQDZyYo
	 BMEngA53DZFBBYxpfL/798jHzOExTc7IpX21oHCAHW9wggTPYo1hmG9mE7Gr4R816/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=c0YQPak8X4bhI8g6Xa5BwzO0REnbKh+fZ5gsIJjIDJY=;
	b=DIBk1FIzn+oplIkRGn13N8ygHgfqpCqJNApjwkTskrUSjX7AsQfVbsev64jvf6K7USzl
	 mMZJsrzHwuDcP/+V9Bn2eJ43cbs6TvT7iYh8QaG76QaY6R1GfMht4O1VG5uuSyu1vnMey
	 O7s02pDKMODrfT7uww6wdGBoPQWQPViI8gd02UaoKJN9z1vCJZSTJOhBhEceoMPOggiFD
	 PXgqTSdInKN5+H4TnIyMNE9gmwhOqcKqbrhVApQAiGmBM7892ki1E1CmBKK3qUIJJTEBR
	 DMukqJojp64XfwRaqo4/k+J5RHOpc+h0fmpLz7u1OHUe66NR96s/zKfzhhQMlfNu49w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PnLI52Fl;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC148606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 20:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC148606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PnLI52Fl
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38abd922fc3so7240950eec.0
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 12:47:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798404441; x=1799009241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0YQPak8X4bhI8g6Xa5BwzO0REnbKh+fZ5gsIJjIDJY=;
        b=PnLI52FlpFG5ZXv70oHK7vBTylXlpHtKPXD6eWSCFhickAHfhgqbWe1ScVjSNwoqKZ
         iZtf8NppclMk8/0vG3mbup25DR5ErIvrGUs0uPiAukGk+XuizJD30C5S332E1IkKmKMZ
         dQ/g8Y5avM+sblEtegDM9tdkxJnYOaiNVA14Z84rNTwQDdiW4n4fssHOhHlFWYdNdDL8
         NE296nuZcyX6Y8Gz1ytO6veYITBG0oSacYPnTECOrt8uuN8Z+hFBsor35RUQ2ccLY9Ti
         E0Zl5ghbAm39HhAsBOPMe+2OIHSbnB7n4VYuu8PggNSkdgaVNnM05bjCSBo5bmfUpvHy
         XHKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798404441; x=1799009241;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0YQPak8X4bhI8g6Xa5BwzO0REnbKh+fZ5gsIJjIDJY=;
        b=RdBfMcErZn+ch6Phu+O1yYZAWzKtGZvjHt8L5lSt8v6k2UA2v5hpVuhs+qGaCGVZ4W
         MdcHCV3FmdNoeYRv6f24ofJfnYdOavzLXVgVJ5F4ZARRfApox+FKEkMNS2MMgpmLqKKl
         SNad/srsAq4MY4l6bDNt6mOZkTjjK5kZZfChe0cTgLXiWsOQME7CWIh70kAtoM9AoZ9O
         VlpsUMZRcqAU1DXYXPPMb7JnuIsrxqDVwmf/Fix2Cnd6ZMLMqt2LqzGTIIv2vovXLkb+
         Q8hOezZR7j9+ttagNGf1ov2AMZIK/NLshaeBF/+FbQfz5jSWorYfYcREQZ+dIgt3Ktj4
         2oFA==
X-Gm-Message-State: AB4q+uG0FFuTkxy7NQZDYPdvNGjJ498MQ6DPL493zSS1LIPaDRLXqyG6
	nzBucVQkIYZ0mWY43fnJjQzsGrSdT25HFUW7+qDAQtvtKJSFEsd2OwrhlmBr1bkLSTU=
X-Gm-Gg: AZFdTZdASoLZGnzZbItftCrkcw/QRJgT1UXkM2HVyQ8g0dagtNzCVRqwSau7jia6lBf
	MWPamR9dW5FabhcdFUuBBBGgPzBMLSN4T9uGurf1+dhTSbc5X++bTms1HNkbm+gK/PTkHsSDgg5
	Huv48QWk8J90XCJyABw6rjbu5rZutQVMgrRkKeN9M3/9cnR+PtcbNmLZ9EeL/GRu0A8AQEdLFVf
	NRyR4Ixvd2P6nCy57+oZz4JgClbSgEnAcpCWM0vKTa9OoMFvdWG/aE3Ie6c15haOiMwCX6yBX3c
	+CiJzIbbegnLzxQqmSoW3Ec0ctyUOQ6Ht3NyeTGQf/7whpfAhmvWG/nT79z9pf5Rq825tIzxWIL
	QGDLQxf3XQiKqmIrNytr1p9cLuPnimMoLyQM/r4ZGvFN4yisZfMp9OODhnMiG23thKuctrDcVoL
	LCQ0NJ2HGJEFE9nHukIGdHBWAwpRIIfoEeKvMw+Cth9/jSBg1jdBiL0dUjF84iel5YF/f8usnFG
	Sl33NqzA2pft1J2w5hHnSlu7pe1r5ZOvzRz8B46SaB8aWCSpxOwUlmgCXqfJHbXKEPjoFSCuCt3
	hv2EGUAaT/Oq52kxM0E+t2Y1IUgbLC709T1T7KnIG8utnnAMPNItyVI/UxbziGzVsiSI2K1iyI3
	YWwAQCRlKtDpwBFWWNaGOtkX5bmvIE55ltOSCanyzRPYJ3Y8CfwvUFvxfg/IL8KJd1Cy7hCdI/Y
	7MURNlzlN4eSg3KUuDX5dRH32evE9n4S7pKWLsBns=
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id 5a478bee46e88-38b27845c59mr25250915eec.10.1798404440844;
        Sun, 27 Dec 2026 12:47:20 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm23236509eec.26.2026.12.27.12.47.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:47:20 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	jjc@jclark.com,
	julia.lawall@inria.fr,
	lkp@intel.com
Subject: [PATCH net] ptp: annotate the EXTTS pin configuration lock contract
Date: Sun, 27 Dec 2026 12:47:17 -0800
Message-ID: <20261227-ptp-extts-lock-annotation-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ptp_extts_enable() asserts that pincfg_mux is held, but its declaration
does not tell compiler context analysis that callers must hold the
mutex. The kernel test robot flagged the mismatch with Coccinelle.

Annotate ptp_extts_enable() and propagate the same requirement through
ptp_disable_pinfunc() and ptp_set_pinfunc(). The sysfs and ioctl entry
points and event teardown already hold the lock. Keep the lockdep
assertion and leave runtime locking unchanged.

Clang 23 context analysis accepts the existing callers and rejects
compile-only controls that omit the lock in sysfs, ioctl and teardown.
Coding-assistant support was used to trace the lock contract, test the
annotations and draft the changelog.

Fixes: 23f8efe639dd ("ptp: shut down enabled unassigned EXTTS channels on unregister")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/20261227172245.sc1M5gsN-lkp@intel.com/
Reported-by: Julia Lawall <julia.lawall@inria.fr>
Link: https://lore.kernel.org/r/276f2d4-ee8f-83ab-b10-b568535c48a@inria.fr/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_chardev.c | 1 +
 drivers/ptp/ptp_private.h | 7 +++----
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/ptp/ptp_chardev.c b/drivers/ptp/ptp_chardev.c
index ce344d9..e72ef7c 100644
--- a/drivers/ptp/ptp_chardev.c
+++ b/drivers/ptp/ptp_chardev.c
@@ -37,6 +37,7 @@ int ptp_extts_enable(struct ptp_clock *ptp, struct ptp_clock_request *req,
 
 static int ptp_disable_pinfunc(struct ptp_clock *ptp,
 			       enum ptp_pin_function func, unsigned int chan)
+	__must_hold(&ptp->pincfg_mux)
 {
 	struct ptp_clock_info *ops = ptp->info;
 	struct ptp_clock_request rq;
diff --git a/drivers/ptp/ptp_private.h b/drivers/ptp/ptp_private.h
index 0ad8b53..38da8c1 100644
--- a/drivers/ptp/ptp_private.h
+++ b/drivers/ptp/ptp_private.h
@@ -149,13 +149,12 @@ extern const struct class ptp_class;
 
 void ptp_disable_all_events(struct ptp_clock *ptp);
 
-/* Caller must hold pincfg_mux. */
 int ptp_extts_enable(struct ptp_clock *ptp, struct ptp_clock_request *req,
-		     bool enable);
+		     bool enable) __must_hold(&ptp->pincfg_mux);
 
-/* caller must hold pincfg_mux */
 int ptp_set_pinfunc(struct ptp_clock *ptp, unsigned int pin,
-		    enum ptp_pin_function func, unsigned int chan);
+		    enum ptp_pin_function func, unsigned int chan)
+	__must_hold(&ptp->pincfg_mux);
 
 long ptp_ioctl(struct posix_clock_context *pccontext, unsigned int cmd,
 	       unsigned long arg);

base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
