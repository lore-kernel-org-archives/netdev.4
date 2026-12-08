Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689980;
	b=rm7BQtcgnye3zXdzRqmIpTw5a/mSB0Ca3fHxjHUx77NnyvtnMURbkbJ0XoJpuT45dNEF
	 jLxrzF8BI/qPgo80vdgtmNQmA52MMNVJah2QwuWvaADbQex3EzmFDhWf8AyWamKtmpHs5
	 anRxP/O1Tv/0Lo8OX2i+WUGdUoDz3CSxYrAe2Z3zdtof4VhfRr3QfyDd4Wkes7mUhYGXZ
	 aZan9iFRXxV5RIPitX4opBj6hzbnL9oo22he6CI7V5HjXnvEgIYA+Z0DGjudf1Ml1wG+v
	 auFsSHVQQTirB/C/RRZLOFpb1UPWOuF4tOhxOqaim3Abfrj3Aetoib8XjRCJwtYPCUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ulDRou3UkU5YcxAjCZk3VsCGUg4BUeRVgu0tyJT/71o=;
	b=in6JceRDrbpnYj5r2/yZPpR2V0/elLFBX9Dl/RNSFYtkyC/x8Ha0+gxeEu77jx+/VjKk
	 m8zqyLu5Kf7kdrN3ZLBgWKYyjSJg+nUZfzQHd5QONXHR5vyoPDmWIPDCSyVFrvxdQggxx
	 q/1jcU2jg/U0olGpT8pwMpOEZIlGUZt0yfgpR1UTZZtRmLSzdsEfRwFrX/usR7niKxy+l
	 pZ8TQxyOLO3aNsgxDK9DO7HoW9NUveFs71iyOHOMDgCOGnMQ0pDH7Zu9TRIdHnjjgxuFl
	 vWXM57jezDku3AyPx5MReA0m/Rc6ie3YuvoTk4jiY9s/t7osGHaN2zB4DG7Zp8XyWNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tH2oiEn1;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6725E606A693
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6725E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tH2oiEn1
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-170135e43c7so659244c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689975; x=1797294775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ulDRou3UkU5YcxAjCZk3VsCGUg4BUeRVgu0tyJT/71o=;
        b=tH2oiEn1SGxlMIVJDSpqaLJY2Rvjk7r15m7nTGG1tqXSYerVh4NDD69Ys/OwXuOuwG
         mb/u2L2RLHxmNDDy654O853bJXuojSplPJzLtQC4rnIN2DpkIElo3vxxFepDJTqS1LUo
         CwQbgVdd+rRmnrLysOAM18DP60vZsKWkCXCiit+IFoKUqb3VzC45uIGYAVdpI8KNCoB1
         MwoaPgbWG7BuH8vDQpUyAtvpJqmTpkcUCx2dYaf2PY5OGEcDcC6MHshkH+XWbocgEIXc
         B/ZtcQJhWBd3ToZnZqudEiprjZ/KOUInFcr/gm++lp6bbTTwrHzO50BnyqIp0WyiAb78
         VJTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689975; x=1797294775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ulDRou3UkU5YcxAjCZk3VsCGUg4BUeRVgu0tyJT/71o=;
        b=zQzMYbQofoazZvU4qcrJQFJIBriZEG1C90cOHrMQmP4R3LDDDwZGAEdnT6sH1UL6UH
         6GGLT6bEIUH3QUxxCAykw4oKEQ0yRKX6wp8m25ttgLjj3Um/tmqZNxLnwyKzbETSH+ip
         DftvS5xEISfIrAJS2NYXyqanqWsihEnN+uT7hrTUETgtvYpTSh8nr1lLxl6vIV4rJdRC
         1wjB5YE64AGeBYPgQMLBdtKohWDR9ZlTU9bSn6BlFSwwR0sVh8cA7C51aMYjX9m75xb9
         NaXfD3b1u3+jObYTsyvMgeXQjRrmY4WvxQTclC5IjOmwfYyYR0bp3PObviqtBcRvs1UH
         vmxQ==
X-Gm-Message-State: APuU4Z81fcXEYCpv8+rJKbiE7zmZv0aNleoFygIZlfKtCzhwk9kYvJKs
	pSp0TIFq+DofejqlJslmgTbu4i17+ywO0blJxZY5Ddal0cKRQ0kVpb2v3aweOelKPbQ=
X-Gm-Gg: AZFdTZdKR9yIN2LoQ4zri5Ic9wBDWI5dCybA1MCS/9miUJesCPdZ+JxLUnvqYUGbwI5
	K3qhgG8+Z2BzCVRLgqSV7RE4s3CPoncoA0pmkVH7lDpb/KGTYwEWT0x83q2TRb8OSy9Ozpmst4/
	4LO7MJaq0sgRasPI3MI6YuIbe6HCMNLx0YaK/JyVAAre1EWsck5u6nFZ0f4OJDlA5+qBq/MDptL
	X1iJQ5MlyBMjUIi+ILLlPjKq9XLRQwoOp57b3gA/BKdPOFMwjR4yfDre4SY3KabxJ/lmhfnG4GP
	JrdIckQmLhkQe3KVw29IfbMPQet66lRYnP8RoFlZGoIqGuQ5vMiH2zILtJZMQWSDUCo6ahgyLeN
	tVdsHmon2VDGTDSH9Crhvee9PtbbCYBEjUiy94gbQc4n4RQgSzF4w+XaDewMRLjIO9YSqJsdsVw
	nj064iL5OKGO3hbazlop/xBdJ1A9tdX4CR0DYI2rQVwTCrWi9XTRQ5hDXoSeCJjrCi9iFC0fUTc
	salJspQCbNQVZ0knH/KiO2vrDMJAlrJcLZeqEnK2m0SGxBk5sU/PNzeRPe2jiYzlX+aONNBF+qD
	dAS2679qgbKTrZLOIsJVRBTyYWPTjullh880w3dwDtv4b386mIJ+PHh1iciA2FxPSnkllklRoxt
	N4IOLFzIEEHrSUdOQnJLIA9Sr43W3+OuLjFsdxI8+e/qChcnvwCuYT+H+Wgg7J6Hs/e3W9qdi2N
	0c41/6VSG86CwvZuSXDQ==
X-Received: by 2002:a05:7022:7f0e:b0:1b3:b3de:9232 with SMTP id a92af1059eb24-1b5d70ccbdcmr11424015c88.9.1796689974559;
        Mon, 07 Dec 2026 16:32:54 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm39761061c88.4.2026.12.07.16.32.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:32:54 -0800 (PST)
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
Subject: [PATCH net v8 8/8] ptp: ocp: advertise only selector-supported ART frequencies
Date: Mon,  7 Dec 2026 16:32:41 -0800
Message-ID: <20261208003241.28083-9-ahmadexp@gmail.com>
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

The generic DPLL capability list includes IRIG-B and DCF77, but
the ART input and output tables do not offer those selectors.
Advertise only the 1 PPS and 10 MHz supported by the ART tables.
The host test inspects the list supplied by the ART code.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27445212/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 734e14b98eaa7..13651549f4a73 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -299,6 +299,11 @@ static struct dpll_pin_frequency ptp_ocp_sma_freq[] = {
 	DPLL_PIN_FREQUENCY_DCF77,
 };
 
+static struct dpll_pin_frequency ptp_ocp_art_sma_freq[] = {
+	DPLL_PIN_FREQUENCY_1PPS,
+	DPLL_PIN_FREQUENCY_10MHZ,
+};
+
 struct ptp_ocp_sma_connector {
 	enum	ptp_ocp_sma_mode mode;
 	bool	fixed_fcn;
@@ -3140,8 +3145,8 @@ ptp_ocp_art_sma_init(struct ptp_ocp *bp)
 		.board_label = NULL,
 		.type = DPLL_PIN_TYPE_EXT,
 		.capabilities = 0,
-		.freq_supported_num = ARRAY_SIZE(ptp_ocp_sma_freq),
-		.freq_supported = ptp_ocp_sma_freq,
+		.freq_supported_num = ARRAY_SIZE(ptp_ocp_art_sma_freq),
+		.freq_supported = ptp_ocp_art_sma_freq,
 
 	};
 	u32 reg;
