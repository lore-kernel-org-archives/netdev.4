Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668432;
	b=F/ZfixG3RDuGblKi4ekf+UluLergmoOwKk73Xrzc9vLov+c1x3q/i5mF4JORQDv66h/z
	 nHzT+C6qZag11S+rYW7KNp52xxTF7NJUSw95qsmmkuZ0pGSWz+P4vEIPAszP68UBYjDY5
	 Snp2YSaqkwX98EIWIFMHYfqFczclPccdX+P7mtsuW6i62rHumWwyIBPsjsp41ybP6C46H
	 m/stKIJNPvMrCE7Z7Ffl913T2T7ssNE4SdNJyNmI3Jf6Y+SWKe2dFQLpCIipa9FRzyzA9
	 kBXynoAuMGqoFAEANLfbrucCxSq90F7z/Lgs92ZKoIJO2RtluqQcUXHyi53geblvDZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ueHmD94vldVBGFhH6UUzfvYsaqMftOxaFbH5GacN69o=;
	b=OlW9aSf/5qaySqZmYtSXvBZW6CKn7FqpXs8viEO/cEoIo7qOlZniwXXTK277ON/Vg4iK
	 UGzg0FAYk9obtgI+Syxh032iB6cFkZT8X32ozOMn99Px2bBmSRYq35ldD8ZqQJNT9H5ay
	 1srF2OZUakJJ5OW8R0qLPjwNMCvZRSWTHxf8uYZNx6fV55XHwhDyz9+swb1TQh36pf1XK
	 WKFnYVNEoYWffAYcXVMKevECguV/IhaAHcJIWrCu5xlWS5RoLqxKXtuenrG6U9EIXyS84
	 2KkWG9n2u14zndixh0V6NDDia/u8aKSmeXNP54WsAm/gy5IuSs1dFG9xQIYqoq5QHfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nj7EZTy+;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029B0606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029B0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nj7EZTy+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso4805eec.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 00:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668431; x=1798273231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ueHmD94vldVBGFhH6UUzfvYsaqMftOxaFbH5GacN69o=;
        b=Nj7EZTy+p3tuDK7ix2/v4j05lRBkWXNHUaqP4+NCJpzOAtbzVI0i1YC90dSCS+3EwR
         T9qLN2E8Hn7qiT1rYmEtvGLyWioi962F50b/c+xErkb0pWtscRcD9krmqhneRQoJWV6h
         zcEPOvAiZISe6nBiLQgNrddemN3woGLATxpHt0eX9CZzsAGNr3XVHrp0lntt6O1Vb4hO
         HB0BDRROR/3eiBu4d2Zq2aKhMOvF+Mx1OKuirmzaTbzFHBgQE9urN3b63eiVlQU8qr1P
         AtnoH3Fh5I5HKwTmROq494XHrQ62lZ9egi9u5RZ1s7cAcintjmbfrkAo6Z/niLBaQWfM
         0AFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668431; x=1798273231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ueHmD94vldVBGFhH6UUzfvYsaqMftOxaFbH5GacN69o=;
        b=ZNTxuYjr0RroxsqBfH0e68U2y16nP0Qrvt00vI4zVx0OnWwffTriw92qe8L+pgkHTE
         p4YM94aVtnWP8SWqDk0InEz6E3f2qTZLYGI3i55qF9LSbeus7T24RuOw54FPj/GdrvMN
         WIMMwUCEEyU/bquPgYYJ1IjEkgBhwf2G+c7olwA+ZUj6cqtxaA70WtzDQrQg2I1f4UV3
         gL63UNLvom7siB1oZPAJTP252Diwv1E5A8PPcF42/8dpM1jN7Z9aNPYIGvVO/17zmAbE
         nQB/zVOAa+AWLGZP+nmEWBpNijcc00uQ4myN5DNsgSAsOPU/8GxSlK5Genm/qigN8qle
         JspQ==
X-Gm-Message-State: AB4q+uGK0DrF64P2CkSQttYKAYVKAgEo9CQnz9QpFKcxsJl83p+MD4QV
	pt6xyRE47+nu7tahJz5Q+edRsG4SoR/PiDkIsGGUHViGNhOhDlABpPFi7aGZBM5AIPE=
X-Gm-Gg: AZFdTZeKolz9k6J8bHvhqs39kE7puTgKXbfWwoYeIlA4Bq7297qNwng4ptgk54ze6wG
	DG4UDh/9UDA9HwMhRlgwgIRFCs6EjcKY/SbZFhFrdwrJpwvkVUSgzzeK7q40EDih9QrVpkQo/Dy
	Lc2Q1IUbmLOlWumk7Hl0qNDHnQafCLVV04tORg32aLAAP6IeR+JGAwjXpRePDie7KkT+XYzSp+2
	oqenEdsfLa4yRWU/4MkblrNKDG2Quh4pB3oCT0ceHpfmoFuKlZN8vmSC/2gpYdJgfreqkONnuyw
	nP3etVNu3b9F62ol+OKjEw1diUyPmCbL42ouc+UJjpeXg26awrUvqtDmDh/YQDRbFxy1M1KPbQ/
	Dm+aO9ciwCtu9SS+r3FZVEgY0y9gjj5hmjPylVmozvS6FwlUIZ2pYRyDkfo87OylN6NvIKLkjCu
	+gyhmWhYBQ6oeGL10fGfivhp5zhOD7gELazvfnBBTe1TM3pjR+gEhboLGRchH8WJLDB8fOVVkgS
	ZnJym/wm5iWRvfCPHVOWJl/YPZu+Lx6sHxo4QGLviXEDaDx8S3FdYuJA0SmTrlO+tSGI+w48Ffk
	Cx3cYTUnvcvsUVxAdScF3yoz5kxpbSYL2/6W/vVK3iFB8I7J5Q+Wp5YV8Ne3jru0lQiG02hYSt2
	Mbws4/NDHGEOQqY4KaQHhaCQMTBZlLOomlIpbDvY0Ntl8A+KnL+dgdH3qp8MeE9l9MbWwdi3zfb
	j37O5kn6+C/sITt0I24fjHCBor9MLRjp7UP82cCWY=
X-Received: by 2002:a05:7300:1495:b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-38a9a5111abmr1556460eec.23.1797668430970;
        Sat, 19 Dec 2026 00:20:30 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30051csm3842760eec.5.2026.12.19.00.20.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 00:20:30 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	rmk+kernel@armlinux.org.uk,
	vadim.fedorenko@linux.dev,
	vladimir.oltean@nxp.com
Subject: [PATCH net v7 RESEND 2/2] ptp: shut down enabled unassigned EXTTS channels on unregister
Date: Sat, 19 Dec 2026 00:20:26 -0800
Message-ID: <timecard-ptp-core-v7-resend-2-6bad78c9-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
References: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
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

EXTTS requests can enable a channel without an assigned pin. The
unregister path only disables assigned EXTTS pins, so an enabled
unassigned channel can remain armed when resources are released.

Track successful ioctl and sysfs enables under pincfg_mux. Clear the
bit on successful disable, including when changing a pin assignment.
On unregister keep the existing assigned-pin cleanup and send one
disable for each tracked channel, before disabling PPS. Do not send
requests to unassigned channels that were never enabled. This avoids
calling drivers that can change the pin mux on an EXTTS disable.

The calls still follow POSIX clock unregister and precede PPS source
release. This patch does not change any driver or any pin assignment.

Developed with coding-assistant support using the v5 and v6 review.

Fixes: a60fc3294a37 ("ptp: rework ptp_clock_unregister() to disable events")
Link: https://lore.kernel.org/r/179579937848.3135.14198689317939903929@kernel.org
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_chardev.c | 53 +++++++++++++++++++++++++++++++--------
 drivers/ptp/ptp_clock.c   | 11 ++++++++
 drivers/ptp/ptp_private.h |  7 +++++-
 drivers/ptp/ptp_sysfs.c   |  2 +-
 4 files changed, 61 insertions(+), 12 deletions(-)

diff --git a/drivers/ptp/ptp_chardev.c b/drivers/ptp/ptp_chardev.c
index f63b45f5ee6a..b2e198c65e7e 100644
--- a/drivers/ptp/ptp_chardev.c
+++ b/drivers/ptp/ptp_chardev.c
@@ -17,9 +17,28 @@
 
 #include "ptp_private.h"
 
-static int ptp_disable_pinfunc(struct ptp_clock_info *ops,
+int ptp_extts_enable(struct ptp_clock *ptp, struct ptp_clock_request *req,
+		     bool enable)
+{
+	struct ptp_clock_info *info = ptp->info;
+	unsigned int chan = req->extts.index;
+	int err;
+
+	lockdep_assert_held(&ptp->pincfg_mux);
+	if (info->n_ext_ts <= 0 || chan >= info->n_ext_ts)
+		return -EINVAL;
+
+	err = info->enable(info, req, enable);
+	if (!err)
+		__assign_bit(chan, ptp->extts_enabled, enable);
+
+	return err;
+}
+
+static int ptp_disable_pinfunc(struct ptp_clock *ptp,
 			       enum ptp_pin_function func, unsigned int chan)
 {
+	struct ptp_clock_info *ops = ptp->info;
 	struct ptp_clock_request rq;
 	int err = 0;
 
@@ -31,7 +50,7 @@ static int ptp_disable_pinfunc(struct ptp_clock_info *ops,
 	case PTP_PF_EXTTS:
 		rq.type = PTP_CLK_REQ_EXTTS;
 		rq.extts.index = chan;
-		err = ops->enable(ops, &rq, 0);
+		err = ptp_extts_enable(ptp, &rq, false);
 		break;
 	case PTP_PF_PEROUT:
 		rq.type = PTP_CLK_REQ_PEROUT;
@@ -50,14 +69,28 @@ static int ptp_disable_pinfunc(struct ptp_clock_info *ops,
 void ptp_disable_all_events(struct ptp_clock *ptp)
 {
 	struct ptp_clock_info *info = ptp->info;
+	struct ptp_clock_request req = { .type = PTP_CLK_REQ_EXTTS };
+	unsigned long chan;
 	unsigned int i;
 
 	mutex_lock(&ptp->pincfg_mux);
-	/* Disable any pins that may raise EXTTS events */
-	for (i = 0; i < info->n_pins; i++)
-		if (info->pin_config[i].func == PTP_PF_EXTTS)
-			ptp_disable_pinfunc(info, info->pin_config[i].func,
-					    info->pin_config[i].chan);
+	/* Retain existing cleanup for assigned pins not tracked below. */
+	for (i = 0; i < info->n_pins; i++) {
+		const struct ptp_pin_desc *pin = &info->pin_config[i];
+
+		if (pin->func == PTP_PF_EXTTS && info->n_ext_ts > 0 &&
+		    pin->chan < info->n_ext_ts &&
+		    !test_bit(pin->chan, ptp->extts_enabled))
+			ptp_disable_pinfunc(ptp, pin->func, pin->chan);
+	}
+
+	/* A successful EXTTS request need not have an assigned pin. */
+	if (info->n_ext_ts > 0) {
+		for_each_set_bit(chan, ptp->extts_enabled, info->n_ext_ts) {
+			req.extts.index = chan;
+			info->enable(info, &req, 0);
+		}
+	}
 
 	/* Disable the PPS event if the driver has PPS support */
 	if (info->pps) {
@@ -115,7 +148,7 @@ int ptp_set_pinfunc(struct ptp_clock *ptp, unsigned int pin,
 	 * channel.
 	 */
 	if (pin1) {
-		ptp_disable_pinfunc(info, func, chan);
+		ptp_disable_pinfunc(ptp, func, chan);
 		pin1->func = PTP_PF_NONE;
 		pin1->chan = 0;
 	}
@@ -123,7 +156,7 @@ int ptp_set_pinfunc(struct ptp_clock *ptp, unsigned int pin,
 	/* Disable whatever function was previously assigned to the requested
 	 * pin.
 	 */
-	ptp_disable_pinfunc(info, pin2->func, pin2->chan);
+	ptp_disable_pinfunc(ptp, pin2->func, pin2->chan);
 	pin2->func = func;
 	pin2->chan = chan;
 
@@ -241,7 +274,7 @@ static long ptp_extts_request(struct ptp_clock *ptp, unsigned int cmd, void __us
 		return -EOPNOTSUPP;
 
 	scoped_cond_guard(mutex_intr, return -ERESTARTSYS, &ptp->pincfg_mux)
-		return ops->enable(ops, &req, req.extts.flags & PTP_ENABLE_FEATURE ? 1 : 0);
+		return ptp_extts_enable(ptp, &req, req.extts.flags & PTP_ENABLE_FEATURE);
 }
 
 static long ptp_perout_request(struct ptp_clock *ptp, unsigned int cmd, void __user *arg)
diff --git a/drivers/ptp/ptp_clock.c b/drivers/ptp/ptp_clock.c
index 47ffc773065a..10f8dccdea4f 100644
--- a/drivers/ptp/ptp_clock.c
+++ b/drivers/ptp/ptp_clock.c
@@ -219,6 +219,7 @@ static void ptp_clock_release(struct device *dev)
 
 	ptp_cleanup_pin_groups(ptp);
 	kfree(ptp->vclock_index);
+	bitmap_free(ptp->extts_enabled);
 	mutex_destroy(&ptp->pincfg_mux);
 	mutex_destroy(&ptp->n_vclocks_mux);
 	/* Delete first entry */
@@ -346,6 +347,14 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_info *info,
 		goto no_memory;
 	}
 
+	if (info->n_ext_ts > 0) {
+		ptp->extts_enabled = bitmap_zalloc(info->n_ext_ts, GFP_KERNEL);
+		if (!ptp->extts_enabled) {
+			err = -ENOMEM;
+			goto no_extts_bitmap;
+		}
+	}
+
 	err = xa_alloc(&ptp_clocks_map, &index, ptp, xa_limit_31b,
 		       GFP_KERNEL);
 	if (err)
@@ -492,6 +501,8 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_info *info,
 no_memory_queue:
 	xa_erase(&ptp_clocks_map, index);
 no_slot:
+	bitmap_free(ptp->extts_enabled);
+no_extts_bitmap:
 	kfree(ptp);
 no_memory:
 	return ERR_PTR(err);
diff --git a/drivers/ptp/ptp_private.h b/drivers/ptp/ptp_private.h
index 99e7eb241336..0ad8b53405af 100644
--- a/drivers/ptp/ptp_private.h
+++ b/drivers/ptp/ptp_private.h
@@ -51,7 +51,8 @@ struct ptp_clock {
 	long dialed_frequency; /* remembers the frequency adjustment */
 	struct list_head tsevqs; /* timestamp fifo list */
 	spinlock_t tsevqs_lock; /* protects tsevqs from concurrent access */
-	struct mutex pincfg_mux; /* protect concurrent info->pin_config access */
+	struct mutex pincfg_mux; /* protects pin configuration and enable state */
+	unsigned long *extts_enabled;
 	wait_queue_head_t tsev_wq;
 	int defunct; /* tells readers to go away when clock is being removed */
 	struct device_attribute *pin_dev_attr;
@@ -148,6 +149,10 @@ extern const struct class ptp_class;
 
 void ptp_disable_all_events(struct ptp_clock *ptp);
 
+/* Caller must hold pincfg_mux. */
+int ptp_extts_enable(struct ptp_clock *ptp, struct ptp_clock_request *req,
+		     bool enable);
+
 /* caller must hold pincfg_mux */
 int ptp_set_pinfunc(struct ptp_clock *ptp, unsigned int pin,
 		    enum ptp_pin_function func, unsigned int chan);
diff --git a/drivers/ptp/ptp_sysfs.c b/drivers/ptp/ptp_sysfs.c
index 90fdddc1e6a7..1583f8d75907 100644
--- a/drivers/ptp/ptp_sysfs.c
+++ b/drivers/ptp/ptp_sysfs.c
@@ -62,7 +62,7 @@ static ssize_t extts_enable_store(struct device *dev,
 
 	if (mutex_lock_interruptible(&ptp->pincfg_mux))
 		return -ERESTARTSYS;
-	err = ops->enable(ops, &req, enable ? 1 : 0);
+	err = ptp_extts_enable(ptp, &req, enable);
 	mutex_unlock(&ptp->pincfg_mux);
 	if (err)
 		goto out;
-- 
2.54.0 (Apple Git-157)

