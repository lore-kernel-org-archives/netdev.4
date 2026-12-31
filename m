Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727029;
	b=d/IaHMAftrZJNkqYc2F2MuWHkE2AvnOyqSRqdeyjj7SxtluMPUAO03F/7OFNDrqJO/iF
	 vkw5L+off0kS2BruZatEzVYlcvLs73GZTKoe9iATNkjz1Hw4nMETgOkAgOphq3wlAuFE8
	 +fMvYo+rUDyUKaXOTxjaoqtgfEhUkkDXh8aOM+jGqkfcgqS/L5Hc5Tar0+fWMyb8mqjn5
	 C6fLf5uqtbOI0tLzImrJ64I0ohrc2IaJ0gsbRZ4NIx7p6zHqLa1rVX2y5MV/t4YEFAGFK
	 o32Z25pQU0GBh4u9CCxT/n1GwWkuQj8RGS9FHn2JZBxzceLWWjZO+U5YnRPNT0xru6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0MI26LY4CazsB5lKEAaB85nsigJvt6f4Pnu/y6MKNXk=;
	b=NRvsAk18FOvoeUur6ih0J7XtKw/AIB72UQRV8P3nAdvjyK3Wqie2HRWUzUg2WcSOib/s
	 M3GQL90g97MySRCW73kSurq/rG/KrodGaXK9BFzOlbyDYmGrVWvgUfEEePkMqSbNN0tff
	 k6WSD6j2j1cRc4E/NV0dKeNRtu2DknbjLMslfpoajiRDBfG2f601PBtZmUwx+0EsKLsY0
	 reGSovLMjStCpOFlkliU7nqs/drqa8NBHBruHtedH9Xi2gjWBbwI9JDSRahHeH/TFpNaa
	 m7tKoNj2LNHqephgbfBqcMASUStiFzcYtm07Y0cPajVOiu9Ryin1SCeV/Z8Apd5eb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXDhMwXb;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EAC606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 14:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXDhMwXb
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so2044094eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 06:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798727028; x=1799331828; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0MI26LY4CazsB5lKEAaB85nsigJvt6f4Pnu/y6MKNXk=;
        b=zXDhMwXbHzSmz29dcPfu6LLdAb7gD4w3GF3Vhx893fswwBpGMeiK4pi+1Be4p1V040
         bqoM3YDDI09m0WEg2S7+HSh1xObahxNVdR+H40yUWji0uc4LB6DTurRdEqXQ8rop6iho
         BDYGQYLxzrVi3i/hsdK4VUGxd+VxZWwjm1tSof00fPfV141LN1x2GUvxwlxdIT4J00Hl
         3rYOTtqVnXWIQdQ2v747YG3mvY5n3Ez5KxUL22D/1i/C7PncsEhfElxrvMGtIQGBZQuF
         mLxKbUhETHvgBfLZ6C9V66DsCU69N2j+UOaL8DF6spu8+niNncDehFZfZihygsmJFoP2
         m6Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798727028; x=1799331828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0MI26LY4CazsB5lKEAaB85nsigJvt6f4Pnu/y6MKNXk=;
        b=TfK4YExcRZyYGIpN0pCOwsr8+plTsiEvICxlQO/BFWTvwnQL/PCIQqZALrT9TB9Qaw
         ZQDmDCJPmLDRe+FIkFZ3ABpWRghb74taFScrZlrX8mkVmrtTWGH0HS/8MZcdZSbHgIyC
         03C129f6HsYgwI9ijIhFXettLPzS5NDphgBCQ98UbVPIQVqRB95HFH4Yfuo2AaEJZuxN
         4aPDQEYxEI9DUsuTfmaES6Qf1vml4zX07rEoEMTU4YwYF93/dxhRdAs9lBEKH4BfccUh
         z2u/QiBlU5TGQ4vdyDWDX1H+ehFe61R5on6JSXDoJ5KG+eD3Ja7XcyzWYu/YX43r96Gv
         rJHQ==
X-Forwarded-Encrypted: i=1; AL+hErES3RURG2mz+6CFZubksxzsrZv48jon95yhjQe0eZuX6IP5lYQZvfsZb1G8sZuTa7S8AjnGQIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsVTHl8hDAWkHrUKbhJSQc9Bd1xpXf0rmshqSe58FDaVaqY5TX
	Lrjj7MIu0p1r7D5tHVJQZtRxJBULAIiWrME+Ls4mUbEK4WVtbZ5szTY=
X-Gm-Gg: AZFdTZehBM/GddnVphU5Kt0nCjo/I3X3vkLPwJHcYLGP3b7Q5QrKEW9ut8Z6KwVYPQE
	DuaOuQr9Y0+IaJ4ea1s4u8lGpgoKgLKBqVEU5CJWHOjfyTOoMaCRt30CzeR+/bE0a69Y9ByHdAV
	Si9GK/6o/faX4UHaG9irmZxDOYw2AcdltHvEOJ92UYV/Qe+b2diiObdCdokBLd6U0Gd7ntv7YSh
	1bgzI7ZAydrkCl7xGyZl0miVEnVr8ke2t6pj/SNG57KzRj9ylH5J8wGwHc8ElUGzKbCL2UdeVGS
	SLIU2B9fs3dbsiLcOexOtd1n3p0hw0dc399HUZUO14AMJlFlE+RyXs45pcgov7BUXWENMhiglFm
	ZzE+4f6qoudGXpZKj5n95nd8JT1ZuN6A4gmU8YU/oK5qI1uYb6oqv9VqI03S1g6lG6JXwDavC4P
	hpGEZwr9GYp166HsI+anrEoNojis/TewHgy9o1QI9Sw7pqGhE2zmyLhOB/eYs4tifR3HLmGo1Pt
	6hP5pjNzKD1c+Ubtpz5SaEpRfrjVKvNVQdpXpdEziEoSTavl7t1ycP0rS3Ubmr7ZJIxP/vm7SIf
	/FFu9HDfYQWQH9ofMqZCwcfowxifKHqnmonKYUsmcSH+4onhOjACgUJItUxFZQo=
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr36338315eec.26.1798727027489;
        Thu, 31 Dec 2026 06:23:47 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c6:5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm83263435eec.11.2026.12.31.06.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:23:47 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: elder@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	crimson1984@foxmail.com,
	netdev@vger.kernel.org,
	Murali Krishna <muralikrishna2444b@gmail.com>
Subject: [PATCH net v4 3/8] net: ipa: don't let init_driver_work run after QMI teardown
Date: Thu, 31 Dec 2026 19:51:58 +0530
Message-ID: <20261231142242.67398-4-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231142242.67398-1-muralikrishna2444b@gmail.com>
References: <20261231142242.67398-1-muralikrishna2444b@gmail.com>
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

ipa_qmi_teardown() cancels init_driver_work and then releases the client
handle. The client handle's worker keeps receiving until
qmi_handle_release() stops it, and if it handles a NEW_SERVER for the
modem's service in between, for example when a modem restart races with
ipa_remove(), ipa_client_new_server() queues init_driver_work again on
the system workqueue. Nothing cancels it after that.
qmi_handle_release() destroys only the handle's own workqueue.

The work then runs against a client handle that is being released, or
after ipa_remove() has freed struct ipa, which the work dereferences
right away.

Moving the cancel after qmi_handle_release() isn't enough on its own,
since the work could then run while the handle is being released. Use
disable_work_sync() instead: it waits for the work like
cancel_work_sync() does, and also makes the schedule_work() in
ipa_client_new_server() a no-op from then on. ipa_qmi_setup() runs
INIT_WORK() again before it adds the lookup, so a later setup starts
with the work enabled.

The Sashiko AI review found this while reviewing an earlier version of
this series. It is build-tested only (arm64 with W=1); I have no IPA
hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index 545d518d5be11..fb917b174817f 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -589,7 +589,11 @@ int ipa_qmi_setup(struct ipa *ipa)
 /* Tear down IPA QMI handles */
 void ipa_qmi_teardown(struct ipa *ipa)
 {
-	cancel_work_sync(&ipa->qmi.init_driver_work);
+	/* Disable the work rather than just cancel it.  The client
+	 * handle's worker keeps running until qmi_handle_release() below,
+	 * and a NEW_SERVER it handles meanwhile would queue the work again.
+	 */
+	disable_work_sync(&ipa->qmi.init_driver_work);
 
 	qmi_handle_release(&ipa->qmi.client_handle);
 	memset(&ipa->qmi.client_handle, 0, sizeof(ipa->qmi.client_handle));
-- 
2.43.0

