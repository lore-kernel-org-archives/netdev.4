Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690807;
	b=uZgZSGemm6MDXlIDQbuwxWv3pqyEO1/kyecm4QrQRTuvJ7uU0zgfV/d+A4gZnE3B1bmi
	 jqO9PhjzXBij5Uz/+lq9UV8x34rvuYUbsBvGMtmk2wfGa/PVnjOZOSDDoO/9WCYWc6ewR
	 1lsL/t56+WBP62K8cH2H2pS+5ZmEp5+3Uso5Ac7DVCq4tC7iw4Op1kKLJ7bDzyIp3KpTD
	 xbpXTmXRoqorQYU4IEmyEWAUr2MRPYeomaF6JSGm1Nb8k/dukMsqgUCdOhKvRHOE7KXgL
	 AqoxjgzVNiG2Wy1bzExc8iFGiGYb1mOQIo8abs9jksZDxZdOQ10jQRZJ0YdMhRswsiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZMRyh4KkIjjAiAKSJOiFY5YrhJlbLCCSI+3zjyT3Ln4=;
	b=hvwFI5lZeN1aVVReGWAxCPu/6e2loRFRFP7Fu0B4YuFWMte5J3DdlUEPu41WQ1Um98Ss
	 YHoFawMmII8UjwNWHkXgZJtOmHvWQfeBGBCyqpse1Xxkyl20DuFgrdErhNaw32nZv27W9
	 GsKO4zyb2iQGVO/qZa27xL6ZxE1qsogzTGqeZnscnUsKKWN1v6uZj/XFb49WLnAUQeIbY
	 +a8kJzRf3/pmjD8cmLY3Aqyz8UmU2/iiymPt10sBjK5xIbgq5puS+eKz4RCn6IpbW1ZVu
	 KkXmbPoG2TUNE6q1GHM8YNR+Z7WNLBt9/0rcXW+OZaUw7lh0KHyYIEb+IAtVZKRlzKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i/PrNHTc";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABA3606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABA3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/PrNHTc
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3767261c88.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690807; x=1798295607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMRyh4KkIjjAiAKSJOiFY5YrhJlbLCCSI+3zjyT3Ln4=;
        b=i/PrNHTcMaTaVBnwOeiT/kFXhfu27nHNLOrn9Uw93licd3SnVVxkbTpXuEzPYoUZ+Y
         0AL0pJU2WykLXppn+Evd8iWWAPMciRVeTYfM+FkN3U2qB7deCZ94PPIiM/mVABM1FFK7
         9fAWmcR5C3dqv8prJLAjQODCs7Tolw06FOKE3Zq9jEPuehJKE3uthIzjscaDYDtz8T5S
         Z9xai5EuAFbGP9IIesbsJgoJrc0zNlN5QUW2QQ/kLGUEfCizFfcb6JYPmmX1XLV0ezgm
         szw/J3DareKwlJ9/cq7SU/vuwkbyq3xoPxBQD8wb7KcIr7BCxz+9w3JmfORd8qmloCUj
         a/Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690807; x=1798295607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMRyh4KkIjjAiAKSJOiFY5YrhJlbLCCSI+3zjyT3Ln4=;
        b=JOKnNjEJ3mfcmj6UPBb+dSUaP2kG2D1BwneoYffc7N4lQLJg2f15MViP436bF/wCdt
         ZqCdUPclYk4/yfUb7llG/c9UfkOVW3WnmS9ssZE3tD/rJK+9v70tr8TEBhWxLsNvAY4r
         jmB+WJ7fOUBxxOjPK9bMiSorzghtJzeJqrx7SRHBiiO5LBBgxORc5l/yGf2h1h6LzwJi
         kNNL0hCh5qaRdlmNtpevbTxRAdQq0UUFOzvPQ+skUQuBmBO+HZQd2LttcKIWgzuCsoWs
         Hyrk48vJxeBHrGE5XNKNKacSXQc2nbIeBU8EtHpxrlS7gGciKf57TXjJ2rksuzjqJoEv
         oaXg==
X-Gm-Message-State: AB4q+uFjS1kPpo+aRENr/9BjvhVdESgVFBDEThu0epE6h01HjAbI6bw+
	hi7+SzTd/kbZwZOFyT4KCezCaP2uRiUsIRpdjhg6Q7d+rBGTgA+GYeNtMnRl7/KM6PU=
X-Gm-Gg: AZFdTZdHkUi44vqCDr96EASaMXYUyeUMXiuDU3D6/74A/CG5K4rpSU2LLjJX7ckHRMt
	TgSJFElT9B4xe72GS3vN4KuQ9H23b/yZXB/aKH/PAH8XuEJ1Nj3yEy12slVqFCNkwWuHemUNie2
	gQcTCbc5tXqdWbQHIe8cqnk5orW/UoXyVjXcWblratvZ/Bd2XYJzkpoLuxHXuTshplzYQ+6IwCD
	LbE9chkayRpQtL8jIaqJ82xTpetRfKZlKLiT4o87ycHUieV8MuYlSevyGUJnS42ZUZx9AebgIc2
	QCQ9/6b9iyW8l8pDbwUXn/84JsEfP3NFefSICsvwfjoGttow8cp5zamlDVCwd+aqpX4l8wMcrYI
	7+WBWqcMpP+/GT+NCNNMrtzZ5huSzE8WIUmiO+RYwOvG45GC2Bmx0fNmdgzcVchiIdXuVZWlnST
	ditbbPixhGSXre0twCctIT3vTy2QS+tGXJdqcwJkWzJwBslXywHJqV/h842j9Q9HK9353zunjiC
	NpiWe94U6jf0zPTA1yCLYU3bScSQnbjMXaFbD6CKG0gPVkd68ra2h+AXgH7Qz0bLZSdP4WXe3/S
	flUf13V2hMiX3qQ0lLcPfs4NcwghGrn+teqRTmg/VyNNg0OK6zvWmWhYS8KvbWj8xwcoIHu6Zq2
	UR+D/Crxh9rakcKjWjGrsK9bP4xz7rLyar7uHkr08XBYleeVz4BuuhypnDi8b3f1Y0UAcB+qtXE
	drYj0uY4J1k2yzr9tBWvY7g0E13MFXVLVmjK+4K4ODoia7bq/u8FeqKW2mTt8t
X-Received: by 2002:a05:701a:69a1:10b0:1b0:430d:d81c with SMTP id a92af1059eb24-1c14fa2ae4emr1941221c88.25.1797690806516;
        Sat, 19 Dec 2026 06:33:26 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm6618767c88.3.2026.12.19.06.33.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 06:33:26 -0800 (PST)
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
Subject: [PATCH net v10 04/12] ptp: ocp: preserve auxiliary SMA routes on DPLL frequency changes
Date: Sat, 19 Dec 2026 06:33:10 -0800
Message-ID: <20261219143319.46964-5-ahmadexp@gmail.com>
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

A DPLL frequency request replaces the complete input selector,
discarding timestamp and frequency-counter routes set through sysfs.
Preserve routes without a nominal frequency while replacing the
frequency-bearing source. If an auxiliary route is active, reject
zero-encoded 10 MHz with EBUSY and leave the routing unchanged.

The preceding readback fix lets the DPLL core read combined values
before and after the set. Exercise that path in an out-of-tree host
test with modeled selector registers: change the frequency on a
PPS1 plus TS1 input, read back IRIG plus TS1, then change back to PPS.
No card was tested.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27456768/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 14e4aca87954f..0fcfbb5864179 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -5902,9 +5902,10 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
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
@@ -5916,10 +5917,28 @@ static int ptp_ocp_dpll_frequency_set(const struct dpll_pin *pin,
 	for (i = 0; tbl[i].name; i++) {
 		if (tbl[i].frequency != frequency)
 			continue;
-		if (!tbl[i].value && sma->mode == SMA_MODE_IN &&
-		    !ptp_ocp_sma_has_default_input(tbl, sma_nr + 1))
-			continue;
-		err = ptp_ocp_sma_store_val(bp, tbl[i].value, sma->mode,
+
+		if (sma->mode == SMA_MODE_IN) {
+			if (!tbl[i].value &&
+			    !ptp_ocp_sma_has_default_input(tbl, sma_nr + 1))
+				continue;
+
+			if (!sma->disabled) {
+				val = bp->sma_op->get(bp, sma_nr + 1);
+				val &= SMA_SELECT_MASK;
+				for (j = 0; tbl[j].name; j++)
+					if (!tbl[j].frequency)
+						aux |= val & tbl[j].value;
+			}
+
+			/* Zero-encoded 10 MHz cannot share the selector. */
+			if (!tbl[i].value && aux) {
+				err = -EBUSY;
+				goto unlock;
+			}
+		}
+
+		err = ptp_ocp_sma_store_val(bp, tbl[i].value | aux, sma->mode,
 					    sma_nr + 1);
 		break;
 	}
