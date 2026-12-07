Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626888;
	b=Gah1GU3CwPWTbsIAorsyVhrRYLa5qM6tNYPpo+WHFlHFMnXclKmpnaRNfupxp89Dewie
	 hKYp5BlCQSoB05tPCz5Eb8Eetp4TgC/fNEjJ63q5nAcp0v24MzTINZY2L6i8SXF0ML3O5
	 J0yczX+UlqaBDChTUbIndto94zD9kcAFSxSmVdB21RcmK8j+61K7GzDsVydcgVyu3FevR
	 jQCnrscFhm/0vtchN+2kTiyqnijud/K/vpGzpFgNTtQfB0kTKg1YGmsggaVMdklaiuvzv
	 pe+cxC24l2OCRceQYbxPo2sTAcbtEUxAP3krcNHpB8HkgkxcVj5W99iXA1KwrP8lliQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yRGx8sCT640M5H8WV73mTXJ9BTM6CGq4IZwc0bO77Y8=;
	b=01XvvDehRbormAnXjmRSKMlc7BPwnUVLOVFw0uya+qpRODinE89q19kWeNwqzxu2R9HR
	 8MJGSeN3mG6VggSzF/OJzGTFxJNPIA4oHopxXjd4GoS9E7wZBQ6wwKfD0xzoNvf+Vx3EH
	 ofklat3suvsCVBCOQT62FckOAaQlyGj9WVxrd7QEQvOlbnfRRX7hXmrTz3khao3ah+HhP
	 +byKucOwQHVtvS5TNwNjCMjYr/CZc6Z2KFhJ7gw0nMDkJQZQnnT9gBgvMLbw7WMlF+yI0
	 WhGrJyp/2ltWGiaOloqG/IdlU/6sL9+Y9bwPmynTAM7GdWiCpc7c+A+NH+b05sZzhjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vpjv/+bM";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DA6606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vpjv/+bM
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dff56e9033so649442b3a.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 23:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626887; x=1797231687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRGx8sCT640M5H8WV73mTXJ9BTM6CGq4IZwc0bO77Y8=;
        b=Vpjv/+bMqC+ZVe4CPB5s120HIoqVZUr3LM8FyoPaARydSxX4YHBQzUT3mBJwypvhGD
         t5GSoYu9YzTTjZXr66V9zivB4ZO+bzc1yQ09FgOAXvmzfg7GHxkkVIJ9SZIavl4qesMr
         XkZPMxmOsyuyZPRfBi+YhDNjP2PUqTH3ZQ+lZfR3FKQ9ITOiqjgJtqwXFspw9wpPeWf8
         0NMjh0ZqqpbmULmwDx8FKp4Tw6iP5DK7zzG49NxvWh6HeuhBpkEI+v0vgr5wd83WxAbL
         dmYlC0Hjw6IJPfCSag52eH45gf9xeRLADYCzAOrl3bptK/YdtYB+LjBzCFpjrs3Bm+Be
         2DWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626887; x=1797231687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRGx8sCT640M5H8WV73mTXJ9BTM6CGq4IZwc0bO77Y8=;
        b=PNFurKyAqrn7h9M6m8md6zpbQ4y+EzblG7rA1kr1z8I3AqCV9YXl3e85q7eTUx8qKa
         ImzfBze6ZckCNTjtJEVr+ooJI5ntVmJMTr6NU7jdH16PnU+ML0h+PzdgmFzUkcW7PWIK
         kVqwYzb5WT1PLanim40IG/s0JnEkAJXHyx5nU2JavNsR2QFkEWSiFoobrq3/vTGP6soT
         WLEM2ysBJ1IuL/QXtIyxFTfIr6BnrhJYVxK5Hv1y8RjzRmYXMkokqS42lxKwVd/n3TT1
         H5TXpYTTE/kE4GvxG0b9jK7wc/HAz1L/WWXQtEfw1GpIWmuenH4lrrTMPFKJ33teAhQn
         c7cw==
X-Forwarded-Encrypted: i=1; AL+hErFnvdVzw6PoYWlqSyGzVU6jqPXrXH3Iywo6FNB8/ASSvgsx6MD0+2bsPOJEklmyPBMF7P+Gr20=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WQWRpb4C2mBaKmcMVQFJzdczGFvZPAYKYVUSst+mObg9A/lhP
	hHMbV+bhezfvxddb26euaRkismxagblKF38NCnWMVDbvCBN1TydRziUD
X-Gm-Gg: AZFdTZct1rWzPBDEZXuLOE1Aege13C3VscMkyUnzh0YK9n/MQpF90I68WC+dQqPS0GS
	X9N/EYmXDR3h0v0GOwVYRT6H0dL69A4R1eSfHK3Vf21SW5NcR/6qGd/clrOkMRjw1OL+MO+pt30
	xvV7xahc67xZckRCfoKDPpwR/baJ1ZmkrqanLHk1UzXmFp6+AC/zfmQz5nCfPeflDMFSMtWTXgG
	ZOr/2FQ1UruDyz7yKPXEiHjJuCkSGD+mePT9CcB8I66jBasPLv884x48HimUuP+HQ1Xw6sXNfWm
	0XGe2CsnjOFfGDNr5ry6vpn2rr/nx2vtNruVAD/7IOgZv43IooBFr8JPHRV4eI+N3AHG6/O6bLM
	8k5QrsBho6TYcT8GBnjzkzndwUCMKuT54TW+UFFJOAdxhpZAH4X+1jlbLQZMpgtWVWRKz8brEEV
	r3idXiNgMKWql8qmYLFHASdoISL+4Ui/96Lq61E26uazXE8hmfgqZY0D686h9qfI8sKuOwIhDi9
	BBGdA1r7DfmfW6tKc0/Q3TXjx0IsCS2Phz/OhRGDp9PsIU74qTFWciCPgtiYSfpfLJvWrJbBXOM
	RXSPxWczTYzN6ASBEkky7QNrM1oL1LLQmxDaC//jQxGT7eY434A0FE8ZFFxCaGVJDyL+fEoaXqZ
	u2HIo4cnkdNnfyH/9yJHrHWPr+g9NNFUh7gk/LtWJsXaAHFE=
X-Received: by 2002:aa7:921f:0:b0:8e0:2018:145e with SMTP id d2e1a72fcca58-8e020181ee6mr3722931b3a.43.1796626887081;
        Sun, 06 Dec 2026 23:01:27 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5301464b3a.23.2026.12.06.23.01.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:26 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Mon,  7 Dec 2026 15:01:10 +0800
Message-Id: <20261207070110.2593457-3-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207070110.2593457-1-shunsheng1218@gmail.com>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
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

In fec_ptp_enable(), the PTP_CLK_REQ_PPS path sets fep->reload_period to
PPS_OUPUT_RELOAD_PERIOD before taking fep->tmreg_lock and before
fec_ptp_enable_pps() checks fep->perout_enable.  Requesting PPS while
PEROUT is active returns -EBUSY, but still corrupts the active PEROUT
period used by fec_pps_interrupt().

Move the fep->reload_period assignment into fec_ptp_enable_pps() under
fep->tmreg_lock after the perout_enable check.

Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on net (x86_64 and arm64).  No physical i.MX FEC
hardware is available; verified in x86_64 QEMU (KASAN + lockdep) using
fec_ptp.c and /dev/ptp0 ioctls (with PEROUT reload_period=100000000,
unpatched overwrites it to 1000000000 on -EBUSY; patched preserves it).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 22a24c67c5607..0186c63199c75 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -140,6 +140,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -546,7 +548,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			return -EOPNOTSUPP;
 		}
 
-		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
 		ret = fec_ptp_enable_pps(fep, on);
 		mutex_unlock(&fep->ptp_clk_mutex);
 
-- 
2.34.1

