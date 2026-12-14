Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247981;
	b=s92beV6OpuPv1yoyGR2yU5IIdvf3iL2knO9UWVsWjeT6fskrrcqe3psjc59qnAgRI4Y4
	 sbi7wWYbr1V7U4deXpIzb9sJGcXgRaXv/AA3AD9oxH54kCW7O56aEykVAw2f+6NBoi7ne
	 nZ/w2vIjU9CF8Mo+4YBmliWaaQCkr3Wn6ooyk2YQuQbN8QnZM3eMzXSVbCMNrap1jRlFE
	 z0WL66kfYu5yO4QdMVFdZ8QwISo+voemuBm4VYBO48+8F3PstcDwQ00eKKq9Wk3QKHJja
	 SEJS0rPlQvA+ugJ9Qj+Mlr0EaLy6i9qpuU/Hqi7iDLgy7DsMRBmeUkxdsgnNHM6hyWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247981;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=I4y71rzaADz8XaWru13gqIcBG1HV12vGpKET0co37Cg=;
	b=RznL2t9SUkGFdDwZ3s78SV/LBImQDpIzkzqvrFY4QyYmyXNVV1wowyfoQZ+hqonRtTHb
	 sWk5lbjYusCXzxSlKODI3oLWqIDDVmFzSRDQ+nO3uPJflAsGwgZebzSQ4Ydt8svq2p/9L
	 NJ1pSKC8nwG7tZvvqO/gmbUaLkruWrUFVpoQEEPQd9Kv4VV+vDr21LWbdzLJ9Sp5TLigm
	 DNKpVRwW/gIp6DejWERjXR/j6ozGUcjCUbYdgB2boWPjxGWUF9vFKRCYMjZpi0JCa2SyF
	 qN2cRCCvPcyatB/GeUcf9lZ88Uydl5v8+tAXDn8IHXrhR91s7gSQqgU4z2vGrmB38Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=h9eRvYdR;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC89F606A330
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 11:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC89F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=h9eRvYdR
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-3869f03af6aso3729131eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:32:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247978; x=1797852778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4y71rzaADz8XaWru13gqIcBG1HV12vGpKET0co37Cg=;
        b=kLR1f+WQfoEshu0Ml7UFP0NPJE2I5neW8P/hYxmAP5tEX9cUeAKYyiMVqddPTatxtX
         XVwwcJQ00ADGu6/SttR2CLqKBwZZnSLSVj+jSyfvDd+4QTn0gIEXAzzamWkGunJHwbAu
         NWOmimItCEbA36XOTlpvcFkGo2d7L9xw2i9DB7XZbKFnIKrHykAcnchQx1baerRcwlk3
         EsMeoTVufUjNJY1OH9gZcllZbSzMi2xit2fzH/W+/G/OdK5yIIXbo/2IDfLY8QPRVhnW
         8WojgNaqSMRkUPBqX93WC19NKbshsx/uhwVxZD3HlViSVcqGM+7MwU1eg8eFH2K+iRcM
         0Y/Q==
X-Gm-Message-State: AB4q+uFwyTGbmaLlfmfG536LwITZg6iudpIUZhAOZYCbFeirwaJOn3RI
	IkrlTnOdLlo0ynHqdVEVPkJwCXlqEgCCeVB9pBMtST/uhkeYzvTT5OsTPgvVY2Ikn/TVWYdTiBf
	wpMK3LsJOUeQXHcIYb24fFECfSxBmvdrPdZnDmY4JuqaoHdQ0FYHMqA2mXlUzqDV10t2XXlGJqk
	MezLlsnntNxOwf/tez8i75FGIP1+DMvQW7SKLFmLDZGyeKIZICz42smEh3uta3fGXt7HeHZzOY/
	caTXt75mGk=
X-Gm-Gg: AZFdTZeJit5A+gVpRjnx4Xg8+7Xt8ljnqxUhoEmyWobhobtxAKuScnOFAtnCA78/n90
	mGxh+63tr4WOR3FfxskmGep7gpoVHlNFsZn+F/TXiF2DXKOA533Wtm4hDD7EUlXZ6G+0v8ybCP4
	ne/1KtlpR7rToeS75UlSvHd2vdnMxGJO+D12CluIDJuKYupQVYI9ixAQ1ghpEbcG2yI/E5QjhlS
	qWAryMfVfCzoWx+iXE868hPe6IkgwBLVNKxRh71kJNCEAxll2z3IBW1A3EVakiLwIC0fp6gDIFl
	suH5sUOkP8N5c1bNsyjLh4sjLcNnmzG+jo3HFiCR3r/7r6czizQa6vehVhA9InTw/Pukis9q07l
	f/F9QvzgTnvhKwnffppiTvudFVyS+uUm0qVfIU7MADtLWaHcoDmlkv2a02dp+fjYIS7QXHvixyY
	zsw9t0hUVTdgJl5BDtlpZ0f+aEnKF4NPqiffM=
X-Received: by 2002:a05:693c:20c5:20b0:386:b076:a940 with SMTP id 5a478bee46e88-389f496748fmr6064337eec.26.1797247978361;
        Mon, 14 Dec 2026 03:32:58 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f76ad6bbsm833847eec.10.2026.12.14.03.32.57
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:32:58 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-375bac6bd21so4032173eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797247976; x=1797852776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I4y71rzaADz8XaWru13gqIcBG1HV12vGpKET0co37Cg=;
        b=h9eRvYdRCA9Ch9ZmO8yTHr3J2zynXUxE4uHN7B6Dh/tB29+eNl830BwOjcJVfgcDBy
         96zBFTl2M1TfCyYn8mqYEO5i0sIYQxBA+io+djHVAFnPZINxFhhDbKeJyAXOuVZypk+s
         2UBOKWhkwP9EzmRkKqB4x04Pqz0tNaJENv9Rw=
X-Received: by 2002:a05:7300:e9d5:10b0:386:a416:6c91 with SMTP id 5a478bee46e88-389f4924f6cmr7271088eec.20.1797247976063;
        Mon, 14 Dec 2026 03:32:56 -0800 (PST)
X-Received: by 2002:a05:7300:e9d5:10b0:386:a416:6c91 with SMTP id 5a478bee46e88-389f4924f6cmr7271054eec.20.1797247975054;
        Mon, 14 Dec 2026 03:32:55 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm28512116eec.25.2026.12.14.03.32.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:54 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v7 03/13] bnxt_en: Fix bnxt_reinit_features() when irq_re_init is true
Date: Mon, 14 Dec 2026 03:31:53 -0800
Message-ID: <20261214113203.3711275-4-michael.chan@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214113203.3711275-1-michael.chan@broadcom.com>
References: <20261214113203.3711275-1-michael.chan@broadcom.com>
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
index 5d44b955f362..5ff9c0779826 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -14351,7 +14351,8 @@ static int bnxt_reinit_features(struct bnxt *bp, bool irq_re_init,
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

