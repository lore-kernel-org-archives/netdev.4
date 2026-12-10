Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863031;
	b=4//PgOJhdJH+gclHmEe3YWSnfFxg4WU8RrHF/bguNu9TlWF5HcOfPJxn0BvUBteL4km2
	 Lv6DjrjD59bqLnUrRo7R4x1aDiW9vA/P0fffLZ3uWOhWzH1On/RMoo8HiGuOLmrLSHkg/
	 hyOn9MFv3TCeu8ryCHM5I/gD1iVpOSQ8Wla53LRDSf1Uv08lGquqtUApyjpyHWko7jMa4
	 8o9tX5bkP7gVa4bVPEUo1DspNLO1KRYXYb5oJ5WZSBW1K34we2KNRDKbWEp0CREq60ieS
	 gkGk+jrms0JUPE241PwlQC73XxY38nYUqX8twVERrZts4+yVrWUGrQcaa05cMjrzPmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863031;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=JAWByyd6Q1Hp67lsp/B3AHK54hK0p6SKsw13fCvQaf8=;
	b=Q/9P+bGA81dNhymIPvrhT9PSRABJEoD+lIQBsJjaRnd1PpsWuzmlEI0gaPwOz9uHy7Fk
	 Ltgwpqx7tszDCtgPTIuhZuT9ZnPN3ISOiDk53OxhxHpsUaJA9jPpkx6hRTWbjsZLc6+Rw
	 7i3E/0Tr65c9/IbT36KyTnIMX6aThVWzwqmE9Z32n3TCiQbkNnNQjSWoJP2pyYbttMopO
	 /S6LAc7O1E9xr3VZpVMqV4Bj75M9hV4dZeAWBCAsNsGpe3VF4Gbw8XRmoo1rI25t1uMfJ
	 e8CQHbD8bcldtXabtB5k5ra6lmKOhir5tQgUZOjbC5XHPkgzgld+3osMn8oBG2nrL9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TiupVnGZ;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E523606A32D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E523606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TiupVnGZ
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e0fb8ca55aso44679b3a.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796863031; x=1797467831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAWByyd6Q1Hp67lsp/B3AHK54hK0p6SKsw13fCvQaf8=;
        b=of7JmkMPe9UkCaGDGFbcZkF8kl0tshbSRMfZ+Ng9A3Jikb0Tsd1npCTmuibRACBd7t
         d/+MbK2ZOqpQsdT6/knLsJPmxLfXDqXAH4PVudUb1ZgERQ8+LGpaecmLgFu2Y1+VH/fJ
         Eu7E8bq0IaXWtn6Pr11QELhAsvzoxyG8EOUjVqhrjumwnRZtTwIW3H3mwEaot9Zi9X3D
         4UFXn1edSuJrNyqHlTBnnLr41kAVmpkQ5o/DPL6KiPezlW2CYSUFZb6S9kRRTE659I3o
         MffkQhtOn7QtWvWtbii5K3smsU6lq6eipGc/YN2wXTBoyy6BGH5qBkfL7vUWAzeE4VDB
         o2Pw==
X-Gm-Message-State: AB4q+uFGGwhxJlHXAED7ZT3vplw7+KzcLD0vlITL2WRq21T/9DSFZCxj
	PEqBrVN4q07c5w46nPWgsVQVQjIYIoWpZr7Y3vM/eFryKFtK3iSeYAqide8uyX4V6GefmUmSsXJ
	CMmatYLJe2g+hvcjmD2wkuP6lurFqm5LMQDwbd2jTabddwOv9qaCP8z++j4XTTWlnu+fAogMSkQ
	ANN8OtJ1hV4CBxXn/qoN8GOWciCfwFxMGJdt75cQ4LzVoKuc/cbc0+FZQpEdzwI75Qy65UEf9cR
	1gV1m4lfpY=
X-Gm-Gg: AZFdTZd+jIkbSpdlq4zYCWmrbFSKHeTKwTZCzkoFdQwFdnPHqSt/m7UbN6uvaj8Em5E
	AdmEgBnTVnJNdkjapBC8l5MY0hoP9k8dFlPAQZBaMAe4UoW16cUOmiMzUf6O92gTIQyt1Wi+RqL
	+pUCXix6fiCADTVATUvxDoMJkO3ocPPjyIuc4PObEuPdfnHoIoSzupY0In9eJ+XL6Yt2cjIXebK
	vF8yB5kvwIJmcVWmnd+pdEDF9kHV7/FkFrXm5p/NYKUUitQmYTW6tJM4GLpQajrL9XQjPGjYgok
	cscHICU1INh3YojG7sJernXLiJNtysBt2gMt7adYTiVzBoyJOdVY7X9DxLE426l8DFDcp4dacLV
	daVmkUxvIIcc443wQPSfse2Dxq0L2VzLcg/HRwsi05yqNbaguXcyzUDB30CM=
X-Received: by 2002:a17:90b:280c:b0:3a4:6e84:e7f6 with SMTP id 98e67ed59e1d1-3b86f38b947mr3872172a91.5.1796863030553;
        Wed, 09 Dec 2026 16:37:10 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f908775sm211833a91.2.2026.12.09.16.37.09
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 16:37:10 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso88270eec.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796863028; x=1797467828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JAWByyd6Q1Hp67lsp/B3AHK54hK0p6SKsw13fCvQaf8=;
        b=TiupVnGZe8Fenwu7tVG3qXBWgoZrO3WNdUXBrvCYaUknesJ0AmeSTFSmkV/i7a3dE6
         U/YIctMZYP7OCx6Wn3BbtcQy+92xURP+nOL6zMAOgkRw6Qv0/yCAgtcvmwcGslun6Hax
         sNN3K6smOd7sfH6E6VMZptiBR52EUPa03ByTI=
X-Received: by 2002:a05:7301:fc8a:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-389bc57552fmr3437194eec.14.1796863027936;
        Wed, 09 Dec 2026 16:37:07 -0800 (PST)
X-Received: by 2002:a05:7301:fc8a:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-389bc57552fmr3437156eec.14.1796863027014;
        Wed, 09 Dec 2026 16:37:07 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm13042708eec.21.2026.12.09.16.37.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:37:06 -0800 (PST)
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
Subject: [PATCH net-next v6 05/10] bnxt_en: Refactor IRQs required logic
Date: Wed,  9 Dec 2026 16:35:47 -0800
Message-ID: <20261210003552.3501459-6-michael.chan@broadcom.com>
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

Refactor the logic to determine the required IRQ vectors into a new
helper.  This is for better readability before we make more changes
to bnxt_reserve_rings() in later patches in the series.  There is no
change in behavior.

Reviewed-by: Andy Gospodarek <andrew.gospodarek@broadcom.com>
Reviewed-by: Joe Damato <joe@dama.to>
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 26 +++++++++++++----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index b4b1d12a8d57..44e12cc888b6 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -11793,9 +11793,22 @@ static void bnxt_clear_int_mode(struct bnxt *bp)
 	mutex_unlock(&bp->irq_tbl_lock);
 }
 
-int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
+static int bnxt_irqs_required(struct bnxt *bp)
 {
 	struct bnxt_en_dev *edev = bp->edev[BNXT_AUXDEV_RDMA];
+
+	if (BNXT_NEW_RM(bp) && !bnxt_ulp_registered(edev)) {
+		int ulp_msix = bnxt_get_avail_msix(bp, bp->ulp_num_msix_want);
+
+		if (ulp_msix > bp->ulp_num_msix_want)
+			ulp_msix = bp->ulp_num_msix_want;
+		return ulp_msix + bp->cp_nr_rings;
+	}
+	return bnxt_get_num_msix(bp);
+}
+
+int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
+{
 	bool irq_cleared = false;
 	bool irq_change = false;
 	int tcs = bp->num_tc;
@@ -11819,16 +11832,7 @@ int bnxt_reserve_rings(struct bnxt *bp, bool irq_re_init)
 		}
 		return 0;
 	}
-
-	if (BNXT_NEW_RM(bp) && !bnxt_ulp_registered(edev)) {
-		int ulp_msix = bnxt_get_avail_msix(bp, bp->ulp_num_msix_want);
-
-		if (ulp_msix > bp->ulp_num_msix_want)
-			ulp_msix = bp->ulp_num_msix_want;
-		irqs_required = ulp_msix + bp->cp_nr_rings;
-	} else {
-		irqs_required = bnxt_get_num_msix(bp);
-	}
+	irqs_required = bnxt_irqs_required(bp);
 
 	if (irq_re_init && BNXT_NEW_RM(bp) && irqs_required != bp->total_irqs) {
 		irq_change = true;
-- 
2.51.0

