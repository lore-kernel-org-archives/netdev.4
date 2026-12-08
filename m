Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689969;
	b=YnCUWQd7JUow6l3GZpOPRnCxovzE5VMe1D5o9vNZFACyclDEn8BLoTVpvEkWawUqyWES
	 p+11s2WxupNk4oqe3tubIGXRlK97TU3RFL42wf8DZiVw7z5EADRnCC8vQ89zCRyThCAHu
	 GQJoQ2RqcYvQtAElV0Ihzlb6lo1pcIP3sNRsp9dOkLMWDW0BcpI1rvDWMZ5uR+FqrPiAW
	 z6DWEhmyVMaaBsqCOZEhi9Rn8N/4BiMCl60iOx8pufXHPwDgGUkWWa4g2vDmlS3VbfMMT
	 YEtPgK6zCDyK+LQYVrbXzS6M2aYKwjxOzxmgjklCZp5pkUs2326EFchi/+6HMAOjwrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4ysUPlKP31rjm2qm04+hZlz4SsMED+I46p9ZEVd+stA=;
	b=3fnXzgsvMD0ZsyeOOxJTSRKN2E8hTOGaJ1JMaEnJvT7ltGr9Ess55MIU3YAqzeFV8OgJ
	 8M/oi1cHvoh6NeHy5kUbMXn/n1IjffxpTyTvUXsb6Y2tvV4gC/a/0h1xpin9njLVjcVNO
	 Me0NRbiNL0rS8je0Rj0BwMtcixSGFVIhRQWvxYn0eXr3Bg+aNhVw8mlRt7LSzlhJx2620
	 Qmb3RhNd+bypbcU8BE80SoRvsGAwbSJOzeJw7xBDv0k+2dSOS7ShTntce4I2HwQwrIkqc
	 H4m/kwcoC4ph7qD6VqDCS1NBE0Skwtoh/l7mNjUZt7gGyov0p37G2kIVuJHJ5Z03bVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fi/FII2F";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2856606A6AA
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2856606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fi/FII2F
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5adf7eacdso4624132c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689968; x=1797294768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ysUPlKP31rjm2qm04+hZlz4SsMED+I46p9ZEVd+stA=;
        b=Fi/FII2FBCSX7onDILuKxPgFg6j/3ECs9VZjdiHn89HV2uxJF4WthbceB2PFn+iYD9
         FCbtkgb5ECvxM1wszRmBQECF+mj3ZMvhfUKmqVlAOZsUjzFEsDP2g2wKzbVp8dDta8kZ
         GwzDrs/M6qDQ4rndfCmfKl8OOJn6Kw8BW38TTXvNXRUFq+Qdnye5gaORhYs/+RAVNWi8
         1Nm57pAI5oyeyeLVEe6qooo+OD1oN0fPazr8PSvlne+bsrn34fQwJKl/bG8t7TAOvFZ1
         3vywwJjExMzLFFgchzK5QeVOb1DRFjU2pXE6RnOwofJyLDwpeBQGC2y3W4ARZ83COt1n
         N+6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689968; x=1797294768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ysUPlKP31rjm2qm04+hZlz4SsMED+I46p9ZEVd+stA=;
        b=Y3leHQec4cZjumwEevtLCWXjfh1pLvvi9EonSJtoWFORxIu9AlDCADnfv3FoS2bryg
         HJccZb/8hSMGkZwZJKIYO+oRagC3WQa/LVBdtJ4ibB/h2S8lPipm88ykvpDDDdWU7lpT
         f5XPHYnCH0BqzkuoxFTgKuGCnd8Od5YkuGb0AOgwhmOOOPjgRtXMPWj91whi8Jgqa2+o
         H9/FjsFAbOeZxhzH61sQcUcg4eqCaDo6FKY1mM/p2/bm4gnAvkvr+/4tE3WXssHirjlV
         Ah7S/G97HmxuDK1X0AEwBjmVyZXneCa+HObtxs8FthgOiGPAr5azrm9HIAPScUNIy492
         +WVw==
X-Gm-Message-State: APuU4Z+2IqkIdt+SsMyg+9w9eO365zV+Pgqri4FSj9BWkjcW/lZdh/h5
	PoUlM82Z9MfTvbNwsYu4HPf37/WZScsUO7Mer+4nLHIyKT3VdloO/oixVusOxJKOsEg=
X-Gm-Gg: AZFdTZfKv8PE6BqWrg5lxBXZyeP3Sb/PvFlaY3vP3Um/18temWXiPKHCZX1bnurQQFS
	9M/BfMQYv9HECOBQ8w2L9GoeJtXdiqB2Yw1zGCqsTIwstur7nqDIgu8xUmnb2aFl1BpQrNo++Bm
	pniMFBxWq02gTIqHMxxvIICIcwU9OcFiEvz1RoKnt6XFpwzyGPFIPDkxdkN/5KC9GfXmj1pvjgl
	KT3TBdKcDatRqWvc+2nYhOeeOIK5NrwZtSBfRikoIG2O1GL/amKzF5NZePh0gopaGlwrdgyHjF3
	HxlZfeFbGkBCdcKTGJEFmV3Ee/ijNoIA/rqANuf0Yk29CACkvpPis0i8DOtlVOmkELC+uXbqL5r
	Z/tdsXeyrqcrhvWhtHwFsJ8BEJ2wAV8ePuYV6657SGwREyVPAuuGGaPhgCh9w5BvSYblGAyEISs
	dW3jy+Xf7hia/CAowJugl91pEHIMZ32VIptDYM6+QQ1KOogMPTrMSMbyINVnSR2x6h4ibptwmZg
	te84Gk3MB34rm1T2G+M9n6SHvhN837yZQTHOq4So1n5dbykO3GgdWjkvDiMGcYcKs4hTW3jROJc
	Y2g+zUYGQssaXyBOnWW0qMEExm3W6pT1kmAglpws38YqVtRspxxk2DEQVokOFow+Pyn/0dFO6Vj
	q9RcQPn8KHkUxe46/Z5laNx0uCJaZ8RaIVY6sbC7tXIkbkzM7vzoJJ8xhSIKLiCATg6Rfr3z82X
	cZ+KZBhd1+f26PkW6/iA==
X-Received: by 2002:a05:701b:4516:10b0:1b5:9075:2334 with SMTP id a92af1059eb24-1b5d70e3337mr11569910c88.12.1796689967653;
        Mon, 07 Dec 2026 16:32:47 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm39761061c88.4.2026.12.07.16.32.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:32:47 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch
Subject: [PATCH net v8 3/8] ptp: ocp: preserve auxiliary SMA routes on DPLL changes
Date: Mon,  7 Dec 2026 16:32:36 -0800
Message-ID: <20261208003241.28083-4-ahmadexp@gmail.com>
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

A DPLL frequency request replaces the complete input selector,
discarding timestamp and frequency-counter routes selected through
sysfs. Preserve routes without a nominal frequency, and replace
only the routes associated with a nominal frequency.

Zero-encoded 10 MHz cannot be combined with any other selector.
Return EBUSY without touching the registers if auxiliary routes
would otherwise hide a 10 MHz selection.

The interaction was identified in the routing paths and validated
with a modeled PPS1 and TS1 input. The host test checks that an IRIG
frequency change preserves TS1 and that an incompatible 10 MHz
request leaves the input unchanged.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 8f385f177e97b..df29175877a1d 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -5892,9 +5892,10 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
 	struct ptp_ocp_sma_connector *sma = pin_priv;
 	struct ptp_ocp *bp = dpll_priv;
 	const struct ocp_selector *tbl;
+	u32 val, aux = 0;
 	int sma_nr = (sma - bp->sma);
 	int err = -EINVAL;
-	int i;
+	int i, j;
 
 	mutex_lock(&bp->sma_lock);
 	if (sma->fixed_fcn) {
@@ -5906,7 +5907,27 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
 	for (i = 0; tbl[i].name; i++) {
 		if (tbl[i].frequency != frequency)
 			continue;
-		err = ptp_ocp_sma_store_val(bp, tbl[i].value, sma->mode,
+
+		if (sma->mode == SMA_MODE_IN) {
+			val = bp->sma_op->get(bp, sma_nr + 1) & SMA_SELECT_MASK;
+			if (sma->disabled)
+				val = 0;
+
+			for (j = 0; tbl[j].name; j++) {
+				if (!tbl[j].frequency && (val & tbl[j].value))
+					aux |= tbl[j].value;
+			}
+
+			/* Some boards encode 10 MHz as an empty selector. */
+			if (!tbl[i].value && aux) {
+				NL_SET_ERR_MSG(extack,
+					       "10 MHz cannot coexist with the current SMA routes");
+				err = -EBUSY;
+				goto unlock;
+			}
+		}
+
+		err = ptp_ocp_sma_store_val(bp, tbl[i].value | aux, sma->mode,
 					    sma_nr + 1);
 		break;
 	}
