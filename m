Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922491;
	b=Wbs7FsQMiuO3LNYTzffXnpeW//z+HKNlgcJ5hCEgqDZNigEgpYzMgfLCv8qGudNb4XFc
	 ivtxfo0CQoVnlQRQ9YHzdK94Rf9ZyEQ5fXOq6oCChUr6wqrH56/KS3MBNU+9K/xveV0sd
	 LZhK+zhZmNBpnihG0vKtdcO+EgjW9uLNZhQdwB13TwTXbEJuFxEktfOUX29JPlWzl3ygM
	 Z2WDBqsIXrmntlbe3Txn/+R7LG1GorLrpVGoyhfU350ezK7B3sPZm0E+A29NrTiWXF3Rb
	 c7p4KPwgorvvke+1welTbTTVHXqwZu+Nk3S/lnlLLCdTGmubsPuNmByr58IezP9U3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CU5f7iIxlXomJFY8ZgheirWjJfgDeFOxVwj0WsanCK0=;
	b=ZP0W+tD4W4JHGDL4q59pdacmHGa+xZuYHb3RqSx/LZDW6XHbcU/Jx2w3YC5zGn9cgWOT
	 O69E7jOweFXCl9dP2PRHSKAPNlLsu/lKn2bDPQVv6CqMw1BXsCoYdnOJeQMdFusRXdCLL
	 i+alI/z1J7cQ9gWx4RWNzhECy8EWqQUUvhTx5vGp8H+iK61meKlLu8WJeiDZhTITERY/a
	 /67Qiq3tskoma/9DeIFCr13vMvUIztKNaX0edfc2wW7mydgHqodYtCEcd4/hq+9ZOUcIw
	 D2x/0yhR1D5w/uvrXglrdypmo4bcHvZpYyY+JKA5c2ox71yCq8yPcXCMbPq2osiAiWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q/2kE384";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDCC606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDCC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q/2kE384
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so165554c88.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922491; x=1797527291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CU5f7iIxlXomJFY8ZgheirWjJfgDeFOxVwj0WsanCK0=;
        b=Q/2kE38479mvdUsDZ7vubSy6injykSBSiEZUPHmCx3rs34hADEsIfUEbRHlTRmrDaF
         asFZIR03Iylm0ZVIAd8F8PSpQzTZDkVDYMudbuSeRojv4v6d9LyQShXFxU3ivO6uc2LT
         8bJ3juAqaK++hKTxaXMJpJ+qjrbFUrEbG73JpGLUKcSbSsTEa8J4zw0+xiFPhXzzYVwk
         HCGBVnpuphvkA/QrCtCmVJVPhYyXBb9EsiQOA3aTcfNjPtI6RHKjVWsiszkEtgDEHZGv
         yVTzDSzClxxAYo/Lxe6bhntYz1F4hbH28FPrX6eetzQWMwyU8MzIh5BxeEMmCfcw45ll
         9TEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922491; x=1797527291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CU5f7iIxlXomJFY8ZgheirWjJfgDeFOxVwj0WsanCK0=;
        b=NoUclTe102yA3yGcKMD/0FylXoSCuMbwRXgjqlU+pklpGK6zLN5rZslKjGnCqkGtGt
         xJNWUqY5sRDe6+IsVLaV0GFb5VxmZ0AAlZFHN1VdluiTKxZZfZ0lnR4+gooOKMZ+24u+
         v/W7VLPeuVHne8i5XTCFtakxshi8ZnDSCL1zoOgiCtc0dSnLV45dpMVxcwfsqiYB3yOW
         Pxp6QJd/HS4IRdLSwQYawGRIqMFDkA32qWR2FZXX06Om9bSjeOUQacwBBm2W214d4i9t
         6B3x5H7xWJuwXYZqDohOhkdIKUsqLVe2Au7RTkouuaTLoAS+Tetkq80+H5Q5doh38o0r
         lWvQ==
X-Gm-Message-State: AB4q+uFczDt8AVZ9DtlUw5yKVZC6FfYbbTY1kfj5dCYn1fOfSl+XdcJH
	yXTnpqAfo29n1I0l0l2aDZDoyUqKubJn9SOXFz0LExAZnVcvR6SZoDuOlepdHNMVoNo=
X-Gm-Gg: AZFdTZcE6XXaQSdRyUDVMg4U0A/poLPra3chIA37+d4v1h3TXxGjWAHTlibHSzAI+Rs
	B0iBz2Bj5fnaAk+dlQVj4rigFnxvJYWV0oVmGOFqmUGCfnHYFGlveYj7W88CdE/QYxtk3KbaoDV
	/+UZWa3IYI/IGjMdK3YLAeOMCjDW4IXiOAld0IGABbm8iF/qhZWMUrE9G0yqd92kpFtshTAGkPX
	zJ+HljjBTJPIy1SbwXanim9vNk7RXhJsVK6PuG/xfBufZqPmU8mu+b9k5/CFQg/WmnCdB/b/wAa
	vv0EE+hUy7Q+zP5c4QRJ9N3Bj8zEARlp7YJ3ntrbLmZYWYkat1RUS/AnTZIiF2pdJIWsLqOaDAm
	B38O9N+MiH+X6lEka1dvftP8/cqp0zGxLsIHc2QJRmtB5q2BZjeeYKiGGW1yWjtZez3mooJxEbI
	dvq7Gv0Oao7DE4pbC9ljtNXCufJUEYQaNimKwYBFxCaN8m+R1ot/IJpqcXN5+t75JpGIT0uaK5Z
	yAHL5l9cItaLo4Jeq+9Vn/ExJ7PKDOr2DAEi7+MkYN63lFt8FJW5gzy0mbvNWHfMzQo4ghruFqc
	jS2Fy3CWItO2qMGl8w6At2VfBkWVWpogzxCCVbn+Fig+Xc3E2KVT4ThBezUVM4rNN+D4x6SjeB2
	GR9oG854KHl3TcqpCAeB9ia1/5T4uAQZgDNGDPlepj10tMMhtDich6pZzTh0VzfezBtxNR2gvc8
	po9Q4S1kfzZKJLZ5mZrg==
X-Received: by 2002:a05:7301:fc8a:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-389bc57552fmr5232981eec.14.1796922490514;
        Thu, 10 Dec 2026 09:08:10 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm19996419eec.25.2026.12.10.09.08.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 09:08:08 -0800 (PST)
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
	jiri@resnulli.us,
	arkadiusz.kubalewski@intel.com,
	milena.olech@intel.com
Subject: [PATCH net v9 3/8] ptp: ocp: decode SMA selectors before reporting DPLL frequencies
Date: Thu, 10 Dec 2026 09:07:53 -0800
Message-ID: <20261210170758.5783-4-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210170758.5783-1-ahmadexp@gmail.com>
References: <20261210170758.5783-1-ahmadexp@gmail.com>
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
