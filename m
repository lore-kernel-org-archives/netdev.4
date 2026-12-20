Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755887;
	b=BIi9EuKAabxfzWUx6iXgUlsVOkY0//Az5KYRnGXS3yb/C9Kxdyct410DxGgzLEeB96I9
	 VG4CylruK6KMPGkhtqQb/ar7oGLxkxz2YKoVZYRdb3MEcKsaI4NvuZuR7oEMWrJ8J5eRj
	 l1kIWaaWtVqT7Ac4MgUborndCpGrSNQgdk6SIgj24gokpc7vHZ/bKIgdHGHWz6bqHS0u0
	 NHrTfKCL7vwFw2hzylpAetPXu0/F/RuNYJu5V6nUWOvv+yFK6hMK3Z9R8jKLupA9VbxKJ
	 q+Ws2jAe9DOEaGcCVxed8ff6kmPbpFSPa+VKJr/7Te3YzULKYCNTmFON8lVVBNUIqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
	b=np5nWQowqgDyKVGSeAuYpJSpRFQCAsHRInpJL+Qg/6WzxRVylpCwxh2kS3Sv+WGw5eHD
	 L0xfHW/37AzwKiZCK6OUe2+s4hnFcTZ5tDu3VP5+dE3RpmT6ga3jNP2wWwdosU1mtbvz/
	 QP08q/crg4hffAGLulpgUg2gh/ckSaFqOXrRK2nUk31mD+uecVwquM/QOrfuK3GkagmEF
	 QKd0RjErqQ06aFs/mmJXWBTuOp6F5qijzjovOizRLAe4Xam5fzt/Pb86IBpzxPTvyXGGI
	 EHB0IxVj3Gi6DUWdWvy2XXDV5pdVpkpHaDm+7fwn0ZNZEkmzgCxWACxJH7g6KkdiZ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="vs/1Eg9n";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7509360A261A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7509360A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=vs/1Eg9n
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f5a104417eso3327145ad.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 00:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755887; x=1798360687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=vs/1Eg9nOHiUvLlcHXuVOy27gCRBh0eTKUAPFVr105/GhG1QioWxWbN6HMEMz6x+eD
         IlxB4eqtbg1CN06ZRnGpcQAVHKZB2rhOWXtFbuLUlgl29s5H3n3MFAbRtzvatXAC1UkP
         Nx8wgDaQLqBNj+CWWlPjjw7KkIt1mTWtI4NImfD7sKx2ApqOikQ2vwz3/6ait2xZJ+DO
         X5nM5dvjVZKQadi17xn+29JAeS/FY2/5NHTWXSFkcSn+xfPx3CpD97PFI4m2OJ2lUDQD
         OkWa8b3K0y0uxpgOH7/ffMrbiUV83VESLjDR/LHQUUnBsyz5tZkVcjUlGfYb1skzM51s
         N3gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755887; x=1798360687;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKmBQyRrTCtqfxFe4eAKmUFgjuvlk6OctHJAsri3qDo=;
        b=peILGDvzlORVFMEM9LysKuL0FbKB9UIW+2kqaImVjnUzRi1ydHHRF8PPlaLlTU/IH9
         G7ayZJMG2TCgH2ZhullyV7ulsCHSoYsbhUJATti4mAmy03HudU4rkqnFMp9/UUzy8Q9I
         QZBoGvu9yK+VZ15RuJsqkbH/OiiBJuTpXTekYfHh9da280zxd3U8BCU4xIyqkBcJPVey
         Agaar/DiIFVFKMcNBGl+wXGFuzV0pd9QQ4zliR5t9GMq9nVKX2GCq1acmE4hdi3bVpTs
         XK5pHsWNvAf17iVqDUEnrW8FIz+WLl3vO3axPWIRymeQtGN/m/D8wTXNtnPck7hDfKry
         dJfQ==
X-Forwarded-Encrypted: i=1; AL+hErGApRpsjRB0I2CCs72T0IvbwjlNZPKy85kwwcIq1LBqhvmcq4DmQ0Z/h1KbBuHTwM/rAh0P2g0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpML5F7ibrxEALz2TYC2oBOtbmWXazbR4HjjaLWFp3btyNOobD
	ktonZsspQ9zkkGLGvPPBxHXGMiW5folD2332/WhQ8tqPpaARqfSlwihmkTR7e2Il2N8=
X-Gm-Gg: AZFdTZcWlsWuvK4pM1Lt5f39mm+dKFeT9IfG81lYsYp1yMwdPeW6uersWmpaoQfJLzG
	phjnpyagYKmhFJlz0KsQ2epASeH3N0DaCP3L+H6VuFpY0aoa0K7R2ZqG79XhlruV+v4NtNZ+5ET
	IpX1v8mq9p4tkrVNLTRLiYbJdA/Zi+sHkAQrSl+VJbxgGPFMuEce1wudJQXU4wgDO8YkllCE8mV
	EWHRE0AvXM/KPMxtUryEwCnvTGK/vxmMpO8DvqEitSr0uGHQsFP+l7CpOnOO7kyHDGDi4SSQXay
	LhvCVOViKsvsvyh5LNncE5VDkStIyPyjYf6LXG/c3SYlsHfmQcIdz7vIwbz2VJyHVEiIOKmiqJb
	2ykpntQB4wHc1KW1brujSIKfYpqjl+026N1uupf5tPmVFBNyy4wnFF45AG8UTgweo7TwspMYKBU
	F7JdzzL0X0ZeJFkp1ssv3iSxrir/4gaLPuvvebA0PzcsQQW8KYgd1xr8o5gsimq1E8o+A2B6x6L
	9ubj9DgKFbqz6bUePlZBPVtsFZy+Pjj1o2iyc0eCIy54ZQxDQhhjdZtOrTdn66OMXXUKP/hAaIt
	ekC07IFPVd2C7WhfBvNfjgGMdLUHtBey6LzzFfRh76Lr7dZYeqRo2ZbGcRgm6vZHZU5/s2Tz55b
	ye/7uh8vM7YHeRUQHS+JaJEFjHM+GjG81vUE=
X-Received: by 2002:a17:902:e80c:b0:2f7:1927:6d66 with SMTP id d9443c01a7336-2f719277960mr7116365ad.29.1797755886932;
        Sun, 20 Dec 2026 00:38:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 06/11] net: ftgmac100: Count TX stats once per multi-fragment packet
Date: Sun, 20 Dec 2026 08:37:57 +0000
Message-ID: <20261220083800.1-7-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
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

ftgmac100_tx_complete_packet() incremented netdev->stats.tx_packets
and added the full skb->len to tx_bytes for every TX descriptor
completed, overcounting packets and bytes by (1 + nr_frags) on
scatter-gather transmissions.

Only update tx_packets and tx_bytes when completing the last segment
(FTGMAC100_TXDES0_LTS).

Fixes: 6db7470445f0 ("ftgmac100: Add support for fragmented tx")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 4619678dac1d5..dde3ebe055627 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -694,8 +694,10 @@ static bool ftgmac100_tx_complete_packet(struct ftgmac100 *priv)
 		return false;
 
 	skb = priv->tx_skbs[pointer];
-	netdev->stats.tx_packets++;
-	netdev->stats.tx_bytes += skb->len;
+	if (ctl_stat & FTGMAC100_TXDES0_LTS) {
+		netdev->stats.tx_packets++;
+		netdev->stats.tx_bytes += skb->len;
+	}
 	ftgmac100_free_tx_packet(priv, pointer, skb, txdes, ctl_stat);
 	txdes->txdes0 = cpu_to_le32(ctl_stat & priv->txdes0_edotr_mask);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

