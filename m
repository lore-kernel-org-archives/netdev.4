Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726400;
	b=Y5A47hG6aL0Y9mHd/O2zy2DV0q9tJikcPzBWiaK/VlVI5SFYRGrs2BLZLm8uEhc2d4yJ
	 /LQFlNquG+LltXVaW7zcjJCCFMOU5m3ud575PxLNRxFBZpI4nb9hyxPe8LiIwmfjjEqqL
	 HTCsPraa54JicgpYIHrs9QnznyAcAVelCWqWZNwvMB4yddnedo53R5zuKbrN69wRjdvps
	 iGQjrYZbucxYwr+2WDOlEG50XkPLio15WtPge1/Q66AIGBfjXHep3JyL22Y62HyMJ+Mwc
	 wGo8uD3Vukdy0NzFT850mvlzmT4FJpwWWbAPUSekhikPCO8Jy/+CkkD6BZ0xqLXKs/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9gHwGs9VXpRv5uWk88Mqk03YA38+qhnQB3sRIRoCVXU=;
	b=dDEOR7CPduaz62g/aJj/UuYlZzcU3x2T2YOrm539bKwRNbKNF+KzLXZOkb293IAFPAca
	 dPv1cn6rI0EnkiSEsDVQjPCxtCUsKCKRJUZofQ8LNKH6vOmSY235u47OkWZoM4zqiYku7
	 UqMdnZI7I4zuaku2QUj1cxElsfTwdVHRgZy9tJpHsSJaDWl0zzIi8xnTAYPpaYraipzFO
	 vwHELTqwoBu2ep4vE2Y0um/UYxHVS9e8PLanryEj2GDK3Wtdfrc2EoIAbt20h72OLNOcu
	 tmNm+75O5aPRFro5d+VXdcaENvsUkx+jlA27LWrGpjn6bil5H9BoeMUCU4zezzMk6bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcr4l2SG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A6B606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcr4l2SG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so4521650f8f.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798726399; x=1799331199; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9gHwGs9VXpRv5uWk88Mqk03YA38+qhnQB3sRIRoCVXU=;
        b=mcr4l2SGQMr71stXP+1dHLEYH1yJ/RRB1ISjulB+oL6eQXWW1uj0beEau1onNQ4rQ9
         E7VTSd0JDfZAHIsmpShHH6SNaQjvxgUZ1PrA7kpiwiKYp+v7PQuzQhnGO2TBS0sNmtie
         jPfTB8pShpnwEgmyRfFRVysc0FgEFNQ4xiCa6fGrd4rI/FXJj/RLz1ONsmKFyP3Bkz5d
         LyXAAyWaq95BZFz/70EuCQhLrG9MWIx55hsVXjU/Q8cMu/WDaZr5DpQemZME7xn34XJI
         yp7gvBf0LD+pneodhGJra1h28SsOllyOR5vBeWla9WS+DHcxNGS4UC0lRKiNCZxJjhpH
         tfpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798726399; x=1799331199;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9gHwGs9VXpRv5uWk88Mqk03YA38+qhnQB3sRIRoCVXU=;
        b=OM5Z8cBMIN9ijbNG7r0VVTzt17HX/tm6RMOyVSMEZuMG1xJYbUvIfl6skxCiUOIGnz
         uiIwg6m6OJlv/WdlmbCS2a8YFNbODXIBVsCEwX0WKzOu1sgjtJW0EkIN58AQPT2wKUqa
         oqb/7fWG82/NREOnW5lYitexCG4bR8H/+PtLzQ20UvD7neORO2JYNv7qXA1Ou/3g8+q+
         fFPBzWUv9KCbWquAQ8+OCTlUFCx05VmMAC7Snh6xbRSvHxSeLQiapDFapnOL5mCXiPMt
         nPB9cnMzP/TUfL1siBGtBweplbVhklYE34EAC+hAW31GUFRrkPI4G1DyVZrG2GQbmQf+
         4MNw==
X-Forwarded-Encrypted: i=1; AL+hErHOnCvGOn0YNPhjwegZlLXbeZwePm7OwtygRah21eTJy/L+1cPSR0ov/tqtnQHg8pX9kaI535g=@vger.kernel.org
X-Gm-Message-State: AB4q+uED1jzFdr9XPiW3UjMMbhc4Av4nDYTRRnI2wuA08f2M+rVHaUEp
	wkVvEeIyyODzkbKmuh/COpIPSuWYxMZlD+YkYpvztUCpYr5HKYkcDAl0
X-Gm-Gg: AZFdTZdRmIi9mq/UjemdIjXXjMKXMDJJ//KWO7YzJWVKV0a5mdLLXBqjEkyg1Dx41de
	+uEavzU00Zep18MC/LEbv06kW4oJR169gArSWhG9GFVhkkSclcnfSUVkqX/jIbmSOcRzlsThTn2
	4PDko1ATxYR0zVsk85iEm1z6qTuS58DFY0uXvED0Qj49Z9IS8TnSPGGrnXqjIiTkubOiyJTE6ev
	RWsaOGNM9gkYlFrZHNDtaY+0M5NJbD0XJKp/cpDOm6uju6McP8b7lFk9X0wgl96OigbpFQvm5el
	eIR3sfW3Fh6OGTZLE3tHcrq/uGg0IHpHlD/WDNF5l+uups/vUE0JU9KHW0yh29K88hlXyUP5MtE
	/Mgx4XhIbGkFUhYeIE0OCkGgqzqHXYquoi1JYT6i9B0IsEzJA3gO+uh4WTu5K9mxC8OSVqFFiDE
	IeLuJ2E6O/W/OAVJroznzvJhHumcuKYRjCTH0BYfvkbMgNfQpW7HUSgZp6Sx5Bo+1Nghmvg5SKp
	uhNI6ycTOoUoYZJMRUK4QMFcg4FQb5wy4jTgQZhI2/1p7HT4wGKdFBckqUMshZ0qtWWMTL8VZNQ
	iAQmpvyYZ7ikAs63jJWc46M/3oFPs+Q=
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr437998845e9.15.1798726398751;
        Thu, 31 Dec 2026 06:13:18 -0800 (PST)
Received: from metepc ([2a02:6ea0:da08:3030::14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm70405369f8f.42.2026.12.31.06.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:13:18 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Avinash Dayanand <avinash.dayanand@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Ashish Shah <ashish.n.shah@intel.com>
Subject: [PATCH iwl-net v2 1/3] i40e: validate the whole ADq request before changing VF state
Date: Thu, 31 Dec 2026 17:10:06 +0300
Message-ID: <20261231141228.366722-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231141228.366722-2-omermetekaya0@gmail.com>
References: <20261231141228.366722-2-omermetekaya0@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i40e_vc_add_qch_msg() updates vf->num_queue_pairs, vf->num_tc and
vf->ch[] while it is still validating the request. If the link speed is
unknown or a rate is too high, it returns an error but keeps the new
values. When ADq is already enabled, the added channels have no VSI and
vsi_idx is 0, so later requests for them operate on the main VSI of the
PF. An untrusted VF can use this with VIRTCHNL_OP_ENABLE_QUEUES.

Finish all checks before storing anything.

Found by Sashiko. Compile tested only.

Fixes: c27eac48160d ("i40e: Enable ADq and create queue channel/s on VF")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v2.

 .../ethernet/intel/i40e/i40e_virtchnl_pf.c    | 36 +++++++++----------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index 74b6c0ed84..f0c896df31 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -4094,12 +4094,6 @@ static int i40e_vc_add_qch_msg(struct i40e_vf *vf, u8 *msg)
 			vf->vf_id);
 		aq_ret = -EINVAL;
 		goto err;
-	} else {
-		/* we need to allocate max VF queues to enable ADq so as to
-		 * make sure ADq enabled VF always gets back queues when it
-		 * goes through a reset.
-		 */
-		vf->num_queue_pairs = I40E_MAX_VF_QUEUES;
 	}
 
 	/* get link speed in MB to validate rate limit */
@@ -4111,22 +4105,26 @@ static int i40e_vc_add_qch_msg(struct i40e_vf *vf, u8 *msg)
 		goto err;
 	}
 
+	for (i = 0; i < tci->num_tc; i++)
+		if (tci->list[i].max_tx_rate > speed) {
+			dev_err(&pf->pdev->dev,
+				"Invalid max tx rate %llu specified for VF %d.",
+				tci->list[i].max_tx_rate, vf->vf_id);
+			aq_ret = -EINVAL;
+			goto err;
+		}
+
+	/* we need to allocate max VF queues to enable ADq so as to
+	 * make sure ADq enabled VF always gets back queues when it
+	 * goes through a reset.
+	 */
+	vf->num_queue_pairs = I40E_MAX_VF_QUEUES;
+
 	/* parse data from the queue channel info */
 	vf->num_tc = tci->num_tc;
 	for (i = 0; i < vf->num_tc; i++) {
-		if (tci->list[i].max_tx_rate) {
-			if (tci->list[i].max_tx_rate > speed) {
-				dev_err(&pf->pdev->dev,
-					"Invalid max tx rate %llu specified for VF %d.",
-					tci->list[i].max_tx_rate,
-					vf->vf_id);
-				aq_ret = -EINVAL;
-				goto err;
-			} else {
-				vf->ch[i].max_tx_rate =
-					tci->list[i].max_tx_rate;
-			}
-		}
+		if (tci->list[i].max_tx_rate)
+			vf->ch[i].max_tx_rate = tci->list[i].max_tx_rate;
 		vf->ch[i].num_qps = tci->list[i].count;
 	}
 
-- 
2.43.0

