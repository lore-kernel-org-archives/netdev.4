Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537845;
	b=zYRuO4xL0mkiyAYG7PqWf45Ezyi/W934BLMEB4chbAsxAD1zrq6H7PHWQFvDYcT2jGQ5
	 a8oGiLDHIwaArtNHb1NhmsUEBqStkW7vNsyqI5BdQs0Ay63iKVSttgsFsGz/fZuPele0a
	 /P2wZ3pAtni0+4fMKsfyDo0zP2+yZNlzpF5317KQlMXPh6+Q5kkOCSdI4pISdU7zI0Xc2
	 kWB26FUCOcHkQcgcvoRf/SLw2DRMfpY5Q+5E2qb5f1KtFseOqfmJKBbQlQb72fldIbTxP
	 iT2cNUa8xsK8ZZ5qyt6RH+FuapXYBCEmOUerPVl5YL+Ar63fbOTAtkiVERXmKxyYwjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537845;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=GBcgFhx+8WqTDy4t8u3/AOZMkmWQwhHpI1H9g6fTCDk=;
	b=NYfKjAAejGVHFNz+ND185l6tE6dMSHi1IfDgmLzVbQRJnJBllhEIhA+0ZAqcGcLtlOEU
	 IZJKgzUPP1W36nuSuKKuwmS5CK+4F7DhOAQcoqIQYLz37e04cHuMWthwwsL8sY+1ZB2a4
	 dfRq8WhKGJuMY/iojnvLz7/Jkn+vE2Agxf9Ov7Ny8TDAqeoEw9iVXhNckPVyZIbyRAveX
	 pFQ5hU02x8Aj45SuMQm06LPvezikkBi9iBVGOEbdMrxgZC1rZVeKvD0dOz/bKDkb6qIXy
	 2njILVFkbGKfwZZWqrn9xFLriE8Q6wfrwDEP2HWxMLqnNB6g3E4H7kdG+3BYXoCa38w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DayN5c3Z;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644E8606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 09:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DayN5c3Z
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so2454057a12.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:50:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537845; x=1799142645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GBcgFhx+8WqTDy4t8u3/AOZMkmWQwhHpI1H9g6fTCDk=;
        b=rLCJVqznggO2PbfhzPHGyFaYq7YhFeQ+9uOYAbagFOekKo5X86QvvhnjUM/K5PO9x3
         U2cobX5hyScJkj3w23uXf2g/5Q1kK6WmNuMnYYhkYWo8XKRPvEBtqprRi4r6oS2exQWj
         vuYFaMb4KmS9znb0u3GfSqspOWZkAmLZ8g6gPx17g8i2HZ+AqwdjX2HEHs9nrXvyjk7U
         gvMp507VNBhAPTGspId2bwWQmlKUxrAodztXfJCfsWr7vbjryF6DT+CeyIYUC84rq4YH
         BlGhndqneLBuUNZSUEn6w2XjChtbJ0I18zDgZOURk0gMsNEhrmrM6sUtfexWDdL8FRgt
         2BgA==
X-Forwarded-Encrypted: i=1; AL+hErFWZeZa8tBqzUf1YayuYtiGgnfxx+cKoPLTgqOfYpIK1eA4klObY4XYSN9oH0wDbNckIlt+RsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj/PYwmFEZ+KuVDG0zYmoe/ii+dLI3dDrHr5ukr15kANvRQUn4
	mZxRkakRUB94Kl5rp1Ugvxeqa8Qml8I6LY8OTgN2+0cN6ZxK+fc/o5BejcMQIYQcsq8JLbRc0+h
	vctLHrXEMR9ElH9+gToIfWcWFbfeC4mvSA/Qt/yqMpCKvhTc6kf0AOVVbUNCA17QQTZnBNEETe9
	NLysPAY/FOR6A1DX2RTB+V5RVOzgtoTGWarTc4WTjuZPZ95x9Ohh+w02F39HIEUA/ZucY0tKXXS
	z2KJFZY0QM=
X-Gm-Gg: AZFdTZc56WxABXYtQQwSTrKV2ao7pglJPP4NzOjutfHpDhfZ2equ965okOlQqf7dY9T
	8zg/L5FgoQ8aRfyeWwNwrCvrelpHd36PfwHtUKeEE/LWeu2eB0rhDixFLu8NmMpP+tw1v1x1g/C
	f3hYOLhyLK38QV+fxUv2ferB564H+lL42FHNDIVHwSR3wDrOP8qLj9rEpBCZSB82SAYJY4iiYpD
	76H6m/lpAPjKcOGTzJB/Tj8nV8aqxHaJSMZr5S24erXwyc2uQxSBomeOD7t+Tu7H1qTH5RqQWCR
	ytTdgKsvzZcXHcKVVVEJdV7bKvohnYZKuPXndI6Tw0QOpBdotgrXTSAWMPlqnpyOnsJ9q984Smb
	gvkcBNWEWQ601O/sPGSCkKvSjw/wcd2vhVZIGF0pXBr7phzA/nhxsCCb7uD6XAQKIpo1zxYyu/Z
	NGaolBrvgFt9a0i5mqRocEPBfXO97finnbkHkPLdYFv91hzQ==
X-Received: by 2002:a17:90b:3b4b:b0:3bb:6edc:fdb4 with SMTP id 98e67ed59e1d1-3bbbaf8e837mr17307935a91.2.1798537844528;
        Tue, 29 Dec 2026 01:50:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bcac3f49absm2028222a91.0.2026.12.29.01.50.44
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:50:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38d15a426ccso5384641eec.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798537843; x=1799142643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GBcgFhx+8WqTDy4t8u3/AOZMkmWQwhHpI1H9g6fTCDk=;
        b=DayN5c3ZuXtsvPKAVHltYfNz4QH0HZtFU+PpO9MJJOUqmjzJT8fZviaiFMf/ZnxcxP
         ae1vAvtopx5CvopP/gIkkE+vduDvvlwxLxG+miXW8EZvNSLyi16ei6qOYv4TwxiBwjNq
         Hoc8Ku303d7DM/MlsNOaK74p6KygvktKKpWEE=
X-Forwarded-Encrypted: i=1; AL+hErF5wmi3A9S3XvbjDiR1LEXGtiT7ApdMJ7ijYuXWQFoirOLRmD5YuH7rTdwWjwnyQk2Hs60p3ac=@vger.kernel.org
X-Received: by 2002:a05:693c:2d8a:b0:389:cc57:b225 with SMTP id 5a478bee46e88-38d7240d5fbmr412741eec.10.1798537843055;
        Tue, 29 Dec 2026 01:50:43 -0800 (PST)
X-Received: by 2002:a05:693c:2d8a:b0:389:cc57:b225 with SMTP id 5a478bee46e88-38d7240d5fbmr412702eec.10.1798537842363;
        Tue, 29 Dec 2026 01:50:42 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm44806292eec.14.2026.12.29.01.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:50:41 -0800 (PST)
From: Pavan Chebbi <pavan.chebbi@broadcom.com>
To: michael.chan@broadcom.com,
	kuba@kernel.org
Cc: andrew+netdev@lunn.ch,
	andrew.gospodarek@broadcom.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	Pavan Chebbi <pavan.chebbi@broadcom.com>
Subject: [PATCH net v5 4/4] bnxt_en: Restart DIM after cancelling its work
Date: Tue, 29 Dec 2026 15:23:15 +0530
Message-ID: <20261229095315.2367916-5-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261229095315.2367916-1-pavan.chebbi@broadcom.com>
References: <20261229095315.2367916-1-pavan.chebbi@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

net_dim() sets DIM_APPLY_NEW_PROFILE before it queues the DIM work, and
does nothing while in that state. Only bnxt_dim_work() leaves it, by
setting DIM_START_MEASURE once it has applied the new profile.

bnxt_cancel_dim() and bnxt_queue_stop() cancel that work.
cancel_work_sync() waits for a work that has started, but drops one that
is only queued, so the state can stay at DIM_APPLY_NEW_PROFILE with
nothing left to clear it. Neither bnxt_queue_start() nor
bnxt_enable_napi() touches dim.state, and the ring keeps its NAPI
structures, which bnxt_free_mem() frees only when irq_re_init is set.
Adaptive RX moderation then stays frozen on that ring. A queue restart
leaves it frozen until the device is closed, and a close that keeps the
interrupts, as ethtool -G, a DCB change or a MAC address change does,
leaves it frozen across the reopen.

Set the state back once the work can no longer run. In
bnxt_cancel_dim() the VNIC is already freed and synchronize_net() has
run, so NAPI no longer calls net_dim(), and in bnxt_queue_stop() NAPI is
disabled by then.

A dropped work also leaves profile_ix ahead of the coalescing settings
the ring is using. The ring catches up the next time DIM moves to a new
profile and bnxt_dim_work() programs it.

Fixes: 40452969a506 ("bnxt_en: Fix DIM shutdown")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index b3cbeb308006..0e8cf05a3922 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -7658,6 +7658,7 @@ static void bnxt_cancel_dim(struct bnxt *bp)
 		struct bnxt_napi *bnapi = rxr->bnapi;
 
 		cancel_work_sync(&bnapi->cp_ring.dim.work);
+		bnapi->cp_ring.dim.state = DIM_START_MEASURE;
 	}
 }
 
@@ -17083,6 +17084,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	 * scheduled the DIM work after the first cancel.
 	 */
 	cancel_work_sync(&cpr->dim.work);
+	cpr->dim.state = DIM_START_MEASURE;
 
 	if (bp->tph_mode) {
 		/* With the NAPI disabled, nothing else uses the TX rings
-- 
2.52.0

