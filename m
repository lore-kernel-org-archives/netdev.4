Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567456;
	b=qDn8WshFboqRBd3bYZvG45vAZsL2V7m6tngnQp0SRILIr88YHQFHtPAuawU34NpwjevO
	 xWPet/RRMH5LGN+p4pxF1DO2xumAYxInuO7eFCYolPQnDv4ijFw3T/YWbCdYAlw1TB5/m
	 McJOPXgFZL3IMOy3DuoI0UJf4rcd6Cg36rNfdpdW7HgjjUuwvSTvvXM7r60BONtcptt0k
	 bkxXrm+eu1jm+pNfunPbort44GbjHuIzT8SAV3alxHdEaE0ZWFCJUzqOGO0ucX+WHBZos
	 lOa/lbwit7U1h5o8Kil1qeRkgBITvC5iriFemnvrpO5BjA2dS1quO4Eco+TOTkk9OmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567456;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=I4y71rzaADz8XaWru13gqIcBG1HV12vGpKET0co37Cg=;
	b=XPGcHW+b/908l0h7z9H6MBAhcZkCWr1a1zPA/GWfUQyOvPsC6ovf1EAAE9/a0mDDRPGz
	 S4AbzwUNR7m2gw9EclvQdEUQdRcNaRDu1T5RJ2oXAaOBu7QuqjKVggBRLJr2v0WmC2p2r
	 +jrff8PexZXtid5uAOQ69vfRiU3YqGnUwOMvSX8zgu34wgLNqdpFFPq1DFEiO5lFu4Iiw
	 pvwdW2mUsxI4N2dJjIP9ylW8Ga0jbPgHJJsv7TqMBRXaQ42ub4ZHtoWg66IfyUGVAdg9r
	 Dh6OBknGj63bamgPBrBt7ggOgp55pek92QKgncoA1Ny/mNpBALuMqSRrJQ88js9f3XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=a5jlWb4s;
	arc=none smtp.remote-ip=74.125.82.228
Received: from mail-dy1-f228.google.com (mail-dy1-f228.google.com [74.125.82.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A772A606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A772A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=a5jlWb4s
Received: by mail-dy1-f228.google.com with SMTP id 5a478bee46e88-386bd881d39so3038414eec.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567455; x=1798172255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4y71rzaADz8XaWru13gqIcBG1HV12vGpKET0co37Cg=;
        b=aD4ap6vHwNazxAIGq7VfDtMwEp/W5seyTlqiLf3A09EwGzZQ7gA68MuRA71mZOGCWz
         So/j13DcuzKUGhl56p9SYyYf3/PMjjogXO+bUB/JfM6bai0cU8Jns+ybbQ0KmZrwKMa3
         y7jPEufWYBFH8e7vq6SuOmMb+NUQ10jNZhcX04kaWCj9wM0+mt/ky6DP7S1GthDQ/Sbp
         bY5Ewg7o/Z3nd+zrQ7f4Vwea5sS9J6xleegs5p/lfAbpUF889w6dPHEKy5ELfhZDGtks
         iYA1UR+Zb2l72XKQaJUWc1L+UX7CHu3LzEKskZp6ILx7SCthN/UT+Pk4JOxYAVDo9bo/
         mx4Q==
X-Gm-Message-State: AB4q+uEJyfuq2MmuhOxkksx6yhubA9IVC2zLt9go315tbZgp5z18sdwL
	x8oqzk7UI37M41HtcWPoAndjpESmv37vtvPvJoVdYQdk7/Ep84DfgFBTolly3yJVq1t+YIkgTXG
	tJ9ohZO4q/vjuCo1AY0as3LojhbDpZXAjXYcio6NgG9pnnY+EhfMJ0Lhe19uuP6cyzdKvtgyvrU
	x1TNXcdbtzwOChY569rf501wACnd9y65ZjaUMFZGPxumHKFoTzTl9WkrIOOz7Jz34DZRb3elqns
	kA541CXRII=
X-Gm-Gg: AZFdTZfMKzzaN2egnbpKwO0bKkCZSJbruo6+aPEB0BKVnJWIds58klvbMjSa+gtNtU1
	nrwKwhn33uL1olVR/OggBM8yIyYdquei6AbMu5fseO+dVOZ8d7+rk0kMVOlHEkJWhENhN+vXP5J
	GLtcuMd9Udb1y0GdERfw9NzTH6MszIy5/0bq6hiePV49mOpDEXPMvE4FWZUxmhrz/N7UCXcqMNG
	Hjx9uS7+r7VbRSmneRfH5ZVedr/+bPfCJXlcFVzc7uP4fmHjigB77n0Ss48xm3Rwtjs308qLePI
	oX7vEP6rFawOcq2TrA7QsI4w+/NkYwtMQl23ZhBSQ8a63gCthWOtKTgCKoEOExyElB+ZRBbsQhO
	9heqTQqJvQtHU9A6VAlfT0Jn0O4iaBug4+xTDhsphhjLCgqmVga0opmKw9YFe9mYB3zlr66dQDp
	1OyQLJB4lofdlYTTP16bgazMPOx/75YDJdl+kh5XmfpkA=
X-Received: by 2002:a05:7301:3c0e:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38a721ebcabmr5566708eec.1.1797567454435;
        Thu, 17 Dec 2026 20:17:34 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a419e1626sm1081976eec.28.2026.12.17.20.17.33
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:34 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so4532124c88.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567453; x=1798172253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I4y71rzaADz8XaWru13gqIcBG1HV12vGpKET0co37Cg=;
        b=a5jlWb4satwB/qoSimJGfq5NfnRhCUSeAkNWm37VUzy6Rqp0/enlKK/rlNj26kT3/i
         hjfqr6RbVHXt4y1xWU470UnuzGjdJL7UtxHwvZNBt9OjmGkxCkabhd2KsAwkGzOGlbrJ
         1cL9vBuTpOVPCRNc/lkl0Scvhyw1WpvWcRAn0=
X-Received: by 2002:a05:701b:4503:20b0:1b5:b713:5863 with SMTP id a92af1059eb24-1bc0b67380amr3447062c88.20.1797567452694;
        Thu, 17 Dec 2026 20:17:32 -0800 (PST)
X-Received: by 2002:a05:701b:4503:20b0:1b5:b713:5863 with SMTP id a92af1059eb24-1bc0b67380amr3447044c88.20.1797567452052;
        Thu, 17 Dec 2026 20:17:32 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:31 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v8 03/13] bnxt_en: Fix bnxt_reinit_features() when irq_re_init is true
Date: Thu, 17 Dec 2026 20:16:35 -0800
Message-ID: <20261218041645.3889945-4-michael.chan@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218041645.3889945-1-michael.chan@broadcom.com>
References: <20261218041645.3889945-1-michael.chan@broadcom.com>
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

