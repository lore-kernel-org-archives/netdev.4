Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927414;
	b=Wh7nppxpX71FQd5tsmBaWJIlam38q05I/zcYEKunfksNcIFfyQcIRglStVDOe4vrI0AQ
	 l8KaovaaT9faiLkeIznucmdzy5BHdSRj1bwemCieYjrDKlq88VRMXJgy9FRy+2VlhEKba
	 SdJv79p0ndcUYSArTQ88pBrg6xbblT2x944c23i+NOOYLAM9f9cvh7VO+RSidkDTBHXl8
	 iCr5D9PZhAR68NcomGWKU4hVlUk06Zxd8wnJiEJMKHkUsUDdU64Yqq64Y9fqkBDbCKVry
	 EmPKU5Hg+oQW+iJaCgjAqoeyBFu0kaXhCofbKiFLmqCsEA1LkbCJJSfrNMmTSDZkWOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927414;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=XJx4J9N9gkqkhjvbpWrFUdEFxjHP7gVhLdz2bU4DOUQ=;
	b=yAjwiz/1aNQcJ7Zs9JwcE3O0z5YnN+nueyH1ExKGrPsrVE1JHNADuEQip+Tr9H/jLw6P
	 /sF9VihbmCznlWgJ+hjYX8246H3ULGf+XkuRXKEK0dAVLqLwoxECH+bb8lMaaZx69qSh3
	 eOOxPWfUn2epbam0eO5cWtgQtIBW0Pc/ydVdewSuaxWd/P/rZ9agNWV0IXxkkcFGnk2ee
	 Y59vcinyDe/LPSdGc9GCFoPqf8hSb2bvbh+Nyc2Nlrwr91XsAPOR0D717bOaObMiCO+RH
	 MjdWuwZ0zMO5A06LJkELV87IC29i+/h71n+bWUGuAkyD5dGWrNd3ejOa+6GxRC04zTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TgBRoweA;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60A360A3835
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60A360A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TgBRoweA
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so294522a91.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:16:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927411; x=1798532211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJx4J9N9gkqkhjvbpWrFUdEFxjHP7gVhLdz2bU4DOUQ=;
        b=lIUO8b+tt6TF05LsAZT16f7kV7Fpw8qqW3/mTiGlfr9g1lmMpVtjDYHeIzX7kMJWbF
         mMvCMOqETEgU/FrWglOxeSYrW1rR7foMSsPxVtLOkE6WOGdX8TepKM/huLn1jGlhUgBb
         l2w3TdBYu035p3VEruRzcmtAEV/WMAlNhcno1CV+t+4xSeUcZzQ9siD/jCWagtbWAKrL
         E0Bp9LxOGL5X1DvN4hzpD+8yUq+Zs2nme18RxHsATPw57RHLpZGXrjp133JT5vWS9Zqr
         uk5Xo4OeW4dCIC+yeKMyqIM1GkWszwVo6J5U52MPlhl470rjPiF63VsNEskH6jvYiGCc
         WX7g==
X-Forwarded-Encrypted: i=1; AL+hErGFkp+VnLjOuhroZZ/M5g1uU2BIuxm8gh9ZDqurj6OQqD9TOUTDTjbXSJ7eYUK6pcXPrxkirwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv2qhRUbuZCrhA9LwfE3k/J4LafEcoe0nC4gk1qByN5OmP4Rrp
	ucMrED4rtWPpTynQQsdhKyIsB0D6JNLSE5iGwOvLBBSjPk0WRXurmrmHf6xNWnWn5HMYuMR8r5P
	68KjcBGIynGVttZZ2sMi09e9jMETOe5TUhd+MkH5/rOUHVHLOkm0q98R2DZyKnFM9Yq1uwoQQGO
	bQafO74Jx+BgmShYRQGCyvtB+kDhrs3GzSHtUhpRBWAoxtqap0XQb8lVrVlwJ6CFOuVWmxDsO1W
	PBkx49DtfXjFQ==
X-Gm-Gg: AZFdTZeg9kZcYdJbrWFvJz5P/aCciLwbsjveoze2DRH6KYPodAbtmvHoKcjzYV0oQ+p
	hwsZFL7qSqMYMeTfbtrnpIiYNaEgdF2ieqPmjFUYYf+APiiligmE++TiRLx5KuqbfAUsYfpCvYE
	9/j1wkIz1A+BFu4f+5+h01pJlsfal9gO8MrWqoCwQAn5Cu/awrjzjG3JtOCGZC77lVU1ZaZGHyA
	SIg5zj6gJjwnr6A3aU3f/HVEfUvthk4gdzRsMWJmJFT5XoQfz29Nibrn1Yoy+/4+xgjN0EVMiq0
	CZHdzpK+Y9h7MVHv4nB2/+YMepn2YK9VvYTxV7sR2VU707jPGLcDy8sIYgsNqS3/OJGFDqO9+WD
	eYwb5lE2iRZuXN8G+MBgaenfAWcTHgAUpn9jAwMhvvoyiPP1tCFr4zhEbpjOdOqFP/ssRA2gDps
	hzNeU2VaZfjp+tgXhOhxwp5e4+r4UjWYngesUrB8trDZr1CaH+
X-Received: by 2002:a17:90b:3c12:b0:3b9:b910:aee4 with SMTP id 98e67ed59e1d1-3bbbaeb583bmr1032124a91.7.1797927410791;
        Tue, 22 Dec 2026 00:16:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9b75826ddsm2206787a91.1.2026.12.22.00.16.50
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:16:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aac41160eso1279656eec.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797927409; x=1798532209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJx4J9N9gkqkhjvbpWrFUdEFxjHP7gVhLdz2bU4DOUQ=;
        b=TgBRoweA8QFgzuRoy3fCG52OSYqmciYOeNqhdMgQsMho6xAKrV8EMfJdC2iTr1xRlk
         PuK5Sa94od/MhSnCKzJ/f7fm4xFILjsvg9ISGftb56GzLKQ5kquADxQkHbjSSSjR90YS
         FJbHE4SAO3sxCKvj2wlmjEcV3gq81dbpggays=
X-Forwarded-Encrypted: i=1; AL+hErEbbF/5d+dFDV0Xxic2MmHEhrVEnZIR5hpzLqkfaow/RlHlGK+GXzt1uuzxwlgHj+DwGRKmQPY=@vger.kernel.org
X-Received: by 2002:a05:7301:9f04:b0:389:d22b:8c52 with SMTP id 5a478bee46e88-38b1829d674mr1826272eec.13.1797927409159;
        Tue, 22 Dec 2026 00:16:49 -0800 (PST)
X-Received: by 2002:a05:7301:9f04:b0:389:d22b:8c52 with SMTP id 5a478bee46e88-38b1829d674mr1826227eec.13.1797927408482;
        Tue, 22 Dec 2026 00:16:48 -0800 (PST)
Received: from pc-hpe-top-git-sendmail-server.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm30022379eec.23.2026.12.22.00.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:16:48 -0800 (PST)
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
Subject: [PATCH net v3 4/4] bnxt_en: Restart DIM after cancelling its work
Date: Tue, 22 Dec 2026 13:49:21 +0530
Message-ID: <20261222081921.2190218-5-pavan.chebbi@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
References: <20261222081921.2190218-1-pavan.chebbi@broadcom.com>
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

A dropped work also leaves profile_ix one step ahead of the coalescing
settings the ring is using, as only bnxt_dim_work() programs them. DIM
applies the profile again the next time it moves the index.

Fixes: 40452969a506 ("bnxt_en: Fix DIM shutdown")
Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Signed-off-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 33622c924fa7..4139467d2ead 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -7674,6 +7674,7 @@ static void bnxt_cancel_dim(struct bnxt *bp)
 		struct bnxt_napi *bnapi = rxr->bnapi;
 
 		cancel_work_sync(&bnapi->cp_ring.dim.work);
+		bnapi->cp_ring.dim.state = DIM_START_MEASURE;
 	}
 }
 
@@ -16935,6 +16936,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	 * scheduled the DIM work after the first cancel.
 	 */
 	cancel_work_sync(&cpr->dim.work);
+	cpr->dim.state = DIM_START_MEASURE;
 
 	if (bp->tph_mode) {
 		/* With the NAPI disabled, nothing else uses the TX rings
-- 
2.52.0

