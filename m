Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736752;
	b=kIw2+hIJV5vFMb0kZgDZZFJFiQe/PxZ9NPm6cHS9I+RdvF05Rdpz5E8H/1nRCRKnOk2F
	 0p2GV+/ozdWYoc+CTYYqoSP5bFiYHu29LlWT8E1hojoOci+K5/7CJf/f+W/nPNfqbbvf7
	 opvU/wZqkb09cWaEaTFcQdBSz/COMjSdjwBSA0v0iucMaSBhLYI8YQiZ/TWBPdbyVV4nt
	 Q2gQzzD74cISuMkhlMRknpWbtN03TvLyiKcpxWXQZfScCG1Y9LD8z2cAiLHhtk6zvHY58
	 twac2ITBq0clazSC7CpsqIJK2aWXodRPQifFhCPamhk+f1nDRfpnpkbIgdZBlsErYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AQoaFUWFjBuMzX2L3lXmbIUzfo7apBeXWc9HMdb/Ivs=;
	b=3IbT5kRgyuwqagQ3wx1UhTB8fz0mgKku+TvyPzc0EeM2a3Lo4Z0Q+EuNyUYdgTqCdPna
	 An48AVtq+vjww1+RDUXYTFra3M6D0xRfSYlQ7NiFWHJo9ebuZIg6j4i9AMt/UGKoLKzab
	 T0cEEVq2YnGXnkFZtK+ItbfemYWeGYnrbgyIShCgL/y5RnqHGAWGuArHrCXoqZJmvVBMS
	 9IQjPgALu++FbGL7piKrUqXYsDPHcAg2i8j73VYBBBlmT3kYMrE1qU7obHR3Zycd8sh77
	 OatRNXUVzdLQiEsYttHDs+o47H1+Xjkqs7OTOIAzSVUpT5Ich4dOuIjnNmtcRXQbI9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvHOKUxa;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE301606A689
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE301606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvHOKUxa
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2761c69fbso16507725c88.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736751; x=1799341551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQoaFUWFjBuMzX2L3lXmbIUzfo7apBeXWc9HMdb/Ivs=;
        b=OvHOKUxawf88daG0ZNX8KtUSAKE80aRsZm0WJMnDrLXoMbNTY5HOJytVqmlcHxLks0
         6w/LJbG7XalHDorUe24p4BR1wydxKin5y4MFbDPV6y/4jKicoJl3XRYwMqkuF/3cik1/
         KvifTzuqrCPyd6+dyqrSqXd3NWWsPem/yQ05E2l6yfkRhfYvqEwAUzw0EsTzpO0Nb+na
         RtMoJ1P8/q1ULw1/l6hgvPDXchkHTjfXJKiOmX9sk9cXrkBAyAD7/8p6Q1rbSeulnNar
         WOawQL0e+JolzN4rduwUc+X7Y3ZQ6oi/gEDbeO6poZRdS/b9pFSnc2h7lLOwRhjZsoVh
         YLfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736751; x=1799341551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AQoaFUWFjBuMzX2L3lXmbIUzfo7apBeXWc9HMdb/Ivs=;
        b=dyddOFCMFnQktJMTHHADpag9x8EkRaW+wFvw6eAWlqZ5obMej+PosO6JlR2pN620qR
         3m5KHkAD2t1pPs5eWow+g/MXxQ71mhRoBdxQ7G8nohW5Fw+t6ZmH/fuJyMJt+6yunYxp
         nT/iLFDvbwUj3vSh+TKENUaL7R1ktm4km5OhJcQe8xqTYw7qA53XU7s7+Or13AClcLYF
         dECSE8jnUL+OII0twoi8Y2iDTkxlOCqUJjLpWfy6v+IysCnhocx9Vn5/JuQw/QocJ/np
         vsZUkVHvgPtUlvINuXaMV4yHwrqRUNi14I+KnSVXYXVloMRmuOQWgbEFJhPZWUMJuflI
         TlVw==
X-Gm-Message-State: AB4q+uH+XTPCs7FtaxJDUK5ZHV4I3cPHMl6WIbfr3EPQhpHoH6Oi6TJb
	WFnYrnZBzL7CeWq2cdFkyLu5wnHQOMZ1Z9XtlqJy6MDTbm2TGUU61pEp3v2CoR2UGvs=
X-Gm-Gg: AZFdTZeTdeRAFqCyAzaxS9YFEkAK7O/2jCXY/F+A6VeqhbfUCS2itwdWcrZUtvxi1po
	SmeQoJAUnDBilimHNYugaP91TAwfp01Z6eqvfHw8lh4fBtGs0YYu5mPB/Ug/pLr9s5DbT+F2NlO
	1szpySO9kxF/0VeDm/eXfNha5pYmVDx0rx19tEf1YVIfYZwWxyhsFv9irfP4p1m069kGNEViUsj
	6PHfPV8wMdK0JcA7a32rUs5QYomyqjGyBnU/9chxmxmn6CIkN7HyewCCxdN2mVmXm2Ci1RVmIlV
	g8NVqmfu0Xs0EdKLyBdTYexrb5rAxesKeSrwS3oUw2HhCb7xIsPXfrNtc09UTuj3ZLRhUgUlr5y
	H+2zN9TRKgDCimp+n5c7WMXJzI2qZ/pGbG7xFl6OzG7gDxA/CeqIc1AkvTELSwznFdgy1YztzVK
	2AhUPrO7TByBrtj2Fn8QZQytrg+q+Bs3jIPG+x+vGR0FpQKAslB6R8omTRHiz1JGLuxNdkr7Kse
	xwjQVzbNQJKGStZsHS+FnTQhxCO8Vy5wjUnIa8dq0/Hag1g7t29Cz0Nsi8sqZDw0zra0FLtDLOg
	j47EmMFMnoPgM2shw7aAFgqmecOtKjQUcL5h4afOTB66qKTTRvZ5nA66gY/D8Y3flwu3J1+QYu4
	GL+sPNLPNH5jFdCZVnGnJrDeN42PCVnWlCwVGqrArlMmVEdvD6JTXpon0KAvnDzUD/zrjSAZmGA
	n+oJ5nV8j3AD9E9DKfKb5zVw3rvfDFw46w+/VcoVtzOD3lk6Dw73SY7ScxyooG
X-Received: by 2002:a05:701a:cc4c:10b0:1dd:cca0:f921 with SMTP id a92af1059eb24-1ddcca0faaemr8755252c88.21.1798736750740;
        Thu, 31 Dec 2026 09:05:50 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm105634290c88.12.2026.12.31.09.05.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 09:05:50 -0800 (PST)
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
Subject: [PATCH net v11 1/6] ptp: ocp: initialize SMA connectors before publishing sysfs
Date: Thu, 31 Dec 2026 09:05:41 -0800
Message-ID: <20261231-timecard-ocp-v11-1-ahmadexp@gmail.com>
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

The FB and ADVA board setup paths publish writable smaN attributes
before initializing the cached connector direction and capabilities.
A write in that window can bypass the fixed-direction check or have
its cached direction overwritten by initialization.

Initialize the pins and SMA state before publishing the groups, as
the ART path already does. Keep the no-SMA path for ADVA X2 and the
existing resource unwind. No selector writes are added to probe.

The v10 Sashiko review identified the ordering issue. A source-derived
test covers publication on FB, ADVA, X1 and X2, with allocation and
sysfs failure cases.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Fixes: ef61f5528fca ("ptp: ocp: add Adva timecard support")
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 290bf6d..b13703a 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -3171,14 +3171,14 @@ ptp_ocp_fb_board_init(struct ptp_ocp *bp, struct ocp_resource *r)
 	ptp_ocp_nmea_out_init(bp);
 	ptp_ocp_signal_init(bp);
 
-	err = ptp_ocp_attr_group_add(bp, fb_timecard_groups);
+	err = ptp_ocp_set_pins(bp);
 	if (err)
 		return err;
+	ptp_ocp_sma_init(bp);
 
-	err = ptp_ocp_set_pins(bp);
+	err = ptp_ocp_attr_group_add(bp, fb_timecard_groups);
 	if (err)
 		return err;
-	ptp_ocp_sma_init(bp);
 
 	return ptp_ocp_init_clock(bp, r->extra);
 }
@@ -3388,10 +3388,6 @@ ptp_ocp_adva_board_init(struct ptp_ocp *bp, struct ocp_resource *r)
 	ptp_ocp_nmea_out_init(bp);
 	ptp_ocp_signal_init(bp);
 
-	err = ptp_ocp_attr_group_add(bp, info->attr_groups);
-	if (err)
-		return err;
-
 	/* boards without user-accessible SMA connectors have no sma_op */
 	if (bp->sma_op) {
 		err = ptp_ocp_set_pins(bp);
@@ -3400,6 +3396,10 @@ ptp_ocp_adva_board_init(struct ptp_ocp *bp, struct ocp_resource *r)
 		ptp_ocp_sma_init(bp);
 	}
 
+	err = ptp_ocp_attr_group_add(bp, info->attr_groups);
+	if (err)
+		return err;
+
 	bp->has_cpld = info->has_cpld;
 
 	return ptp_ocp_init_clock(bp, &info->servo);

