Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922493;
	b=gFsNifqYrNMxQZrP4f8tu/VQn8oAGYc1ytBH/kcn65gaN1M2XU6thwjrlT0e6z3oiLN6
	 I/bbvxG9M85Sd31gfMA7N5VU56JQHVmeWoLuUOi+cTSrRLKxUdzG3ScjJ0hELx/GC3jgD
	 Zz8iVArLr3RswKmcUZpjCnc1bbfXpwITUdVrO84HWJFg8DTwhfcLG1E/kqudq15LsAZuR
	 FIVcmeoDq+oLR/Lwjv8HSf5TBjQL2sEnn6L2GsW2JPpdNkgPiXdld8oGBkGLHx36mSAqj
	 ZFYlXVgP/hufVLzNUpGs7PW26IuiRCpFfZ8Gglk8a2MGh9u3Quo7y60EZIMi7AmWbSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZMRyh4KkIjjAiAKSJOiFY5YrhJlbLCCSI+3zjyT3Ln4=;
	b=U4mYH7Kn5RXZ+ke/W+n/4j4WQkUauP50JF6V6VS1/GPT7/WLj4eF0YvvO4vFVeIY08NT
	 vBp+fB3nV4+SRn9mt6HC0fLLETg/vPX2SXWSwdQPx8h383IwpRdc4toyCvBf91kfkWrwO
	 CYRR051IvPO41vl50xuw7eLnjeeiwwNfT6P12BnOqvNHPVOeH2kdOYc8Bgc7XH+rJqp7U
	 SqWwMLCMRK6VBzI6CiWM7J/ibvYtAhWi+mXPsd5RpOFmGlk0xqTyPsY6Whqwmc9++tMux
	 IO2dUiAYDrmvmqgbrZvjIcCATkwWgpuuUd8A7qJqTKWrBVd4Xqp0vc9IXwjRuZJavbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN7cjOuc;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF41606A334
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF41606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN7cjOuc
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so1996897eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922492; x=1797527292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMRyh4KkIjjAiAKSJOiFY5YrhJlbLCCSI+3zjyT3Ln4=;
        b=FN7cjOucG+YPE/0jFZA21jfPFcUAJWLVcEMadPkkuiaS7W0wfh8WQcVSt9O9OyroZL
         GY9vD3RNx23mcGkdwvteGrRObLpSYdC+G6YBE3Myxotf6KW5a+lm7kCdendarYY/IM+1
         Aa+qi5Oe2O+zBPwkbMc44jPpU93QX8bECCnVBW3XSH5rGsk0W+kL6ssS9B6R9XpIDBJq
         CLBqBC9slfiD6CX7GW8AJwu/2ejEjtShbx/9U3OW7Cej7b5HQbBmIyyVg93HTZlVl05d
         +bzRzkUBaDLylE4x56VOUJ/tjR1WOzBPsBFwe7m26BhDfDdDMvl5z10zKLqrBU9NumhT
         ZpTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922492; x=1797527292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMRyh4KkIjjAiAKSJOiFY5YrhJlbLCCSI+3zjyT3Ln4=;
        b=JoJAra6MY1WcMJfo3jOdg/LaTlQjVtNmB1WRFbpGwlUdxECVmD+pjw2tRMZtmKINIQ
         6vun3EzBd1GJ4b1nKi91fnObtyrVdqA8aVUODfRHZ0QW4Ak7zXTWNt2JJkb4N7ed2Dmf
         QV3CY0TLXbvC8HKll21J64+Qs01lB8dtjJi58npPScIxmJNaipEqfO4OtJUfvXkGlnUQ
         YkzQkR/49QAs5Zr16IIRW1XfI/BrLc/c6bChuaJDtIaDn76ZCqL43G86SBhYkIj/FjY9
         m765WnVkdj0Ri1ZcDrMoInN6gl2iLtHRt/WL87dkDzeZXlYg3HNrnoBGb2Q6CPNxbV3u
         2syA==
X-Gm-Message-State: AB4q+uF0GZ28wvLn4d48HdwP7SX0cF565fdVJ2kVZNm2+09QRtFrChCM
	IkJQzDPOiKH0pAuAbnI5dsRwvR0h9wPDAGpayVGRSmo931FHEnDI+Nm3YbZdHdjTS2I=
X-Gm-Gg: AZFdTZeOjKYjMlYL4Uc06lOWmUymSUS293gtiluJ4Rv0HNOOzw9WbXitvCvgIVqzP3X
	lSievAPK8LL1MIWPO9IE5qxJu+y4mPYB8gZx4xcFpY8R+HCoh2UsAO5PzpxgmkOMaSAraIoSmnZ
	m/CTXVkjzKn3K0xuCVj/X9bnvMCe8V8OyV1oMuuRj6zEJHyd1qUGsRVP3eV/VD//SUb8XdhMNQL
	fCHY9S+o6KBnk8EtH3v6hUKCCaTtDWpzxKbbY0kduG1RQsxZKa5443PZmFGtQQv60ihyhwf9UKJ
	JsNO2OmrIHIPDscwBa3U5VSPLqe/5V4xbRYMY8pjuBmNaAfK4dJzARo1mv72bQf1exCsVJrAerk
	j+CBrltMSMCL3peVmXOzaOdETxGhPPQd5fBG0oOzVSawtRDRugb91wN2OPna9kY6uRFJEucRWaz
	nuOXXD88IzniUnw9y4gtC2ZNrIqSVHlMQWi4MnU0+wPN95qR7980WoiFcholAA5pwME4WKiLPDc
	uA+/xXMVhFjc2vwY9zNiigMr5OTHF4+j6HjxaRhnCCcnMuMct1HzrviYPc3xM0SgdOBCZi0avU7
	7VHoffShKrkZcXP/v7sgybkPwpvuwwiQt3TVw/hPGvHIJW1m8QjmkYObEZyd4n0OEsXISD8SsAE
	20VSZGSStLnJ0Fe8UoONWxFIATFlDiksI2yvq20+Uks8A5ngu5TTYIprjbnZZ+3ltseIPsahle4
	m7cVrx4mfIFeMJiiS1wQ==
X-Received: by 2002:a05:693c:87c5:10b0:386:ebc5:4747 with SMTP id 5a478bee46e88-389bc3195a2mr6246333eec.11.1796922492004;
        Thu, 10 Dec 2026 09:08:12 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm19996419eec.25.2026.12.10.09.08.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 09:08:11 -0800 (PST)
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
	arkadiusz.kubalewski@intel.com
Subject: [PATCH net v9 4/8] ptp: ocp: preserve auxiliary SMA routes on DPLL changes
Date: Thu, 10 Dec 2026 09:07:54 -0800
Message-ID: <20261210170758.5783-5-ahmadexp@gmail.com>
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
