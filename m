Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690815;
	b=VXqnYD8PWGSiGs+O+JLApZ/yN48FmDWpBiLhnOgsEgbhANj55gvdzLjIKakDZe65O+b/
	 A3AVUytCpJ+7Kr2t11Fa9n8xPTE9qLz8OzvnqHNhNThEJjFjR9zNEeBqtex18caGdmEdF
	 nIhYKgcazo3W5hx/pQGht5hWrov5ooD5YHiiEGqFfdD+2d7bozubkJjf9NOvNmwrA9oIq
	 tmC3KbX8P8NhUiYYTYY0gzIt3nxAxMWMm5mo6SH8QEwYInpyx6ESJCsgHlmfQksA96hdA
	 UGvmLBpwuuKLa0SgQorjZ+wrqTmqRDx0Pve8h12ebJHDW8V1B5uAPnaDNcFOJfbP47w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3ZdriMIDYkkuFkzVqot2JJNDpY2HUgGMDTvityMZX0o=;
	b=BcHw6JnkFGOMf54F9X1JzvAQJQZeqUbAyH/IYAm67kWhaWf91E7RRyo9/bguvYsYuYX4
	 7sPPnYJAibGlEzwClXAkisCv7ZJYPU/ClFzeQD3P7TK5ApyjtHvPEfzL9IvY32zyp5hu7
	 KOlZcnVuNNNjGNGgIM6fD77e3JpaX8m0eFglqOZeRfu6aQdtga7ytibHsvEl65zxroy4V
	 7xzjVQFa0IYqz28RYEh17EORcDA8mxXz1RakyToAxiw41edz/WVh00B1TbYs9ExRkXdF4
	 /3MCl6ZadvLOBi1AiC/eF7DI9LcQKQbt3qTq83IWVM9ZByAGoRPF5tqRVK1+jACKDsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POHlzJ70;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6435C606A683
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6435C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POHlzJ70
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf7625cso3886591eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690814; x=1798295614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ZdriMIDYkkuFkzVqot2JJNDpY2HUgGMDTvityMZX0o=;
        b=POHlzJ70/r5nqwxywa9eOzaukuFvU63EWPyfN1Vs6boiBndv+r1Bu/SJYQW+N1WyqE
         HHIIt5zFRzXhUEXFZBGAOi2S/0kYTuILA+3FyvXogkzPVnwTeRT49JFIjwq0XoZ4l6xx
         94yJu+7+IzPb+vrjulCHB5mbYczK3KLgwkZ4mZ4bO095n0S3OFhNAPYoFiQwXVS/knuM
         kvNADfiquMUat6LUYO5bcs2k6yDFLJbMgdFcdHLKfQNR8AAEyWQvraNwl8H0qQUmOuPw
         j9KJWGCHSlo+oCuFn/62mTdhO/6cmjEINi4JMwu5qZNzqwgQlmpXTOuh9NJhe2HOQcWZ
         Cqjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690814; x=1798295614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ZdriMIDYkkuFkzVqot2JJNDpY2HUgGMDTvityMZX0o=;
        b=06/fJ5Anb1uIW4tSxhenVnQsowEbbMJJ/o8lfri7LkDl7SIiREdltHHHIobgWHmVKn
         KLxINoDJySlVJEvb32i28UAAQat1q6v7FTrzO67Yv47TXOdbUZsnNRe+DcTWwfmbsgwI
         vl9msqViALvFObZQD+Z6hKGIR10NaSu5sbHCTCQZ00uPMFgc+PaY4tS87q1zPK5s8FH2
         Z5nXxQDNbeoIAdLU//Ez54QpVk6ow8yCm5h5sVFxfiX8P8TbG9NMhxJB5IO6UoxoP0dR
         LPlS3u8U9Q3bPdWk9RfLc9r+rXTkJlwDmsmv/tQmCmL+vA6tp/CFB3DLm+m+2nvACGDc
         PvGw==
X-Gm-Message-State: AB4q+uEJTwsCmXz90Bkvlxevr/RZAP+vFtUTRnYh9pgbQacG47f9faI+
	p5qV/Y/IA4jJxxw/wnMT7ZHqXlFbrZsO+zSW+MYv+6eWn2NCMj0aRWEa9vetRhLn9FE=
X-Gm-Gg: AZFdTZdlNbTTNDIefxW0VnM/+oA0qMHndVSrdD8mWSFWq7kH7uz1OkvTr6UTFmtH2Tn
	10oTZPvdl/PIFHtsKEdVr5MfNo5eycxl0Hq3YjZ1yDD6uacQPD/lSmU2aWsZneJ1T/K2je3O7hL
	ajT/Nl2m9dE/ztunIOGrGVOaOsPpGjYne6zpU/lyjvKg7V5xipRoIc3O1tc7f4kWMj+tFjDFKK2
	RcSadTVjPQUt7t74ATmJbEp0uryy5cTD48a1qOutX4iRX7BqKfmVz58hFLM01MUhGDrHFeiFv5w
	A8VIQTQUaz1QqANU+dZutiwc6s7wsRB7cWIV8XoJ0rHhkyIiRMDyekEbGZJctDaZgJg5mLWVKwi
	O52mCug+VwihIUnOP/i3aH/rwixnQJZLBVneshqgw/EOAIPFibrDzW9fgPeLAoiOmtDoEymGZVF
	JVNAEQ1TUK0CgCA4cxm3LpqfECJMniZLlQPZ3mFKEvcke8DXn3wwbnSG1+zrC1LQROKJ00UuKDQ
	KJYu9ZeCX0flBBZvdjTP/HtOS7auFxDbaQFi9WYyYhSTf58UcvHD0LKgmuKZuzyafnHPGRr8CmQ
	EXFxJseH/n1D1Xshjbzq1hmA40CQijcoBv7uC9CrlmapXdCQq7kZ0MGtgVTCf8AvVJ+jQJqxKge
	F7B3Y3uop+5TpY5FccXH/R1/P5i9n627JDc5qTrVogWcCzv8pGkLXG21Thxb8V4ezqEETqfLJyA
	vhYy0Y4BJ8YJ9GXsGlVBCh8xefVknj8dhNbPkPfwM=
X-Received: by 2002:a05:7300:cb82:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38a9a3c36c2mr2446811eec.30.1797690814288;
        Sat, 19 Dec 2026 06:33:34 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:33 -0800 (PST)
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
Subject: [PATCH net v10 10/12] ptp: ocp: update ART SMA state only after programming the mux
Date: Sat, 19 Dec 2026 06:33:16 -0800
Message-ID: <20261219143319.46964-11-ahmadexp@gmail.com>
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

The v9 Sashiko review noted that an ART direction request can return
an error but leave the connector reporting the requested direction.
ART uses one selector for both directions and rejects selector zero.
The shared store ignores the failed clear of the old direction and
changes the cached mode before trying to program the new selector.
An explicit unsupported selector has the same state mismatch.

Use a single mux operation on ART, without clearing the old direction
first. Commit the cached mode and enabled state only on success. For a
direction-only change, try selectors with the current nominal frequency
in the target direction. The ART accessor checks the connector's
capability bits before writing. If none are available, leave the
connector unchanged and return EOPNOTSUPP.

An out-of-tree host fixture ran the OCP and DPLL functions with modeled
registers. It checks successful one-write transitions in both directions,
fallback to another advertised selector at the same frequency, and no
hardware or state changes after rejection. No kernel changes or physical
ART card were needed for the test.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27470194/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 50 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 48 insertions(+), 2 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 727f00a3d10ba..0b0ff8b1351ed 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -332,6 +332,8 @@ struct ocp_sma_op {
 	u32 (*get)(struct ptp_ocp *bp, int sma_nr);
 	int (*set_inputs)(struct ptp_ocp *bp, int sma_nr, u32 val);
 	int (*set_output)(struct ptp_ocp *bp, int sma_nr, u32 val);
+	/* A single selector encodes both direction and route. */
+	int (*set_mux)(struct ptp_ocp *bp, int sma_nr, u32 val);
 };
 
 #define OCP_CAP_BASIC	BIT(0)
@@ -3236,8 +3238,7 @@ static const struct ocp_sma_op ocp_art_sma_op = {
 	.tbl		= { ptp_ocp_art_sma_in, ptp_ocp_art_sma_out },
 	.init		= ptp_ocp_art_sma_init,
 	.get		= ptp_ocp_art_sma_get,
-	.set_inputs	= ptp_ocp_art_sma_set,
-	.set_output	= ptp_ocp_art_sma_set,
+	.set_mux	= ptp_ocp_art_sma_set,
 };
 
 /* ART specific board initializers; last "resource" registered. */
@@ -3462,6 +3463,7 @@ static int
 ptp_ocp_sma_store_val(struct ptp_ocp *bp, int val, enum ptp_ocp_sma_mode mode, int sma_nr)
 {
 	struct ptp_ocp_sma_connector *sma = &bp->sma[sma_nr - 1];
+	int err;
 
 	lockdep_assert_held(&bp->sma_lock);
 	if (sma->fixed_dir && (mode != sma->mode || val & SMA_DISABLE))
@@ -3473,6 +3475,17 @@ ptp_ocp_sma_store_val(struct ptp_ocp *bp, int val, enum ptp_ocp_sma_mode mode, i
 		return 0;
 	}
 
+	if (bp->sma_op->set_mux) {
+		if (val & SMA_DISABLE)
+			return -EOPNOTSUPP;
+		err = bp->sma_op->set_mux(bp, sma_nr, val);
+		if (err)
+			return err;
+		sma->mode = mode;
+		sma->disabled = false;
+		return 0;
+	}
+
 	sma->disabled = !!(val & SMA_DISABLE);
 
 	if (mode != sma->mode) {
@@ -5882,6 +5895,37 @@ static int ptp_ocp_dpll_direction_get(const struct dpll_pin *pin,
 	return 0;
 }
 
+static int
+ptp_ocp_sma_set_mux_direction(struct ptp_ocp *bp, int sma_nr,
+			      enum ptp_ocp_sma_mode mode)
+{
+	struct ptp_ocp_sma_connector *sma = &bp->sma[sma_nr - 1];
+	const struct ocp_selector *tbl;
+	u64 frequency;
+	int val;
+	int err;
+
+	lockdep_assert_held(&bp->sma_lock);
+	val = bp->sma_op->get(bp, sma_nr);
+	for (tbl = bp->sma_op->tbl[sma->mode]; tbl->name; tbl++)
+		if (val == tbl->value)
+			break;
+	if (!tbl->name || !tbl->frequency)
+		return -EOPNOTSUPP;
+	frequency = tbl->frequency;
+
+	/* Keep the nominal frequency when choosing the new route. */
+	for (tbl = bp->sma_op->tbl[mode]; tbl->name; tbl++) {
+		if (tbl->frequency != frequency)
+			continue;
+		err = ptp_ocp_sma_store_val(bp, tbl->value, mode, sma_nr);
+		if (err != -EOPNOTSUPP)
+			return err;
+	}
+
+	return -EOPNOTSUPP;
+}
+
 static int ptp_ocp_dpll_direction_set(const struct dpll_pin *pin,
 				      void *pin_priv,
 				      const struct dpll_device *dpll,
@@ -5902,6 +5946,8 @@ static int ptp_ocp_dpll_direction_set(const struct dpll_pin *pin,
 		err = -EOPNOTSUPP;
 	else if (mode == sma->mode)
 		err = 0;
+	else if (bp->sma_op->set_mux)
+		err = ptp_ocp_sma_set_mux_direction(bp, sma_nr + 1, mode);
 	else
 		err = ptp_ocp_sma_store_val(bp, 0, mode, sma_nr + 1);
 	mutex_unlock(&bp->sma_lock);
