Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736757;
	b=S+OLF9F8OJdWAQPJ8Aaggm8tmqsYQIR+OscEpYdW8IUCbQNaIBQtqTxVCTDYtwTDGiPV
	 Jg6DC52dHUa83pwjo54AymakM/FSpL61IyyMx2ias0WfJpYAikUaEF8LlVqP9HH1+4Pb2
	 TBidu7ApZjB0WMeM+TUocw9G32gGiGpWULopm+gVAqjvu9Ko3sIKQxBlXHKhRGZbRhTG0
	 V7W24hrJ3Jaf194HlzRRt+fJ2MGPDW5ex0VFPlXEycdNdCOGlZZ8VK/EMiu/4heSsJpL5
	 4TJz+V/wquyT0opLtfFgLJ2FwNli+7uKCpgEl9aBRSg456GMtL1oU7dxTa+briJUXFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h0eDxHMo3bNajMJza7UKt0ky30ulDGO1stTn1As67TE=;
	b=flUZz6VOCiebr431utcxmZZ9QZrTIdPMXBu5nsSnXUIx8QtmDHun7K+s99W2Ur3OhiDj
	 +fc4vqjecbksdEBMqs7aQo66d5+JpBd49o3i18hcZKQ/tr1l6Xw9Pu6ldmGJ8WP5VtXgD
	 3k4HPGiPiLaSClRpwELHPuFfnf+eJ04g+wwh5KaE9puFh0XTF4iD517hNG7yYdXmn/ONe
	 S+/hTMzm3gw0Sa4EC7GTgR1BVYvF/6qJJW5hE330DGVDgJiyxVDrWiET0yWkKkl4/rlhW
	 51Jyc3lLyChhgCEp7/apYbaSfcMAma5X+6HwYPvWAADYhWBcxqPYvHDj2j6Wd7dGqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y30HANf+;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3688606A686
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3688606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y30HANf+
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a2761c69fbso16507857c88.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736756; x=1799341556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0eDxHMo3bNajMJza7UKt0ky30ulDGO1stTn1As67TE=;
        b=Y30HANf+pJtKRJVFjdE7VRTXPwpBnhMtwJSEHv4efx/sz/zizbc2SOfXoI8DvxYyuX
         8109+QaRZdd/CMSs+goe/48H3lR+pfQAyDHZXd4x5PN6dHuieBZSJD+rV8I/doSriGnm
         UN2xaslWVS3Elu6s3x3EhpQ93MQJJXUeZulp16qCFekNbTCvrPXp1sdew1w4yZSbSyHH
         wyrGa4QE/ZFdybqY4j98K4ecFvFV2/ZkNEX6h8O4fMj54Y3/AcF7T4sqCdV+z1lDqumI
         3/gPFWrRbDBaNnqWfHMpH/95z4bB8kiYW8B54729UrANTKV8KIYxQZynE9ap2MpU154+
         CuGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736756; x=1799341556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0eDxHMo3bNajMJza7UKt0ky30ulDGO1stTn1As67TE=;
        b=QMvQatga/2D39F+P6w1QyvqsQ8cS6puf8YZ9syNFYTmHTD1EhBx/Gr4uV95/gOAZVv
         S6J8Ms7WCke7zhWdmPqA1VWr93slOj3eDhk6l/tL1slLGhIMeeV+tFdgD5Eup2BEk8kb
         rKRkoNpH29ar6aLnVnXamk64QKJ1yuZNfVsBeCuF3o1VTcCy8pLHTmNP/FjWi/qFsN2n
         A7vxoz2n7vZubv9/+L97WDfZxVyHqvZ4XO0OzWL8l/H7C/cWo8neFTiNJjRALXHheFha
         dWYDEnR6MWyDJYe7/z+br7EGJuTE+xfV6vCBa0QIvJR4asAPyMHtw9bSkouOAyrDP9Rd
         9DIg==
X-Gm-Message-State: AB4q+uGunIg90Ub91CJmHmdOZJK4/nnbfzGbJFZ2slqHntBVKvX/i882
	Z7WSr9p+R5cxA+8VdtUV++k2iB3dwS9ltpbWDC7n4bXbiVPw+T1fgGoFYXcQ0SWoyIs=
X-Gm-Gg: AZFdTZe1gbOtJmw5gl6QN3S9iTi/910TCYphCf6QJzlfZk3cCSoX4KunRJ3XEtFMCzZ
	AIS37XV0oPoAed2fxJQRKrr0Gun6hOoK61mnAa34N7G5fPGsPaR0jLHP7GQo8i08/gg0dY43g1i
	3l1hA0hADFheVGzgfUugw4RVU0lzIRCW12UBDYFIiN19uDk/1YdaUpnPe4TxO1dqkKTB7DbJUqy
	zSjAGYjl1Sz71xdhjpP0pzFbrTQIukFz0MFR6sBnui/9izPpjRJUqIH9rJHfhT03v1HqKWbZtZx
	UPzr5va/UFgNuNshIScYZm3cUPpYj1fculAt2mEyc+z5kQaeQ7PA2mUy/M8fYlRGFwFo+rOpg4S
	IduBPjPeJUwWgeHp0bX0f5FgE0HSk3qSrp0/YeJxikb1qkY7yW4aKmFt7AqzaikW3CviHkCkEb0
	j6Zll/bEL9xWk1XR6IpIng1kn6jMJEjZ/ysX9VH/zjG3T22ZbvM40LjgA2bF6DjGPst2IL+oRnX
	JaS5M8lIY/ERMiTnuTwHQtBrLRbjJQ8+BVYiEpf8uhZBcFCm8jQpEcRNmAKt8aBM66dS8W/15eT
	N3idOAk66jNn7hGf6LYJ3Dn4AL+ILEY0tk20qaO8a9M1BHdYgrUYUeoJIedIzMOZF3+ooo2lN2N
	dBHSzPKUhrUlgtbavO7HsRRB+7gp821P/fv3SrSEAqjq4ASVef32wbemSFcW6EPPNFSXoYILT61
	HeLqDykRd86DyTjtonjT1j9wIQxz+juCkGrEbhvuQ=
X-Received: by 2002:a05:701a:cb91:20b0:1bb:388e:31be with SMTP id a92af1059eb24-1c9b669b4dcmr28393178c88.7.1798736755964;
        Thu, 31 Dec 2026 09:05:55 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm105634290c88.12.2026.12.31.09.05.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 09:05:55 -0800 (PST)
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
	jonathan.lemon@gmail.com,
	milena.olech@intel.com
Subject: [PATCH net v11 5/6] ptp: ocp: keep ART SMA state unchanged on a rejected route
Date: Thu, 31 Dec 2026 09:05:45 -0800
Message-ID: <20261231-timecard-ocp-v11-5-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231-timecard-ocp-v11-0-ahmadexp@gmail.com>
References: <20261231-timecard-ocp-v11-0-ahmadexp@gmail.com>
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

ART uses a single mux register per connector, and its setter rejects
a zero selector or a selector not supported by that connector. The
shared store path tries to clear the old direction with selector zero,
then changes the cached mode before programming the requested route.
A rejected write leaves the cache describing a different route than
the hardware, as noted in the v9 review and again at v10 boundaries.

Use a single ART mux operation and commit the cached state only after
success. Do not choose a replacement route for a DPLL direction
change; a request without a usable selector remains unsupported.
Leave the dual-map FB and ADVA paths as they are.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 1058135..91440c8 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -331,6 +331,7 @@ struct ocp_sma_op {
 	u32 (*get)(struct ptp_ocp *bp, int sma_nr);
 	int (*set_inputs)(struct ptp_ocp *bp, int sma_nr, u32 val);
 	int (*set_output)(struct ptp_ocp *bp, int sma_nr, u32 val);
+	int (*set_mux)(struct ptp_ocp *bp, int sma_nr, u32 val);
 };
 
 #define OCP_CAP_BASIC	BIT(0)
@@ -3316,8 +3317,7 @@ static const struct ocp_sma_op ocp_art_sma_op = {
 	.tbl		= { ptp_ocp_art_sma_in, ptp_ocp_art_sma_out },
 	.init		= ptp_ocp_art_sma_init,
 	.get		= ptp_ocp_art_sma_get,
-	.set_inputs	= ptp_ocp_art_sma_set,
-	.set_output	= ptp_ocp_art_sma_set,
+	.set_mux	= ptp_ocp_art_sma_set,
 };
 
 /* ART specific board initializers; last "resource" registered. */
@@ -3543,6 +3543,7 @@ static int
 ptp_ocp_sma_store_val(struct ptp_ocp *bp, int val, enum ptp_ocp_sma_mode mode, int sma_nr)
 {
 	struct ptp_ocp_sma_connector *sma = &bp->sma[sma_nr - 1];
+	int err;
 
 	if (sma->fixed_dir && (mode != sma->mode || val & SMA_DISABLE))
 		return -EOPNOTSUPP;
@@ -3553,6 +3554,17 @@ ptp_ocp_sma_store_val(struct ptp_ocp *bp, int val, enum ptp_ocp_sma_mode mode, i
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

