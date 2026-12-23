Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031100;
	b=STkurVHTRlNEvX4P7CKRGuKuwkqVqQ9t3uci+5gXisVL7v+H9KR7AnTBaQerOyCTkXLS
	 SYvBvyXKg9d76swqzJ1L/RFnFNsrJodyoFsDYEU6uvoP3yR+oeYCufblsPdNSN9T9Qkmj
	 WjlFYLVLEU4t52ExqWCBlXeNRVKjtrEL0GAuerRuHCKUx6slKv+dJadVm1yLr9DQunAWA
	 W54/xoRTnMrVl/mI/GXW/oAYWlyffInx/pkbGFUI9XVl2O8h40KIvyQNs0GDXVo/jQKNM
	 1bBiIT/MC1+CQpIeM60mzTW+fzmhcY7CAwbmvx7ORHbmg/4ACvACShLtB0/QEq1eAFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fde0Tnue97WANPv3CW9JJnoUG+25bTsJAAcE/wEKOUg=;
	b=a0/wfUZhh8Mk8S8BQEi1LlmOTBBHgHPmLA8Y6nBmth3aGk2gsFSPsNLe5bGw//GCwjQh
	 zJMF1MSgh37uYqMuDRxxV4IZSHLue6F7TGzkDLF6VQPkRyOAKJlRNvKkp5raofmcs6GIO
	 1V4KtRVNocClTRVTSHmLmqFZol+ISPx/M/EmC8oRAXBTt7o5qFh4V1PWxVtJYtkoZI4Vx
	 MvWh+kyCDfEoReI/zrJ8XfpZ0WCpUzccqPqF++NDl5SsP4zeb/PVVG3ebZ37pFszkk2bS
	 idLsu7WIqaRLrPxgtQOJSwMcOft5Eb/W0K+dKNAbdD5c78Dy2uuTnovZtBfNNh0RLbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i5o5yo/h";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33ED8606A681
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33ED8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5o5yo/h
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso869724f8f.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 05:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031098; x=1798635898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fde0Tnue97WANPv3CW9JJnoUG+25bTsJAAcE/wEKOUg=;
        b=i5o5yo/hHM4OiSkf2rhAhQ6Kf9wsWAo7D8FB77HZHFkfIkEYzOWtC5TQtSx/IBMwiV
         kb2LLPVLTyvooaUDHFA/nVfejw288pqAtAeemi4/n8R39DBQjsd+V8gLT6J75m646eQ4
         0bBxBuQw65hgsXWb9udbjecxSNSCJo/qW2BZ6Q1q8EdYXium2h5M7rteBBt3zGqbTWW2
         qWdlnIDToKWQ3zrNkh6SWH3bQ0kFDCfqyjbwuKeXjiyKJzWjBKdm6Yg/tUCPxlQh34PD
         sxPQbbjHFu+HbTNJTlkbxrNPM7Bcgc3VQnwBlEVPEZB8Ru678z2un7ZcSf70d6B/t8dx
         ZiXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031099; x=1798635899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fde0Tnue97WANPv3CW9JJnoUG+25bTsJAAcE/wEKOUg=;
        b=aNolIAKlfoRV9bs9p2l+RrRCcOETtmnoW3n0am81Dl1CSBLH+aBgLeo1hzFq8/kTVa
         WVzxMWoGr6f/aSm/c1fhQ+ukEAaFNaVf3QuHcgjKwyrwrYSr1mkKixN0HQ28Mvkv9A6u
         EzExpM1TpJCRYTstomgzYqLj6p2zuMfyqB+RW8km5vdNVSUCCOwZLP/BjPmsLdoKrNhd
         xe473DtKHlP4Rj/i9p3OIFJ2INrVZkycCdMmPXfP/qU3FOMOqH3vgVsyp7H95tPMxHkq
         X+6xjAAaEf1XRkrIWWCLRdOxcE0vpN5nQrQiE/R4b489OT67IAAwVezbotQkyClr74TD
         69BA==
X-Gm-Message-State: AB4q+uHQnRqQtUtidLn3GTqIoQ2sYZ4KgEBJ3bSV4sulmiqpmkTSG+T8
	MPQRi8cLR82Sd1SkBC9HRHRcwHn4MLCW6QM92MzdGpb9FR+BbQZekNUc
X-Gm-Gg: AZFdTZcZId5Ei5wJUCFqhqEpqrbr+ASvmxdhvbubCKWVHOEcyneKxKd8pL1hNH1ysTG
	8ofco27mV97t3krA2GmICVodEuJ31nwwR7y9ZDd3SF7zbqf97Utl797FUfknnHgKuemY6EgdTvp
	Ks7a7A+MBCwcv0HvmmNJkse+GVOsX3HRtZ9+mTxoOvQU9w57r1qtN2vzdr2PMYzEDFY2AD5aX0G
	3lQ2IoiT00BOmbztO+0CTQl1VDhbkNZJu/IbaQAVJ9t4TUgNZCs+CoFJBbA/DE8lqrcrgmRKXxO
	sarMyRfpSL4wxYxuJYDdmY6dCZ3cfokflwUg5Wt3LD6JWuZR/oZ0duvcV9gAvsFOIp0Aazxn7Jg
	lsNgkEtG/ezD5xCsdoRO/VDz8+9GxBruT5gXsKo7V7xhAyoHe6UXS0/vVqF2q/nFScW/FZf/Wy0
	AaMvDX+X8KEXbTk3ZwX+8ApkEjvh7yb/HmynhuGnTIrARoaQ4Ya2ySR19mD5RAgQYN4INqqsMzN
	Lngc9qaCpouiVBKdwYEdIacng6fOgPISYluy3Ytfa26/gdh5fa21Jq0/TlPGp9s7QfevM0fK7o4
	julk9ARkKajQvgl3Fvj+RHhKHwcOjgVO0DJv4uNacDF19QT20G0GCT9MbxRsMrKHy29JDg7YbSG
	gKSWDlGAU54Q=
X-Received: by 2002:a05:6000:250e:b0:4ef:d2bd:724b with SMTP id ffacd0b85a97d-4effbcc6ffemr9825521f8f.30.1798031098581;
        Wed, 23 Dec 2026 05:04:58 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ef87:d8d0:a09f:89b5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm13885302f8f.48.2026.12.23.05.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:04:58 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Wed, 23 Dec 2026 13:04:23 +0000
Subject: [PATCH v2 2/4] clk: renesas: r9a07g076: Add GMAC1 core and module
 clocks
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-eth_t2n-v2-2-be26813350cd@bp.renesas.com>
References: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
In-Reply-To: <20261223-eth_t2n-v2-0-be26813350cd@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: netdev@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798031095; l=1661;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=bGq9WYs8oUwE4P4N9RdDZYKOjdkj3mzyaEcOFwUN1TI=;
 b=aI7yacZi9EGRhR6ePvnSjdeO6ZhNVtjomXrLmcEKdeN6rRH0lxBLFqLb+GY7kSUGZdY4zhbsH
 3FJNZRua78XAeuVIGVWjwnr/P49/NpOlg/GdDUyl8xxQNtEGFUVUXbp
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the ETCLKB core clock and the GMAC1 module clock (MSTP 416) used by
the Ethernet MAC (GMAC1) on the RZ/T2N (R9A07G076) SoC. ETCLKB is derived
from PLL3 divided by 8, and the GMAC1 module clock is parented to PCLKAM.

Extend LAST_DT_CORE_CLK to R9A07G076_ETCLKE so that the newly exported
Ethernet core clock IDs are covered.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v2
- Rebase based on [1]
[1] https://lore.kernel.org/all/20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com/
---
 drivers/clk/renesas/r9a07g076-cgc-clma.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/renesas/r9a07g076-cgc-clma.c b/drivers/clk/renesas/r9a07g076-cgc-clma.c
index ec2d8a11404b..c70414c464fe 100644
--- a/drivers/clk/renesas/r9a07g076-cgc-clma.c
+++ b/drivers/clk/renesas/r9a07g076-cgc-clma.c
@@ -28,7 +28,7 @@
 
 enum clk_ids {
 	/* Core Clock Outputs exported to DT */
-	LAST_DT_CORE_CLK = R9A07G076_CLK_PCLKM,
+	LAST_DT_CORE_CLK = R9A07G076_ETCLKE,
 
 	/* External Input Clocks */
 	CLK_EXTAL,
@@ -111,10 +111,13 @@ static const struct cpg_core_clk r9a07g076_core_clks[] __initconst = {
 	DEF_FIXED("PCLKAL", R9A07G076_CLK_PCLKAL, CLK_SEL_CLK_PLL1, 16, 1),
 	DEF_FIXED("PCLKH", R9A07G076_CLK_PCLKH, CLK_SEL_CLK_PLL1, 8, 1),
 	DEF_FIXED("PCLKM", R9A07G076_CLK_PCLKM, CLK_SEL_CLK_PLL1, 16, 1),
+
+	DEF_FIXED("ETCLKB", R9A07G076_ETCLKB, CLK_SEL_CLK_PLL3, 8, 1),
 };
 
 static const struct mssr_mod_clk r9a07g076_mod_clks[] __initconst = {
 	DEF_MOD("pclksci1", 9, CLK_SCI1ASYNC),
+	DEF_MOD("gmac1", 416, R9A07G076_CLK_PCLKAM),
 };
 
 static struct clk * __init

-- 
2.43.0

