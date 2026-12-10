Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863027;
	b=LC+ipL1SUMjdrcpFjVrQkf2sQ+uJAvRU6rjcBDaQV0QsuooNRn3ZEDyk7odrBLpEep3T
	 Tp1jwmK8dKFjALFxHSb4E/X2PE8NG6WFN+HwnMoseFqR+SKNLEMVXoRM/+Ozl5dpR4wDY
	 QarYLsgY5u+pZ/pSWkH/L0Dbyg8a1wLKk7UzbfcRsE9VvyQZ8EpXqAKl4U3KqVQkc5JyF
	 nGxCXKFiurN8cRx7ZPOfWj9vm8fqWA/b3k6D2g99SSo2muEvzgqZcYE72sBunYHzkogEG
	 VMBUC5WZbH979sg33OklwgJN7GZl6bHApjbqEcKr8KyYaIQj92uhyeBNlDgZSg6QU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863027;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=vHHNj6oZj6I1SdJJCphfcKSB180qVwsahyAcKDQxwLo=;
	b=tXM/bwFWtrBZeogKQQBtoJkiCMu3e48i62mz+BREILAdm3KXREme6w5ih+KcUFNale1d
	 AcP5DXrw5H2wpwfR5ZvhblDhUekQ1Vo1WCIL4VpV57jzgai22vvTMymDr9G9L+lDyePcX
	 QV+/1i3vZIGUBiTeV7MXqjuomxLgHjdQRVP9Fj47gpr11ODcBMzIx7lLsq7moOCvZvCHr
	 9a/k9f8pATd5qLA7dmmkOAvz0Mmi8gWDbCpsTEy1eScgaDnK/OLLKHyTKfGj5qFW8MYDZ
	 0OYQOjklJZmsSsuC4KffQD+tTDKCU8l4SriSlmjHp2sCitw5rk25QEeIMQBEHYp+DiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dazJcPHT;
	arc=none smtp.remote-ip=209.85.210.226
Received: from mail-pf1-f226.google.com (mail-pf1-f226.google.com [209.85.210.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3967E606A336
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3967E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dazJcPHT
Received: by mail-pf1-f226.google.com with SMTP id d2e1a72fcca58-8b271e573adso731196b3a.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863026; x=1797467826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vHHNj6oZj6I1SdJJCphfcKSB180qVwsahyAcKDQxwLo=;
        b=RxsBUfpigkplwVmwslatrotVMyw0jTnm5nkACUMZeEG9t+IM1pfHStzFRFfSPOs/5/
         cy/4Ec0iUt0JbFT617AL7XIZkaVs7uF3HZZ22p7dD6j0+xNm6FHblsZO2/bhxJYUlh7x
         +k4RIRZlU5d0nwxieBdcUNjdVsrdxCHsijfXQOz0y1giXJazU22xWWf1nOOTr9+nUF6j
         7lr6JZCyQsbz6S2jQdA7KQZz5HtJ7kNGgdoFRCHkYjtJxngRLzxSXGznTYOL+kiICL4F
         qDU2JWgLwlVodB/fSWIUH3WHHaBNwcbK/8auEgcIf3+BHCgCzBbgSQ2uNwUT9Qx7FCTC
         VOsA==
X-Gm-Message-State: AB4q+uGRdxCt0Oxug256JPM8VFdED5cM2qjQZ5FSmpVAqNcY3zoamWNg
	5LvFZhlhCh2E8MViG8diUJG8Ggm943Ex/dBEvVnsqwmeQuoQ1BgEaajtjfnY0ikAHXG/y+8OXW4
	VAih7K33pmr3GCIto/FQoKmUrXP6JpwCSF0wiLIziz+iM36SQhVnAxxquAl5L3JBKrppPeq9x+I
	K7olgMI5wKg1np+AkwUBQJNpg65fTZvkBE6giifWbEiszISwgxeZ5wvhRIVag+6AEcXF6/V1Ang
	kzsNGnQC7U=
X-Gm-Gg: AZFdTZfW5y9OUNv38Yi97azxz4bVXaUNPc3vfTWXV394GlJoKNSE4yNzxscY1FelJ6q
	yZODRVi1RHGgiJuLpniMcQEz0uPB/svrDX091Xd9CPg31VwMran0jOm0rtioTL3OrJgMUboMsFK
	yqlIrq88lXKh/hv++kfigwGj2MX/kkOuvELz6gg/gSsFghV6nmGeibax0kwgmTGtppwo2VHYiKD
	TK1ZC/H3J3JtXNDFctWc8HY/popYNgudU4o5ZtNZ/xuzEl9/7r+5soOulDiputKaEL6dF5z17i/
	vSbMcGuxD5xuz1bAZlmcae1tT6rFSscT6x+pO2KVIL59FPUjlkMDpXxiNL2hofpAX15DDGOQO17
	9n8xGA17TMootTmQX68F9d3hCVtMtN/GesMaT/AnAjirkbNDs154Xt/9oC3tk86uXGvDbxDzzup
	Mc6PzZ8vz+ZT4LeJAEtpK9F5/6O7SvZb3R+47Bsg==
X-Received: by 2002:a17:90b:5410:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b86f6b8e26mr4625398a91.21.1796863026440;
        Wed, 09 Dec 2026 16:37:06 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f96a5f4sm197482a91.3.2026.12.09.16.37.05
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 16:37:06 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so4172063eec.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796863025; x=1797467825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vHHNj6oZj6I1SdJJCphfcKSB180qVwsahyAcKDQxwLo=;
        b=dazJcPHT1gkohFtM3/3NFE7RphNcCS/wCMCV0DU6C3+5m5V2HqzXDs5BUAVtmbHwZk
         NFAOFRhIm1Nk+gwVSw3vlICJJpADmOxrxJrLaAlyMHLUD4c3mwnPQssRQ4wjjcT4HcZr
         Se+cCwJjP0ZtaMYxfYmUF1zIWrfO4QBmt5P88=
X-Received: by 2002:a05:7300:dc0d:b0:387:4409:ad1 with SMTP id 5a478bee46e88-389bc5c343fmr5420316eec.32.1796863024735;
        Wed, 09 Dec 2026 16:37:04 -0800 (PST)
X-Received: by 2002:a05:7300:dc0d:b0:387:4409:ad1 with SMTP id 5a478bee46e88-389bc5c343fmr5420275eec.32.1796863023984;
        Wed, 09 Dec 2026 16:37:03 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm13042708eec.21.2026.12.09.16.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:37:03 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v6 03/10] bnxt_en: Fix bnxt_reinit_features() when irq_re_init is true
Date: Wed,  9 Dec 2026 16:35:45 -0800
Message-ID: <20261210003552.3501459-4-michael.chan@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210003552.3501459-1-michael.chan@broadcom.com>
References: <20261210003552.3501459-1-michael.chan@broadcom.com>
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

bnxt_set_features() takes a snapshot of bp->flags, closes the device,
and then blindly restores the entire bp->flags.  bp->flags contains
statistics flags that may be cleared and the memory freed when
irq_re_init is true.  Do not restore these statistics flags until
bnxt_open_nic() reallocates the memory.  bnxt_open_nic() can
potentially fail to allocate the stats memory and the restored flags
can potentially cause NULL dereference of the stats memory.

Fixes: 93e90104bd12 ("bnxt_en: Create and setup the additional VNIC for adding ntuple filters")
Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 56caa169c2ad..6593feacd6f5 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -14209,7 +14209,8 @@ static int bnxt_reinit_features(struct bnxt *bp, bool irq_re_init,
 				bool link_re_init, u32 flags, bool update_tpa)
 {
 	bnxt_close_nic(bp, irq_re_init, link_re_init);
-	bp->flags = flags;
+	bp->flags = (bp->flags & ~BNXT_FLAG_ALL_CONFIG_FEATS) |
+		    (flags & BNXT_FLAG_ALL_CONFIG_FEATS);
 	if (update_tpa)
 		bnxt_set_ring_params(bp);
 	return bnxt_open_nic(bp, irq_re_init, link_re_init);
-- 
2.51.0

