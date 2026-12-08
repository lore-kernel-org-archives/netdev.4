Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689970;
	b=3g8tz9qO8BrnuD2WhuCGO5mrbYdQ2BraZq7Wb0+gxH5egmMvQ3CZDUf5GsllT8H6PmL/
	 bsh8d3TN9jBfvS8UKrECLQx/FQSxX7+6izCgW2fGoFz9x/fCfUBoRLEAI2xcwMazS/KuO
	 rt/KUaGbe4QVHYm/ys6qnmGocmWrx6TYVto8PXkm132CE49OK/lIDvhHUUTqhbPR99Vbv
	 rb3p6xlSTqtr076skYhHp4SJso5c9gwVaLvlF0fyCIHCVkfyeuGfGxJBifYRpQ+co8N7o
	 ClWdlFbtI+Bx/ADHBlO2G4ZzoJkOE7TV580NNGmN3NMY6D54b/jbmbCV+4xGAtbHPIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VlB+usjGF3cKbaiQHQAWpv2h1QTFvShuw5uBC0Y9Hfw=;
	b=iRZhxZG9Pn+60ED4lYT7+rE1TV0xAdtl50sIFEpsJ4k8mMeqNrAYanN8xc1cMbxf4EsA
	 RSny3Cy2b+zCnuXRqSXZfoDo3Mt61TL8sA71sHdWirjpcKb9Ax4BJvR7UUYEwmEl1lE9x
	 hcgqpmgITJhuoiQk/OKxaMDnUYop5Wx/llRAWA4ADxvr4MZ3K5f5QswRo+NIIXYmwp6Iv
	 c0xSujIceq3w2H8N9mnYR4uO/jEVMc0cra6UgUQ51YnjOXxM2IHovOoSlLin2O5rrlTxi
	 VMxdS4Hr0ef5DMl0ItbwC19SwNLmM0i134cZ2NlTKmcqfpW311GSc4rjxcU35P4x96w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZjzaYVw;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DF5606A697
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14DF5606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZjzaYVw
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b589050416so4188585c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689969; x=1797294769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VlB+usjGF3cKbaiQHQAWpv2h1QTFvShuw5uBC0Y9Hfw=;
        b=bZjzaYVwmGwuwWeVlWjvrf79q1RkYT+PfytSe4A7CUbz4J8AMVVUSQK6MKW0SQWx/O
         t3nt+NIYeahPI1F8G2XiA0pXzING9qV9UaHR+sFb4mMwB9Gws/5i8jEOKqBm4Y2FLuOW
         hIDF8WwMy49V+Zq9AmdBsy5xLMf9GaV9aKgbqzNa1v74EFOX9sHcXggCNOnwD0wHhbYo
         9rXxsmgeN0w45PSORfB/8/b2Nj9EV1JBM/zXYitqNbHbCeWJ3csEeq63stoUBV8tYHSe
         vFn/HVq/UnD5TRcS++Y94x1mwUNPqxZ80zgjYwOe7Iu/14WPlFHQIy8QotnNApFwVp2+
         8m7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689969; x=1797294769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VlB+usjGF3cKbaiQHQAWpv2h1QTFvShuw5uBC0Y9Hfw=;
        b=Ja3w30QcfFGMrc7zURO8ZHP6pdZnRdvS+/+lkcQE77wKbQIVuevNBNJaRyGN8VxusF
         u7zcTtciFBVKSrRfZ23Lokpt8I9WEW9elpSr2YEYrOgGM2mGTDSJDUNMTZ/sVDxG8rfR
         +PieL376AZ+74p+qK3/Wr7N75uWpgx2sYMX2JPZwPzdAjEY2HKAqT4KxrfwYZkmfcWfi
         bEHV7OirVceM27O7NddSFSWnyN9djN8rbO1xWOEEKF3z9qcGForA0U/PYO3BprQTKk/e
         Hu2ib4ctyWL0GIHCT+cJxhRf5Fj7LERL+4C6yrxvTwW8LuCt481tkU37ddEV+1KszCJm
         Jlyg==
X-Gm-Message-State: APuU4Z/Hbv/m1WdHxPI2HIsVooxyoNjeZa7I9x+LJygVKqdHd1AwZOs2
	685xRA/jqtTdn5Wp1s3MSsrWg4kJDWkMFJZj52w3e0JHQaU3UM8igB+X3z7c3DaaI6k=
X-Gm-Gg: AZFdTZeXsKjOdtPZP9J/t2HCkbcetwpp3eDN7qU+fpgFO37Dcyx1bI7wD0NYyFFblmM
	ruEsJ4kmANarUoejS2mzYDBN99PH+6AtDEVfhnJAPlrZYZrK822so3kMCo7vVvENH2UsH8+R7sU
	8IQlOhy/mATmAoO2KaB1/tmJwvhXQTkAUl093m1wkMc/jx3xX2p409kenME93UTAiwmXm3HdgzE
	uizItnPbo9gUI7hZqQbdXAZX4C4SihVjNvPtYot1ZMbWGr+HJZY943eZy+i4lITncbQ86Q76EIL
	EjJB/onJPXoZZEgBy4FYhKkadqhLFg3Hu44y9rVFtzRjTreyr0x5synxc83xsVMAfYvaqYTGSvQ
	ywj0ZLQ4F/iyEE50/oONlGsydz1kg5e880PMGdQNSGpaXASqfcZbAFhCoYSuaW41BVuUIeI0REX
	PQ18LKjrv0PHqHJrziusAdO5kPtptlXklhUBw5tXpf4rowsDGagrAsaISp4Ab8Pfi63ynQwEfkY
	ZE1MdRyK4o2SGjFdmYnDHS86LA0jSA05fyp1uxiCDiQHMvBxHnjWuuiKH3Q/c34d4cYx/99Pjsj
	VctylLDUQMTZVLk7aZ6gELVqS1CxpWzeR5zhaIWJgPiNWLjIZ9EjpqFapT66onZtMa0CE4R4YgO
	bsTnWL/85MLuHn+nkhh4KVsX1k87PBLOlYLI/hm9lOeF/fPkWJTtI2skf2LB8beK7nRuzRz3Vkf
	GPI1KI1aMKnRnEGVfbXw==
X-Received: by 2002:a05:701a:ccca:20b0:1b2:373c:997 with SMTP id a92af1059eb24-1b5d7104e9cmr11450042c88.25.1796689969098;
        Mon, 07 Dec 2026 16:32:49 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm39761061c88.4.2026.12.07.16.32.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:32:48 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	arkadiusz.kubalewski@intel.com,
	jiri@resnulli.us,
	milena.olech@intel.com
Subject: [PATCH net v8 4/8] ptp: ocp: report nominal frequency for SMA input routes
Date: Mon,  7 Dec 2026 16:32:37 -0800
Message-ID: <20261208003241.28083-5-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208003241.28083-1-ahmadexp@gmail.com>
References: <20261208003241.28083-1-ahmadexp@gmail.com>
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

The DPLL getter compares the complete selector to a single table
entry. Enabled inputs can carry auxiliary destinations alongside
a frequency-bearing route. Ignore the enable bit and report the
common nominal frequency when input destinations agree. Report
zero if the input is disabled, empty with no default, or has no
unambiguous nominal frequency.

Use the same zero-selector default as sysfs: SMA1 only, and only
if the board's input table defines a zero selector. Reject DPLL
requests for the zero-encoded input on other connectors. Do not
change the meaning of output or explicitly encoded ART selectors.

The zero-selector readback issue was identified in the review
forwarded by Simon Horman. The FPGA selector documentation also
lists 10 MHz input only on SMA1.
Host tests use modeled registers to compare sysfs and DPLL and
cover disabled inputs, mixed destinations and PPS recovery.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27445092/
Link: https://github.com/Time-Appliances-Project/Time-Card/blob/9a07846d71704971d05a3ffb37ce7bfade15d9c8/FPGA/Open-Source/Ips/SmaSelector/Readme.md#1-context-overview
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 62 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 54 insertions(+), 8 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index df29175877a1d..7b88469b08dc6 100644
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
@@ -5909,6 +5919,10 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
 			continue;
 
 		if (sma->mode == SMA_MODE_IN) {
+			if (!tbl[i].value &&
+			    !ptp_ocp_sma_has_default_input(tbl, sma_nr + 1))
+				continue;
+
 			val = bp->sma_op->get(bp, sma_nr + 1) & SMA_SELECT_MASK;
 			if (sma->disabled)
 				val = 0;
@@ -5945,21 +5959,53 @@ static int ptp_ocp_dpll_frequency_get(const struct dpll_pin *pin,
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
