Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690806;
	b=iCUwJuj34fin6uaCDFRebN0g035M7AwnJ/fYnfLDxt8wgXvAd/2zMljjNzJtQLILJhB9
	 KXlutdPgEJimMfLAsm303fniUul45wiB1OSHa/6VwfWBJVzUzxoj+iZ4O0D5MnOJn0Vv5
	 5ANb0oa6/rDXVFa6fRpieIIn1UH7NZUjl/0L2+/qfqig+wE9fy6l35HwNf6EBk5azONap
	 PcR4iPloGbh1O9sI4Bzc+Ay8NtCci8kfdNiqrvb1veVnJNQCmm2zr9AYTOBH1t0jl9SF8
	 mlKCJS/OI4zciLqqqPm1nMGyEAjH1L5B+4thLklQsPb6osJzaTeK0DsWHI8Mq0DaitA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CU5f7iIxlXomJFY8ZgheirWjJfgDeFOxVwj0WsanCK0=;
	b=SEJsDbN3kvBkPxuz/Pak1VjZvZOCpRYFRj9kJiKOOia6LYegRqty/b24CnYThl48BNsw
	 Fo4AdBdclsMKe073uc1hDr26yB17gTTrccOghMfIioVAFWq2zeWXTajh8whC6VQEctI2G
	 mftCS+arjrw1Udf8aW8yUoMtfON8Dpjvjty5yhgN60BMyq66HGFfT9BP/OAxzZVyN+DmX
	 joS+HJF2RhHEXBtBa+wRrxIkxII/ypuj4wPCvB2VHTAISql54X4+/DpfeFxzwsFNld/7q
	 rONAI2SpXTDzUd7yvVVdjHvdxBo+zsjl4WYAK98z7mnf3PqdwoMqOTDu5Z1yzJ248zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pSkpQYf/";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F5F606A68F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F5F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSkpQYf/
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a43c0b706so4659058eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690805; x=1798295605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CU5f7iIxlXomJFY8ZgheirWjJfgDeFOxVwj0WsanCK0=;
        b=pSkpQYf/mOgyIIPZ9tDD18vgV8a8qaBbfK98SrMnAb4rgTxwB/e5QvK1272hOD3umU
         I/ILuZuyPO9qnJCceVjhO43q7M6lDrE79UcQAbyZfSgh/bqOPBaFsu/8gp5z1GP0QEuc
         iAatfmIHCsMQWvN2PyWDanSwEonS/VsywpFTdVnvsdVAar/JIy1Xo2S7Zj2sDKNlZ5jB
         96KzZt1J0iKyNWsU+k7KxaHPp4rrlKegpaZjBWk8wtQ5Ewa7Vp1OKZ/V6ervIySwfBVO
         QMBaN8IS+FBOdQO2IYtLftqWRnsfRaN4TYIB4AC77AislJm9cFHRrEpv3d9tUiPxqVx3
         11vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690805; x=1798295605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CU5f7iIxlXomJFY8ZgheirWjJfgDeFOxVwj0WsanCK0=;
        b=znlqowty4ZyWYO8ISMroOqGb8rJ8K3HFnUc13gZ/quoscPJIA7QCy1I4S6DrZ7dOq8
         +tc619cYDPF/kX+EIYRbfpfVc7/3sVRGiwcrgj18sIO0mE0dGjR4MCaNFRD7AlkNQOHL
         T81+rl02ibMl3i/8dV4lJzzgBgSMU5Bd3xMF61LKO9b5hThTM7Sif+a87hSel267gpl5
         wY91OSADiF8G4WLCcM6NlKF6BRfvvxWmVlxcme788yoRAKfPjdDhTphvb4BA0n6H11Bc
         uB+OuE6JTCHB93RfhEV6rMM4749ueRw1QpMmLGiEJiKh6XhSXJWMxnSC6f7i8+4bCuSQ
         S8JA==
X-Gm-Message-State: AB4q+uGj0BO+h36Z2XgSmg1iX7vuwXGyOo9ktJcJKczM+GNPTLXTdHth
	lbRC7Tp54PZRwVeDrIKt+LPAE6bSrXyS+V2Y/OTgGTppK5KYZUlRna1lSOhHm7XiVsA=
X-Gm-Gg: AZFdTZf3gK6HxO2wYvvsoxOo9/BbWWdKZH1RlKtoWRfYlVUtDfV03tFWcufhDf97OO2
	RFbIQI85ldvs45gOvwxTQiUX9BKp/0jcz6VhE8bxMDiNTO8viiwGzPBA5kAYypeJc+bTkqR+bxH
	qRZL3EmAszdWalww19vfUWq6zmM+cYe3HN2attCuiUffM3Fx26VocxknarZWzR1QhmGFkysha4A
	hkmQKrq64EooQR3lsxsXyk/w2RywK9p738lfHQaSVkS72pnSv1eMz9t1z/pnnzbCWOg+yOu+eTo
	azK73pPmsAEBaOSZf+57/G0iYuKn1zG1Oq+TglMN5wz00dmX5ex7NOGGxqlEX6ycN7vKLUJ/tHC
	3V4uRAHt03FRSmm/SmyPsvhsjdXGWgGDzKjQ8ywCoMkyFR+soafyYMxIDn0MsoBlI47IYTmvqcH
	iiHlXs97LaoOfSYnYuHbDNDzFa3IXSwdJJDYPReUsp+Y7kGUdMHikZrgTJlu2GQTYmplh6r8xfd
	L/CKPK+W5VSHBHtIQ5Cm3/0+/KYYKq8+o/oGQyH2SSQZuykx4RxC/reQ0fJnSA8xEIKh4cvaXV2
	FocGBuq43GZTrPGuL/jyzLpzAjASGnJe/3amkGmSXy03OBxjLsWIr3cwp4o6fgquTqvqyHet/i7
	G3TdEIRunzuHPD6tg5OKlv/tAlwZdYloItN9jZ7zl7Qi1/HI3dIR/hSfjosCc6vbcO21Ej2Y1PW
	nVQoKS5U3zpi6EHrLG+yE9xtmrvxc92NZgBUJn/1o=
X-Received: by 2002:a05:7300:bc1a:b0:38a:81bf:26c1 with SMTP id 5a478bee46e88-38a9a38f90amr2796574eec.31.1797690805275;
        Sat, 19 Dec 2026 06:33:25 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:24 -0800 (PST)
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
	arkadiusz.kubalewski@intel.com,
	milena.olech@intel.com
Subject: [PATCH net v10 03/12] ptp: ocp: decode SMA selectors before reporting DPLL frequencies
Date: Sat, 19 Dec 2026 06:33:09 -0800
Message-ID: <20261219143319.46964-4-ahmadexp@gmail.com>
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

The DPLL getter compares the complete register field to a single
selector. On configurable boards the enable bit prevents even a
single enabled input or output from matching. This can fail pin
gets and dumps and block sets that first read the old frequency.

Mask out the enable bit in both directions. Outputs still require
an exact selector match. Inputs may feed multiple destinations;
report the common nominal frequency when the selected routes
agree, and zero for disabled, empty or ambiguous inputs.

If the board table has a zero input selector, only SMA1 can use
it as a 10 MHz default. Reject that zero-encoded selection on
other inputs via DPLL. On boards without a zero input selector,
sysfs prints an empty "IN:" on SMA1 instead of "IN: (null)".
Leave sysfs writes and explicitly encoded ART selectors alone.

The zero-selector issue was identified in review. Out-of-tree
host tests use modeled registers and the DPLL core callbacks.
They cover input and output readback, disabled and mixed inputs,
and DPLL sets after reading a combined selector. No card was tested.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27445092/
Link: https://patchwork.kernel.org/comment/27456769/
Link: https://github.com/Time-Appliances-Project/Time-Card/blob/9a07846d71704971d05a3ffb37ce7bfade15d9c8/FPGA/Open-Source/Ips/SmaSelector/Readme.md#1-context-overview
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 61 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 53 insertions(+), 8 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index a7f6a99dbd2c3..14e4aca87954f 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -3377,9 +3377,15 @@ sma_parse_inputs(const struct ocp_selector * const tbl[], const char *buf,
 	return ret;
 }
 
+static bool
+ptp_ocp_sma_has_default_input(const struct ocp_selector *tbl, int sma_nr)
+{
+	return sma_nr == 1 && ptp_ocp_select_name_from_val(tbl, 0);
+}
+
 static ssize_t
 ptp_ocp_sma_show(struct ptp_ocp *bp, int sma_nr, char *buf,
-		 int default_in_val, int default_out_val)
+		 int default_out_val)
 {
 	struct ptp_ocp_sma_connector *sma = &bp->sma[sma_nr - 1];
 	const struct ocp_selector * const *tbl;
@@ -3391,8 +3397,12 @@ ptp_ocp_sma_show(struct ptp_ocp *bp, int sma_nr, char *buf,
 	val = ptp_ocp_sma_get(bp, sma_nr) & SMA_SELECT_MASK;
 
 	if (sma->mode == SMA_MODE_IN) {
+		int default_in_val;
+
 		if (sma->disabled)
 			val = SMA_DISABLE;
+		default_in_val =
+			ptp_ocp_sma_has_default_input(tbl[0], sma_nr) ? 0 : -1;
 		len = ptp_ocp_show_inputs(tbl[0], val, buf, default_in_val);
 	} else {
 		len = ptp_ocp_show_output(tbl[1], val, buf, default_out_val);
@@ -3407,7 +3417,7 @@ sma1_show(struct device *dev, struct device_attribute *attr, char *buf)
 {
 	struct ptp_ocp *bp = dev_get_drvdata(dev);
 
-	return ptp_ocp_sma_show(bp, 1, buf, 0, 1);
+	return ptp_ocp_sma_show(bp, 1, buf, 1);
 }
 
 static ssize_t
@@ -3415,7 +3425,7 @@ sma2_show(struct device *dev, struct device_attribute *attr, char *buf)
 {
 	struct ptp_ocp *bp = dev_get_drvdata(dev);
 
-	return ptp_ocp_sma_show(bp, 2, buf, -1, 1);
+	return ptp_ocp_sma_show(bp, 2, buf, 1);
 }
 
 static ssize_t
@@ -3423,7 +3433,7 @@ sma3_show(struct device *dev, struct device_attribute *attr, char *buf)
 {
 	struct ptp_ocp *bp = dev_get_drvdata(dev);
 
-	return ptp_ocp_sma_show(bp, 3, buf, -1, 0);
+	return ptp_ocp_sma_show(bp, 3, buf, 0);
 }
 
 static ssize_t
@@ -3431,7 +3441,7 @@ sma4_show(struct device *dev, struct device_attribute *attr, char *buf)
 {
 	struct ptp_ocp *bp = dev_get_drvdata(dev);
 
-	return ptp_ocp_sma_show(bp, 4, buf, -1, 1);
+	return ptp_ocp_sma_show(bp, 4, buf, 1);
 }
 
 static int
@@ -5906,6 +5916,9 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
 	for (i = 0; tbl[i].name; i++) {
 		if (tbl[i].frequency != frequency)
 			continue;
+		if (!tbl[i].value && sma->mode == SMA_MODE_IN &&
+		    !ptp_ocp_sma_has_default_input(tbl, sma_nr + 1))
+			continue;
 		err = ptp_ocp_sma_store_val(bp, tbl[i].value, sma->mode,
 					    sma_nr + 1);
 		break;
@@ -5924,21 +5937,53 @@ static int ptp_ocp_dpll_frequency_get(const struct dpll_pin *pin,
 	struct ptp_ocp_sma_connector *sma = pin_priv;
 	struct ptp_ocp *bp = dpll_priv;
 	const struct ocp_selector *tbl;
+	enum ptp_ocp_sma_mode mode;
 	int sma_nr = (sma - bp->sma);
 	u32 val;
 	int i;
 
 	mutex_lock(&bp->sma_lock);
-	val = bp->sma_op->get(bp, sma_nr + 1);
-	tbl = bp->sma_op->tbl[sma->mode];
+	mode = sma->mode;
+	val = bp->sma_op->get(bp, sma_nr + 1) & SMA_SELECT_MASK;
+	if (mode == SMA_MODE_IN && sma->disabled)
+		val = SMA_DISABLE;
+	tbl = bp->sma_op->tbl[mode];
 	mutex_unlock(&bp->sma_lock);
+
+	if (!val && mode == SMA_MODE_IN &&
+	    !ptp_ocp_sma_has_default_input(tbl, sma_nr + 1)) {
+		*frequency = 0;
+		return 0;
+	}
+
 	for (i = 0; tbl[i].name; i++)
 		if (val == tbl[i].value) {
 			*frequency = tbl[i].frequency;
 			return 0;
 		}
 
-	return -EINVAL;
+	if (mode == SMA_MODE_OUT)
+		return -EINVAL;
+
+	/* Inputs can feed several destinations, including timestampers. */
+	*frequency = 0;
+	for (i = 0; tbl[i].name; i++) {
+		if (!(val & tbl[i].value))
+			continue;
+		val &= ~tbl[i].value;
+		if (!tbl[i].frequency)
+			continue;
+		if (*frequency && *frequency != tbl[i].frequency) {
+			*frequency = 0;
+			return 0;
+		}
+		*frequency = tbl[i].frequency;
+	}
+	/* Unknown destinations do not establish a frequency either. */
+	if (val)
+		*frequency = 0;
+
+	return 0;
 }
 
 static const struct dpll_device_ops dpll_ops = {
