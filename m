Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690818;
	b=RwWNvrJEMxWWIXKAbd9F6or76W55Jx1sEi2nkeaXMUlr73iSkQgVctaPFYt8/4NrflSi
	 mWnXu7bRJZgraXR1qNZ3n8qvXJV5gBRr6LmwgXuxTwEPVfxSKFh7ION7dBMFAE8iu373x
	 3oOlKn5HR1JbQNt2akbjdv0hmu60bLqa61CRW6MySPva+zq7HyyBDQmkZFu6/Sa/w+3+Y
	 l2pQhMFPUN5vkgTBQUcGL9PksKeowKmd7NRfCUbZfizmPHbQzOcXDhO++pemb9dhpw7ai
	 i5kGcFdtE2kRfFDOzr7atXzw+nT3iC3yNbL4ncJ6WSdXg6Sprx1UaC/xN5bSEeK0Qyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i234lGIPJseErpeA4r6CmSpig1ehVegHSn6cmxMkimA=;
	b=c0T55D0mAWJS5ncAZBxLXBSGsf7ntMIJnUaBROMlcebNYg0rI+MTRL6MRPw8RWDUx+M2
	 2vEWQC+01A/CfyQc1v5q8Jm1Xp14JMv4kylg0yI0s0sc04fV8rF85EL+O9Bl7sX0ReJeM
	 dieXkjqvmvQ4/8gBOxocPq8L5ropPvoOhigE788xyq2Ni7OfN3W4hB0BFW9J4Ydcp3fja
	 eIkL9RGAOOwAAWPO61h+rj/z01j/zoO/EPcvwkEHB91NTyKbTjAB5XwlY3fCSPtGY+O8q
	 Oc/NvaJ2WbUYRqevcuqx35nhO2QG/zs8mMnDcH2b6SptM3ggfyZqyhLNZGxivGUVrsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WpaS/zW3";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C3B606A684
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C3B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpaS/zW3
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1494206c88.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690817; x=1798295617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i234lGIPJseErpeA4r6CmSpig1ehVegHSn6cmxMkimA=;
        b=WpaS/zW3GH3ueb6OCCeVVxlrsE76aF0Swn/o1iwmzauYW7iSVIR9tJ9WjdAzdpuEJv
         MIGMJi3lHW9cZ9/xWoJnRlWq6m9xkE0BFKY0WTowAMGk27/oWoWhIjBabN5hmAEWuJIg
         cxaVlqIvc7ZCSu/KpCNZoZ9Prhq5LLQiGCVgELZ5VfbviUfuYxMlj2j2roEch1EBPqTw
         YNXjW9whBGa/sF4AErqtJBt1Gu83H7deYCD6PexSLX3MEqqo1f3jFmatmu4oPIMjQ8ql
         dYDHi4ZODioBDFRdu+z9LjpJXRrnrmC3Auslbs/KwaKZm3sI2n7Qrb3rjPkq3fRYDfEY
         ukrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690817; x=1798295617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i234lGIPJseErpeA4r6CmSpig1ehVegHSn6cmxMkimA=;
        b=fZlvbFqEMiSlnGMRIAndRZQCwn+akmx959sbZLvHuD46Dh3ZsyezgaqsatZw+cTR4X
         uLWN1MxjlNvMxnGm/x7Sb5AQWM9CRP/XWTc8DnjwBuU6ZB71lrkcBD2/TYUhGSPXb0ug
         tpdZf9hoUM4NulNO+58zDKrFmtQsDMmEO0Re79okllBEyyx8vp6E+EL14OO9pG0duE7x
         dxbdPLYC0ua1tr54ZAID1WTSx6xIFkWCkf6tpBzWwa/uKJ2elkIYHeAVWbxuczaPhecP
         UET4zzebmgsrKfG22bzyBgzgukcAdyixKVDnrn5ugZkbNjzkPR9WbzEAADndyOq+ITnW
         1gVw==
X-Gm-Message-State: AB4q+uEPA3bIOuPt435z/yFrf10q5IGujcJoVdmQbKdawog024MQrn9d
	4yjaKWPIViHwbZ3fQyLYs4dvkvA59Aug6/jECBVsk68lFxA6+ds88hh665fGrkFD+2w=
X-Gm-Gg: AZFdTZdVnTqWWlqpnyX6EtAQENQCe2FNcmh3lP/0EIobY378x/i9HDIC0mC+BMRLLIZ
	rm5plAD3OHTgNVutUkNnnLkGFs1oQ4ZOejiWMVmbvNHjtqOH36QvKjs229Zohj48UWpKcV2LFim
	D/KAxdHwXzIaOjalGS387pfuYbS5r+zLcpqUZWfA81UYuOMe55URHjetkkISxhInOUzPpbzi914
	mTDrHrU9nVjs15bjaAEZ1Hw0SpjYLWtgekb7rgrkNq06Aq++4f57IvFDzXPQL/ekT9evziE426r
	FKR9h/7pNvMF0pp8BPKZseC2Q75Xbvg7fmJ81Ur1E8bEUk4iJ46wZY7TaEoCC2lzTNgrTp0lKlp
	nsh6yPAOELwzV0XhwUAimoioQRXuDaWvAHITlwbV38qMPeI9lgbrc9kCCA5gR3H5nfwPWJ9opii
	MDGVrphjee1IqTZIk/wUDrXI8jeAoT0GvAxIN6jN6qWst92/yANJzIV5KIa5a5S+dMKgZggIfVu
	II3ubEsevQOGk+BlrseeYSFZlwXSXXYJwo6eyKDntDySS/Po8FskLwqvQBFrDb42BNug15Iqlri
	38ni/9TpzrHK7LjLoY4KAflBza6QguejWR1x9WM4T8sWJGiIM0pnbs9NZmUYU8e7bByJ6pt45Hl
	VOVmbJyab1SH1Evtapf3J69tQoGOMwTTEus6m+a5Yt7o5MlhCR1/KDn4BHgwagULu0i/j0LP7u9
	o3qhWxsTjSuD18cTCAakTJvuuHPC+swhrkKDWvS0k=
X-Received: by 2002:a05:7022:b182:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1c14e40a6c5mr1905683c88.11.1797690816877;
        Sat, 19 Dec 2026 06:33:36 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:36 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com
Subject: [PATCH net v10 12/12] ptp: ocp: advertise selector-supported ADVA SMA frequencies
Date: Sat, 19 Dec 2026 06:33:18 -0800
Message-ID: <20261219143319.46964-13-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219143319.46964-1-ahmadexp@gmail.com>
References: <20261219143319.46964-1-ahmadexp@gmail.com>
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

ADVA and ADVA X1 inherit the generic SMA frequency list, so DPLL
advertises IRIG-B and DCF77 even though neither board has selectors
for them. ADVA X1 also has no 10 MHz input selector. A request can
pass the DPLL core's capability check and fail in the driver.

Derive each ADVA pin's static frequency list from its selector tables
and allowed directions. A configurable pin retains the union for input
and output, including 10 MHz for ADVA X1 outputs. A fixed-direction pin
only advertises frequencies selectable in its direction. A fixed-function
pin only advertises the nominal frequency of its fixed route, if known.
The generic FB and ART capability lists are unchanged.

The v9 Sashiko review identified the mismatch. An out-of-tree host fixture
checks ADVA and ADVA X1 capability registration data and DPLL get/set
paths with modeled registers, including fixed inputs and 10 MHz output.
No physical card was tested.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27470199/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 68 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 60 insertions(+), 8 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 85cb8885576c1..c5c144e4eb6e2 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -312,6 +312,7 @@ struct ptp_ocp_sma_connector {
 	u8	default_fcn;
 	struct dpll_pin		   *dpll_pin;
 	struct dpll_pin_properties dpll_prop;
+	struct dpll_pin_frequency dpll_freqs[ARRAY_SIZE(ptp_ocp_sma_freq)];
 	dpll_tracker		   tracker;
 };
 
@@ -1491,6 +1492,12 @@ ptp_ocp_select_name_from_val(const struct ocp_selector *tbl, int val)
 	return NULL;
 }
 
+static bool
+ptp_ocp_sma_has_default_input(const struct ocp_selector *tbl, int sma_nr)
+{
+	return sma_nr == 1 && ptp_ocp_select_name_from_val(tbl, 0);
+}
+
 static int
 ptp_ocp_select_val_from_name(const struct ocp_selector *tbl, const char *name)
 {
@@ -3008,9 +3015,60 @@ ptp_ocp_sma_adva_set_inputs(struct ptp_ocp *bp, int sma_nr, u32 val)
 	return 0;
 }
 
+static bool
+ptp_ocp_sma_adva_has_freq(struct ptp_ocp *bp, int sma_nr,
+			  enum ptp_ocp_sma_mode mode, u64 frequency)
+{
+	struct ptp_ocp_sma_connector *sma = &bp->sma[sma_nr - 1];
+	const struct ocp_selector *tbl = bp->sma_op->tbl[mode];
+	const struct ocp_selector *sel;
+
+	if (sma->fixed_dir && mode != sma->mode)
+		return false;
+
+	for (sel = tbl; sel->name; sel++) {
+		if (sel->frequency != frequency)
+			continue;
+		if (sma->fixed_fcn && sel->value != sma->default_fcn)
+			continue;
+		if (mode == SMA_MODE_IN && !sel->value &&
+		    !ptp_ocp_sma_has_default_input(tbl, sma_nr))
+			continue;
+		return true;
+	}
+
+	return false;
+}
+
+static void ptp_ocp_sma_adva_init(struct ptp_ocp *bp)
+{
+	int i, j;
+
+	ptp_ocp_sma_fb_init(bp);
+
+	/* DPLL properties are fixed at registration, not per direction. */
+	for (i = 0; i < OCP_SMA_NUM; i++) {
+		struct ptp_ocp_sma_connector *sma = &bp->sma[i];
+		struct dpll_pin_properties *prop = &sma->dpll_prop;
+		int count = 0;
+
+		for (j = 0; j < ARRAY_SIZE(ptp_ocp_sma_freq); j++) {
+			u64 freq = ptp_ocp_sma_freq[j].min;
+
+			if (ptp_ocp_sma_adva_has_freq(bp, i + 1, SMA_MODE_IN,
+						      freq) ||
+			    ptp_ocp_sma_adva_has_freq(bp, i + 1, SMA_MODE_OUT,
+						      freq))
+				sma->dpll_freqs[count++] = ptp_ocp_sma_freq[j];
+		}
+		prop->freq_supported = count ? sma->dpll_freqs : NULL;
+		prop->freq_supported_num = count;
+	}
+}
+
 static const struct ocp_sma_op ocp_adva_sma_op = {
 	.tbl		= { ptp_ocp_adva_sma_in, ptp_ocp_adva_sma_out },
-	.init		= ptp_ocp_sma_fb_init,
+	.init		= ptp_ocp_sma_adva_init,
 	.get		= ptp_ocp_sma_fb_get,
 	.set_inputs	= ptp_ocp_sma_adva_set_inputs,
 	.set_output	= ptp_ocp_sma_adva_set_output,
@@ -3018,7 +3076,7 @@ static const struct ocp_sma_op ocp_adva_sma_op = {
 
 static const struct ocp_sma_op ocp_adva_x1_sma_op = {
 	.tbl		= { ptp_ocp_adva_x1_sma_in, ptp_ocp_adva_x1_sma_out },
-	.init		= ptp_ocp_sma_fb_init,
+	.init		= ptp_ocp_sma_adva_init,
 	.get		= ptp_ocp_sma_fb_get,
 	.set_inputs	= ptp_ocp_sma_adva_set_inputs,
 	.set_output	= ptp_ocp_sma_adva_set_output,
@@ -3392,12 +3450,6 @@ sma_parse_inputs(const struct ocp_selector * const tbl[], const char *buf,
 	return ret;
 }
 
-static bool
-ptp_ocp_sma_has_default_input(const struct ocp_selector *tbl, int sma_nr)
-{
-	return sma_nr == 1 && ptp_ocp_select_name_from_val(tbl, 0);
-}
-
 static ssize_t
 ptp_ocp_sma_show(struct ptp_ocp *bp, int sma_nr, char *buf,
 		 int default_out_val)
