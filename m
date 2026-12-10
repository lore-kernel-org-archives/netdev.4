Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882999;
	b=SJ1RmN3Joo0gNGT90pdHYFGFzYA7QlP6iR7YZrIN1O1RMhWi26/jn/JGMD1tY7TYDuTm
	 XJji/7Nva1VS+7quXUJFjlNHj9c4uwpi51S/5UQJDYJ6JtZCHCBuvZz0DKL2RaOWS3z6D
	 uR7oBylrcvW1L50O3w/WD68j3oDd6sOW63JKOoWMQIMRhId9tyTQrB7Xk6FkvRG/rcpC7
	 s23bypLKcWvbG3DkNDiHT2rckT2IkucfKTSjv+r6/kwRp7PCYkauqbd8VKRoMt8bbwHOS
	 gXaxvQdumP1F+tfDtg4963n0aPo7cAcghUutw0C6cwuM/W3bO6GJKoYCEwdxZewSc7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1YGmoSsA48kn0/MPunov0q+X+5q6mtzq8+WjLqddbeU=;
	b=uZ1pC9xfYbiOhc9TARuWnCgL/JoepWex0JeFhfOJZH1r6MwNrTyOGYxy3BDMkY0cIZiJ
	 /GLNQ8lTP9HdZw5wAx8sgVD7R4fszhuu/YLwgZYIM5oELAbDCSqfhbWIcwqQ6mxkxOYaB
	 I4pQGfhmaRQx0V/45JVneqeI0Hanh/PX6xgU7CihP5rP59zaBxqLI0g5sgCN9aLmpBLHp
	 qCtivPLKksRXp7N/vA+biIhR9tMNdtdCQcQqD8AenfUeJ85tG45CTi68g54e2siEWcoRC
	 e23yyxEj10PLX1kGLtT4jym9d01VEGUJLkDvXwqyHfOLgSET4OxE+FT1l004cbPOZHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ieTRIZlf;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D752A606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D752A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ieTRIZlf
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e62bd929acso118102b3a.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 22:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882998; x=1797487798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YGmoSsA48kn0/MPunov0q+X+5q6mtzq8+WjLqddbeU=;
        b=ieTRIZlfaNjkSjIeIwI0YeJh+2hvwCt4dh0r03oA9+Dma8SlTiRW3SVBNaOKvUtGFe
         fKTpNZ3in7x/lD6YaFPPJo/wh1hqYa7z//xDxAlmr6bbnPZ2OjB4NMtUMUFEKR9A8opz
         trE+JHUq/Itmcpp4hFZf5nk1T3bmAZQHKgNWGq7cIpRIKxOh+iKcb34DrA2aeuQTWice
         08Pu+E7NCm6SO6H5g4KhcoF7q9ep840G4DnlJUbd6IAacjLaGYSlIaxObPEuF/+nguG6
         3CpU2MGJGUI3sP9zgaV2AuqeFlNdv7zQ5BGF55edXtoCDZjiSseLZZIszD+d2uxGIAvW
         CwfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882998; x=1797487798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1YGmoSsA48kn0/MPunov0q+X+5q6mtzq8+WjLqddbeU=;
        b=rI+N8LpK0VHvAqyg+/fDJQ+RzG4YbEu/E8fjYskPFy/jzvTr0dZAk+FZze4HWif85J
         LSX1jEBPXMRwDyHzxPs7UZXymQfgyMxqa+j9ZRoA0LovckZyDhzrVcfjuHceOPNrztpd
         fXX2mBbtth/D906NgzVq3OBEA6/2go13hoCqGuxozx9OWtxlLTqoLYC3RgSD41QQMbsG
         c/JP2Ma14JaY6c0+8kDtmsRX9DMBNpXTG8h1HN/OuklMb7n0ioWSMfUuBzRcoi7qIzm/
         csxuCMkUw+LBK0d4qPTFxvaBCsFVFCgx0OOlC7q3gFJRxz4JA6t7uynOIm17FeNuueaR
         +S6Q==
X-Forwarded-Encrypted: i=1; AL+hErG+nOoqFTFSIne3+c8DrcoENmbV827dW8Q95kTEIVpAkjNdxmVGgWMzDLU9jJqzN2a4pfY0JH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4xIh5Ndi8XpH+hNb6zEjkt6psqBkCjVtpZFC1EgJTml7suhTN
	Brzu9+Idb7rtOmQwQc2qnnBgZdfPEMuIA8ygubAt7A8KsKi081N9uKWS
X-Gm-Gg: AZFdTZd2H3Fly8/KEtXL/eWpjCjzszLlRpeXvJyaNUaikJkMY+n7VU+b0qSr3pSG9kl
	f1xwZCUXdkWPBiyz88F0FbT0wHwzE+kV/e1qAWSMCtFGmRVZCF4RmtlHiDR+RqJGwNsLtmgzKbt
	8Na+S9gG2i5ETlX3RJE2oxAi3i+MUUhUu2J+r/T7kS2r7ZwLETqNsMOd625CQAwJ8oFKdP8v06F
	4UuYwh+qbg9pw+tFq5k3yu2LvD1UwOPO3toR42RCiw1EOLqsuwMjmHOlmw4/H6mBGDWcRuq/IeM
	mJj5BUu+W9lJzfBQ1ggqKHW3w+Wm1PsgVwVo3K/u+QUA9puUywD11j6XqQYkCtU5RM1kVQysaOR
	mbwZ65PoWcXJ8kmsbLO+lge7i6EIpSARU5yBk96etaayDkFxeB1vC+lhLgvmyYlVgmCmfebXh/U
	Vip0dKTAty5c5bYr8926Ng+JUUk1lMJEEhByMvsice7PbeM4gBFtapGjHBNaUtMqdZuyyLZBQiK
	+sdVFiWAKD/yp9laE3bQFzp4X9eA9N1xOQb7BwhfvBCAAAue1CoI0A7+r1zal2fW5JEdMIqK/7P
	7NFgrg3sSkFlNCzwAn74u3RDonThabOeSDLPlWrNUi37z525t90yUH5xE1B9lJnjrguf8l6Q/hr
	QJtAYGxdZogaB10cvBpDppeP3vBDtVF7+uulXa8NHnY573YI=
X-Received: by 2002:a05:6a00:4c14:b0:8e1:ee85:22e3 with SMTP id d2e1a72fcca58-8e4ff9d0196mr5323990b3a.44.1796882998076;
        Wed, 09 Dec 2026 22:09:58 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035705b3a.0.2026.12.09.22.09.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:57 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Thu, 10 Dec 2026 14:09:36 +0800
Message-Id: <20261210060936.3482778-4-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210060936.3482778-1-shunsheng1218@gmail.com>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com>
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
fec_ptp_enable_pps() checks fep->ptp_clk_on and fep->perout_enable.
Requesting PPS while PEROUT is active returns -EBUSY, but still corrupts
the active PEROUT period used by fec_pps_interrupt().

Move the fep->reload_period assignment into fec_ptp_enable_pps() under
fep->tmreg_lock inside the enable branch after those checks.

Found by source-code inspection with AI-assisted analysis.

Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v3:
- Unchanged from v2.

Compile-tested with W=1 on x86_64 and arm64 (0 warnings).  Verified in
x86_64 QEMU (S3: base corrupts reload_period 100000000 -> 1000000000;
patched returns -EBUSY and preserves 100000000).  Assisted by AI
(Claude/Gemini); reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 9170df7b4cb83..262b2333443ef 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -152,6 +152,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -553,11 +555,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 	int ret = 0;
 
 	if (rq->type == PTP_CLK_REQ_PPS) {
-		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
-
-		ret = fec_ptp_enable_pps(fep, on);
-
-		return ret;
+		return fec_ptp_enable_pps(fep, on);
 	} else if (rq->type == PTP_CLK_REQ_PEROUT) {
 		u32 reload_period;
 
-- 
2.34.1

