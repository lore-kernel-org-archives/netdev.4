Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567458;
	b=ehAQujYjh9XVkmp1Ur/h/cDlzuQU6rDyFQhhIc99BDOWL4fr2ozEJeMkItTmLYTOBAO0
	 xkaPn/4WMKoPWbqjNkSTfdl/HJzlwr0FWM/xA0hog4Nvm7YScHGFuiWCDEx6O2fxCp8rG
	 hqHMvWQZBcdaSNa51SLh7yr4pu2gdvbChHa0DjVFYdpKop5omLc7Kqb3mKFewxaZYMQyY
	 Sd7nz+v0OVSx/3RUPOXRagHQ68xfDa6VwFr4j2G9xYMQq4Ex8g95PPnaVpSntscW6RqpT
	 qhIzcV/tsmHgcEVDCs7/M+qc+VjdTvQr/zQqJABi+JVeWaM6HTyzAym/jMzYUMvY0UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567458;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=a82Rt/qyKy53QDChyggB4uubq1tqUi1IzDttrQoPqeU=;
	b=bbP6+OYWlWG4B5x1mfA6B3Apt4tbuxcvX7u88VAvuyx4xuDbNxIV2ZnviXDCHOUcQoF7
	 UXpTCQ84MjvNFj0F87YaK2IUy9Dfx+sUHmFL/eAwesXAqmHdBcZusvmUsa/aV71wzrc01
	 BxW7lcpBepBsrF51WCMVqv9CZktnPiLrNFYDTqu6wJaWGqVp9DuOIBDlKzbAN0tmpDUIp
	 O0iDADyJj+LWh/WNp6spd8hqwrE4ue6Lwt0ExpFnkR7X0qXitowUYtwYVjzWFAuV2Ftyv
	 2QjaPZwi+TKX5beuMlM274XQwhkgw5nus698D2EHvlRZd/ifR0GAwGDzXUASLAsfEsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JnA4MIhP;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4803606A337
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4803606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=JnA4MIhP
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f04e3bf46dso10296875ad.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567457; x=1798172257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a82Rt/qyKy53QDChyggB4uubq1tqUi1IzDttrQoPqeU=;
        b=Ek0NT0wLZYh0iquRCQOylfu1lH2Hu6Z196YDhjxZ7CVfCN4ZTw2xLR74sF26CubV4q
         k2YoWq1VpBLiYUGvFG1nBo2evj+0X7E1VxdRXS7dr+aqiV8h/qsLXmf2ZEyphv5ERWXX
         /ScW8RM9OG+HVkhCmAGlsg7n15Hu/0opRQ064+JvpnhaIPRM7qrO0SK/dZj/r3dkVeRE
         Vtvc/nO0kQfzkoNaKUHNw2yUySWGiui7faiStmu71b6ZnjpUrgbujuGAqVmA3389xU4z
         sA+Vaze4MIExLrN0UvotjnHX2TQ2m2Kdv8Hdt0lpxZfOIukmpXCeOn6Y6WXy0UYS0XMJ
         1zLQ==
X-Gm-Message-State: AB4q+uE/0KLg+A4oJanksTmL1ppryiL/5U8szMkIyxSJqSUsv0UbE6/c
	nx/cy87CiBWHQk45bsODqQ/qFUV2tsnFlY3IJteuhwtOwV34s6XaMaAPFUrJT+N6r3gJQTyoTsH
	C3JYmZ3ane5dVxvVz2pGMoJRMiN1RA24/F5jClSgtrqCX4V6kaZDWw5od/sBe6A4wvzR242t8np
	CoBWat9N7gp8D8SAZ4+XnjvAAOra4jbUZZxm/MOf/MOUg6hbpbBgRLFglycaRDB+/aaG3oycsP+
	dlvNO39ljM=
X-Gm-Gg: AZFdTZc/uidtCgbnFRXoG6outk5d4vxM8kjs+0j68A8oPzosDI5YKYcQPYxyLSrhnaU
	BXU4LcwhkAJMUOyTUej6shFdRsMiLNm9RviL0PDgYVMiWjbXpmDfNOPPVgD0QiHZQcVJjFw15UQ
	85sNsEsGKE3EuVaeeu0Itd803wPrvejwkSuAMFIALVPRCTurD0vYJsVcbL6vMOJoTTCwwALSOR9
	KfLvaqenmEnL6N9HGUO1IY448cbfpsIp+QbKg5ee088L2naRLtjXz0YrzIgqlH5Kmdq49+oO1Ds
	VXjC5kiX9g0+KiZ+ulMCIvdUTbOgJaK5t5NkqfERRwRe6TZM9Oz+rZvKuIu+TmQyztmkz9MM7nC
	u+HaJgvHUOjuEdPCcy95LZ6DBv48qBTwcX/SHERg+NkJdGhVj2kbk2QVz+romSb4R+trjcadbh5
	SQob1UfhEc2W0Zm7jelABCGZb08pxeFAe3tg7phZE60QP+EA==
X-Received: by 2002:a17:902:dacc:b0:2f5:63ca:fd86 with SMTP id d9443c01a7336-2f563cafeddmr19812725ad.60.1797567456954;
        Thu, 17 Dec 2026 20:17:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f54e0f8ab0sm1502785ad.58.2026.12.17.20.17.35
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b6202bd000so2796584c88.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567454; x=1798172254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a82Rt/qyKy53QDChyggB4uubq1tqUi1IzDttrQoPqeU=;
        b=JnA4MIhPlCTrkEk/ZwnCstsQwdGZqDfUwDl8f7nBSep61OzlNinqt2oUWIfF6LjkuT
         +pKyzr9XmxF4K+pt9oA/16GBZADTuHMeI/dR67Bp59/UOdob6mlZszQxaUKupd1wFnCp
         I5zl5c4XLy8hpd0JUQPXX4DBW/bGSC9ieeR4Q=
X-Received: by 2002:a05:701a:814a:10b0:1b6:2f11:662 with SMTP id a92af1059eb24-1bc05ab8532mr3747605c88.2.1797567453869;
        Thu, 17 Dec 2026 20:17:33 -0800 (PST)
X-Received: by 2002:a05:701a:814a:10b0:1b6:2f11:662 with SMTP id a92af1059eb24-1bc05ab8532mr3747575c88.2.1797567453141;
        Thu, 17 Dec 2026 20:17:33 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:32 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com,
	Joe Damato <joe@dama.to>
Subject: [PATCH net-next v8 04/13] bnxt_en: Refactor RSS table check logic
Date: Thu, 17 Dec 2026 20:16:36 -0800
Message-ID: <20261218041645.3889945-5-michael.chan@broadcom.com>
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

We have logic to see if we need to reset the user configured RSS
table for the default RSS context if the RX rings have changed
in __bnxt_reserve_rings().  Refactor this code into a helper that
will be used by other callers later in the patch series.  There is
no change in behavior.

Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Reviewed-by: Joe Damato <joe@dama.to>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 5ff9c0779826..c3037caac6dc 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -8320,6 +8320,20 @@ static bool bnxt_rings_ok(struct bnxt *bp, struct bnxt_hw_rings *hwr)
 	       hwr->stat && (hwr->cp_p5 || !(bp->flags & BNXT_FLAG_CHIP_P5_PLUS));
 }
 
+/* Check to see if we need to reset the user configured RSS table
+ * (default RSS context) because of change in RX rings from
+ * old_rx to new_rx.
+ */
+static void bnxt_check_rss_tbl_lost(struct bnxt *bp, int old_rx, int new_rx)
+{
+	if (netif_is_rxfh_configured(bp->dev) &&
+	    (bnxt_get_nr_rss_ctxs(bp, old_rx) !=
+	     bnxt_get_nr_rss_ctxs(bp, new_rx) ||
+	     bnxt_get_max_rss_ring(bp) >= new_rx)) {
+		ethtool_rxfh_indir_lost(bp->dev);
+	}
+}
+
 static int bnxt_get_avail_msix(struct bnxt *bp, int num);
 
 static int __bnxt_reserve_rings(struct bnxt *bp)
@@ -8409,12 +8423,7 @@ static int __bnxt_reserve_rings(struct bnxt *bp)
 	if (rx_rings != bp->rx_nr_rings) {
 		netdev_warn(bp->dev, "Able to reserve only %d out of %d requested RX rings\n",
 			    rx_rings, bp->rx_nr_rings);
-		if (netif_is_rxfh_configured(bp->dev) &&
-		    (bnxt_get_nr_rss_ctxs(bp, bp->rx_nr_rings) !=
-		     bnxt_get_nr_rss_ctxs(bp, rx_rings) ||
-		     bnxt_get_max_rss_ring(bp) >= rx_rings)) {
-			ethtool_rxfh_indir_lost(bp->dev);
-		}
+		bnxt_check_rss_tbl_lost(bp, bp->rx_nr_rings, rx_rings);
 	}
 	bp->rx_nr_rings = rx_rings;
 	bp->cp_nr_rings = hwr.cp;
-- 
2.51.0

