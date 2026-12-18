Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567466;
	b=DQqa6pkMH811QIshjHyjHsyTLplzR7oUSHhTusfnioKJJpTmnmQdN129RrbxgRKCJF75
	 BXwQLDb28osiSVUL5r55DPNQeDQqGeNDrnnLziiugBtdj31h4AkVNHsel9rp0LzKBtGeV
	 c+3KiOG7Tz2UF+IzphGrt3siKseUwXq4vCjN2u3X0JoHVqoW7UNQLL/1wm+4ynRm7VcnL
	 ooxb96GSQzgkkbspGwVLMIfwfXjYoWzTcJk0HkTLingkislmnFu+3/+tyUjML74k5/QKf
	 KPSHOxbUoUQ8Jl2VsRHkL25CCM/1MMImpWVFWSREz3tO1MP4PPr57YtP0msVSARagLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567466;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=kwDjgqnSHHyiSyJXyVp+aOc5NQow63FBRtemyPUOiL8=;
	b=loL3hGSAZUvVItvWnihPThxu8cELW8TEtQDD2DcYkR1Dq1IZI6b/SPG0IcV+NqbprvTW
	 NyvyLt+69PbdOLSK3fSo987Ur0h8uC2v9IouufSMnmEjGVQyNbLXtSjYdg9FTZMl6dcCO
	 LcaDz1V+9tWpMwFgA/deh1J961XZ8Vb0D0YsiS9TtUtb58m/QWc0smH+0d9DIhKG+j/6W
	 k6ObLoavtCgqyO0WKBxMLNmGrSthQRchRITyy+sB48tY2qUEqs2Urz4T2rmUEluYR78bp
	 Us+IMQzlL9FVRjVsvhuXi7ZixpnLK8qR9Buf/ZNhRktBXqTizDBlvsrLievr695ToYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TmYGX3oP;
	arc=none smtp.remote-ip=209.85.161.99
Received: from mail-oo1-f99.google.com (mail-oo1-f99.google.com [209.85.161.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBDB606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 04:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BBDB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TmYGX3oP
Received: by mail-oo1-f99.google.com with SMTP id 006d021491bc7-71dff013abaso602800eaf.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567464; x=1798172264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kwDjgqnSHHyiSyJXyVp+aOc5NQow63FBRtemyPUOiL8=;
        b=AWi/9I4YaMvT4bhBw6hTVSgY3ed1UiDN0Srp8d7h3sxg8YSx+556/et4Z370937/DW
         0QGvrGB7goM33NQq4S+sV4c69jmhUa3TlLWRLS4dSLKS4Aia7qVYuOPWp+7YoQhN5l1p
         O4tFMq2macGODnz/DcRTprtNwj62PjjJbJV/hjy+bMa6ZJcZTZg64Zz+Wg8mdANjngkB
         rWZG0pRwASy4RLD0nzvdozE0d3s8Zjt1C9pHLKR5Tk/gOPdqnYL2rcVUuAlHpDdCLGtG
         k59SEkQMEBGCnhUTONrYDXmbK6e73E6I3XgJDs180pz1Ku3fvBnkzEM5P0UFf6qnGv6a
         uykw==
X-Gm-Message-State: AB4q+uFtqaXvTk98Jp4VN2/rTUWhkY8SnYqrJxEayl1Isv+/LZrFx2fo
	YE6DHNy9J90SCWYlPgYf3sffw3LXyPY2bukz4F549JlFn2zS/MEM9/RECQWgNz/IR+7sAy3d8mB
	+YUHjKioF7NaiwY6WI8yqXP+rS0Puc5Gjdzc7DegyzWlFXsyrew072PUdafKDAr/nKVZOQOhoST
	08uYld5fbDuTVazTHjrMgesRn6F4MljVIUJon2Ryi+CC4PuCRT8pgBx3gAkZJi7AoKDkyblMXad
	YSBD5CCCSY=
X-Gm-Gg: AZFdTZd8GbsSDEPhk1F8ad+5KMTwl7nusX9LSr9ThE6BxmLfr+woi35usFb9ctLiq2U
	Yh7Bwn/LsoI6M9JQm2GfBbwpYOztz+IfJZAI2diXKBV5FRvYH7efWDtnbNKE0KSP5jsnYKmTh7P
	QfxN2MTkg/8TmSVB0B23jV/KNgYLiimWmWPLELKi8q7CU2ZP/zrl26OAvlJEQIoeTCa/qUGie89
	8/ejS094ZqE4nt9LXO/YvP7LmzaSPFVVzSiwNEZ+ILN3oQY38mGAc2jctMiHn2o+ejAoz9d4SkC
	tUge7G/3WivpKAa/up6tA7btkkl5M1DQIiWFbRgiNHN73w2POXNarmoy0PyvdrVveYMgGne0kAZ
	bJatJA61pWAPvmunEllBkz7OskW1DtglRKJxeeWuxthU4vaO+5LBImaw9cTUYpNRi9wPxVoYzuM
	s2ZHDI9omKtYMpJ0aVllFMIH/Pfa3vTAjHnop8Ayqn5ApoEQ==
X-Received: by 2002:a05:6820:988:b0:71c:5dc6:e375 with SMTP id 006d021491bc7-725d7d6372fmr3018582eaf.16.1797567464500;
        Thu, 17 Dec 2026 20:17:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 586e51a60fabf-506ba23b808sm231105fac.8.2026.12.17.20.17.44
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:17:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so1468925eec.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 20:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797567463; x=1798172263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kwDjgqnSHHyiSyJXyVp+aOc5NQow63FBRtemyPUOiL8=;
        b=TmYGX3oPsJErscZPSmYD1rsmdgXc0WebtaCm+BWgKK7oPILIpf4u1fKaxKkb1SRhF2
         +VtxBhoLFJxESHi1qC6oSoVqINPHPaAJu65cnwDKA7IYmO4JZEZxfBAgao06u28kUd15
         kyAu8AXrAmLJfgoZ9S0EQtixtbyzkjH6Kbcfc=
X-Received: by 2002:a05:701a:8144:10b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1bc038ed825mr4087555c88.4.1797567462897;
        Thu, 17 Dec 2026 20:17:42 -0800 (PST)
X-Received: by 2002:a05:701a:8144:10b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1bc038ed825mr4087526c88.4.1797567462242;
        Thu, 17 Dec 2026 20:17:42 -0800 (PST)
Received: from lvnvda3289.lvn.broadcom.net ([192.19.161.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm22716571c88.1.2026.12.17.20.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:17:41 -0800 (PST)
From: Michael Chan <michael.chan@broadcom.com>
To: davem@davemloft.net
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	pavan.chebbi@broadcom.com,
	andrew.gospodarek@broadcom.com
Subject: [PATCH net-next v8 11/13] bnxt_en: Restore the TC configuration if the reopen fails
Date: Thu, 17 Dec 2026 20:16:43 -0800
Message-ID: <20261218041645.3889945-12-michael.chan@broadcom.com>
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

bnxt_setup_mq_tc() updates bp->num_tc and the ring counts and then
calls netdev_set_num_tc() before reopening the device, and restores
none of it if bnxt_open_nic() fails.  Today a TX ring shortage with
TCs configured is caught by the TC reset at the end of
bnxt_reserve_rings(), which leaves bp->num_tc and dev->num_tc both
at 0.  A later patch in this series rejects the short reservation
earlier, so that reset is no longer reached and the mismatched state
becomes visible.

Save the TC configuration and the ring counts before the change and
restore them if the reopen fails, similar to bnxt_xdp_set().
Note that deleting the TCs cannot be unwound if there is a failure.
bnxt_dcbnl_ieee_setets() goes through the same path and is fixed the
same way.  For mqprio, mqprio_destroy() resets dev->num_tc to 0 after
a failed offload, so bnxt_setup_tc() also resets the driver's TCs to 0
if the failed reopen has left the device down.

This issue was found by Sashiko while reviewing the last patch in the
series.

Link: https://lore.kernel.org/netdev/179695143236.3148.5121018045055101245@kernel.org/
Signed-off-by: Michael Chan <michael.chan@broadcom.com>
---
v8:
Reset TCs to 0 if the mqprio offload fails and the device is down.

v7:
https://lore.kernel.org/netdev/20261214113203.3711275-12-michael.chan@broadcom.com/
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 45 ++++++++++++++++++++---
 1 file changed, 40 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index b6f314624813..fbe438ab72e1 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -15944,8 +15944,10 @@ void bnxt_set_cp_rings(struct bnxt *bp, bool sh)
 
 int bnxt_setup_mq_tc(struct net_device *dev, u8 tc)
 {
+	int old_tx, old_tx_per_tc, old_tx_xdp, old_rx;
 	struct bnxt *bp = netdev_priv(dev);
 	bool sh = false;
+	u8 old_tc;
 	int rc;
 
 	if (tc > bp->max_tc) {
@@ -15965,6 +15967,12 @@ int bnxt_setup_mq_tc(struct net_device *dev, u8 tc)
 	if (rc)
 		return rc;
 
+	old_tc = bp->num_tc;
+	old_tx = bp->tx_nr_rings;
+	old_tx_per_tc = bp->tx_nr_rings_per_tc;
+	old_tx_xdp = bp->tx_nr_rings_xdp;
+	old_rx = bp->rx_nr_rings;
+
 	/* Needs to close the device and do hw resource re-allocations */
 	if (netif_running(bp->dev))
 		bnxt_close_nic(bp, true, false);
@@ -15981,10 +15989,23 @@ int bnxt_setup_mq_tc(struct net_device *dev, u8 tc)
 	bp->tx_nr_rings += bp->tx_nr_rings_xdp;
 	bnxt_set_cp_rings(bp, sh);
 
-	if (netif_running(bp->dev))
-		return bnxt_open_nic(bp, true, false);
-
-	return 0;
+	if (netif_running(bp->dev)) {
+		rc = bnxt_open_nic(bp, true, false);
+		/* a TC delete cannot be undone, only an add or a change */
+		if (rc && tc) {
+			bp->num_tc = old_tc;
+			bp->tx_nr_rings = old_tx;
+			bp->tx_nr_rings_per_tc = old_tx_per_tc;
+			bp->tx_nr_rings_xdp = old_tx_xdp;
+			bp->rx_nr_rings = old_rx;
+			bnxt_set_cp_rings(bp, sh);
+			if (old_tc)
+				netdev_set_num_tc(dev, old_tc);
+			else
+				netdev_reset_tc(dev);
+		}
+	}
+	return rc;
 }
 
 static int bnxt_setup_tc_block_cb(enum tc_setup_type type, void *type_data,
@@ -16019,10 +16040,24 @@ static int bnxt_setup_tc(struct net_device *dev, enum tc_setup_type type,
 						  bp, bp, true);
 	case TC_SETUP_QDISC_MQPRIO: {
 		struct tc_mqprio_qopt *mqprio = type_data;
+		int rc;
 
 		mqprio->hw = TC_MQPRIO_HW_OFFLOAD_TCS;
 
-		return bnxt_setup_mq_tc(dev, mqprio->num_tc);
+		rc = bnxt_setup_mq_tc(dev, mqprio->num_tc);
+		/* mqprio_destroy() resets dev->num_tc to 0 after a failed
+		 * offload.  If the failed reopen left the device down, reset
+		 * the driver's TCs to match.
+		 */
+		if (rc && mqprio->num_tc && bp->num_tc && !netif_running(dev)) {
+			bp->num_tc = 0;
+			bp->tx_nr_rings = bp->tx_nr_rings_per_tc +
+					  bp->tx_nr_rings_xdp;
+			netdev_reset_tc(dev);
+			bnxt_set_cp_rings(bp,
+					  bp->flags & BNXT_FLAG_SHARED_RINGS);
+		}
+		return rc;
 	}
 	default:
 		return -EOPNOTSUPP;
-- 
2.51.0

