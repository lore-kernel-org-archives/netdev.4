Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736754;
	b=Q/SlX6ZduE6eeporWfD01Xi2h1L2sjcsqDFXC1S5spEDmGNr8l558PeBhodlOAYE5boK
	 Mpq8Im+UC34FKljDrjfonBc2xMELYiAlv1oyYXUTVS5tmiabgxtZZFYz302tdRzTMLqy5
	 2cnIWyzFQFckhIvGai7B3y8KNP9vkRaPHh8wNcoMnNxE1+1NJXISfkMKLWYM4Tc+7Sy2p
	 niClDnKYo938gyQtgqir5Pd3tQqvdWsFxVUHtIUM7FhiLkPEXE710K1uq/4jx6hqnKPva
	 57EygwR2NfUnVrqfKLUZOGk9BECVptbM20/2wQV4BqAmvvciTeo0m5SJbEGkTrhICiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TaCHOY1sbpAK1ZkkbIWPMBQ5TaJo9xXL3QUBLNHIjHA=;
	b=mZaCT4FLRN3C+X/VbpGtKSMPgC3W21CdjIphYLP2+GSvSm/Gxyl3KwRgzzY7tDTYqi8T
	 oL2Wv191PKdqGxpH9PJyYp+hku1Q11q+15IW+CZgjkP4gK16qbrG+EIRcxj+E1yNdUOzh
	 s8JaVSrwCPN4eXqYLdLQQidujwlMsFduEyMsc2OzY+qQpFFXj+EgBUepCTcXlgGKGJJ5Z
	 YsG9xpkYZ5NU1Bk0kb3VN7xBKnsQDULi8KmpIVROz8rX/Gi0oZ6j32AE3+CTM4qex4fq2
	 AMRDT6Yj5d3CDoZGC83kmrAYGWJsN4ocMYEhODfF+Ae6F/njc6anNP0ZgAoEKMyN/yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R1O/lBmV";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3E5606A688
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 17:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E3E5606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1O/lBmV
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa42d64daso13776504eec.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736753; x=1799341553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaCHOY1sbpAK1ZkkbIWPMBQ5TaJo9xXL3QUBLNHIjHA=;
        b=R1O/lBmVJm0VqNK6P/RCJDvEGP8aa7i8bUiY/HO5iRn/0uGSilTxAKLwjBrhVT8IIY
         UYaParyLWZwbLzbgKLhKi/N7heT8LBgIjQOGQXHpF6PEHzpqIEmOSiNZqkXoVDgmD6NK
         g8l/L1/uJg7SeifpHbVSqH+dSwh4LDEhvGyoIIDwkHWn16zLimrD/NiXxllucS6UlFUA
         iGZOpFI8t9WcdgHZB1UVCtLmR3K0xgNoM4QWsulJCgQn9OTtB0UPDBPIzYybB9RjTmzJ
         zePD7YmlyJET0edBXx3PVqu/6jAobkI36sGq5iFvGhID8jlDXTKLnEVB2xHQHTC2Bq7D
         eg3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736753; x=1799341553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TaCHOY1sbpAK1ZkkbIWPMBQ5TaJo9xXL3QUBLNHIjHA=;
        b=BFJ0ZAjPoNM+ayI4NIV5SUfH3IdKp+u2y0ImniN3r0puqTqmtr57279k4xqjZUvsZx
         ACk8lMFaVsYdR9VDCOtCoc2W85wAh153kdv2T2MIVBKqH4Y9yJHQTyk1+SHpjzAoHtWf
         qQcTWqWKOr7ykZM9+8uqsZiilhjqxxHJ5HYYAtZXY8vqIPLQmY7fw9KH9KTmpszt7J8v
         YRz9NOpnCYHbsYXvCDE3h23uKPDxunJt5P+JhZ5cLmCftCpHjObqZ9jxz9gtjia4LzEl
         sDHDpULkSeXOW7tWtXnTu7kpHStrGkngUiUCJ/knetIcDk50zQncniaT1PriNvzpYJip
         vUhw==
X-Gm-Message-State: AB4q+uFsX5odWUbgLF27Te1MsdqzyFBSRLPDEPRToSZelKT+WK904LlD
	Rb2MpZD79iPDep/nfxOSBV9/vADz3Oq91Ut0Wu85+FsD2rDw9cRUN2xj9NtMthMhBmc=
X-Gm-Gg: AZFdTZf3mHiDBNUGkmMWF5sohrQWgSlFkUamuwBPCOA5Mlct3u5G+A1Zp5z9l7Dsi8h
	9+Rewu8iUE/Lw2zgiWE5Ad8WT/RJKptjoFtFPDD9WESGqFWCPVYaJf+dYikTfoCEDz7EclgGWWK
	tTgQfzQgayIeiu3/Kted4ORc+qpzEeLYOup/6bxeb3BztGAZO5Sxe8oWZPYj0BDsKOuTxDrcSun
	z5s9e07br3kl1bBpwqS0ucuquqHjH3CBnRZnN7NUAdpbOYb0yXb1yy40wb6VuRRs1jJYh9nngt2
	ydEuP0W0uc576Wk/s7kXeaJGSYeNVY2LtZe1UHiXEtA39zJaz9YVTP9pRXe8gGFmNVgTGPKB1jC
	ACAyuDlPankZdV72cURjwTl6TfFeIG1CA3PLA35xI/x5C3uOoRA7yJ+aaxpNElub0hZ0bPrdccu
	77cEADu/WOzg2sQLG5fGL9XI6aD+jhtGTctwjXDIKGigG1GDuYb125naN48ygrtYSr9wS0D90SX
	8MFNDVcZ027z+D6xT1fLbNioh9vWpp5au8t02YgWbr+0PeaQ0r+gu4m2q5Zh9Gm3wEY0MM8uCIb
	soTw4d6mavmQTjfMPtbI7fJq8R9T8nAUtJ5hzidJhaYVTQxeLwQsYaN2Bxk9O6wF0v8Blc7uEfI
	vm3ZLsO+5skHecXSuPrh5ij+Pj7/fcBaTlKIkxD2P1Enyo4yGaab0B40feOkVH0ak+tjnzDrYXJ
	3JQ4sV0yh8xkmZy866ZcixuIgPKc5gqTjZin/6mn4/FRSmt3+LizcFyO1/uG9c
X-Received: by 2002:a05:701b:4660:10b0:1c1:506b:6f60 with SMTP id a92af1059eb24-1c9b94deeccmr26120775c88.28.1798736753306;
        Thu, 31 Dec 2026 09:05:53 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm105634290c88.12.2026.12.31.09.05.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 09:05:52 -0800 (PST)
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
Subject: [PATCH net v11 3/6] ptp: ocp: correct the DCF output frequency
Date: Thu, 31 Dec 2026 09:05:43 -0800
Message-ID: <20261231-timecard-ocp-v11-3-ahmadexp@gmail.com>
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

The FB DCF output selector records 77000 Hz, but the advertised
DCF77 frequency and the matching input selector use 77500 Hz. A
frequency lookup for a DCF output can therefore report 77000 Hz, and
a DPLL request for 77500 Hz cannot match the DCF selector.

Use 77500 Hz in the output table. Leave the selector value and
generator enable logic unchanged.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index e724c30..a3d46dc 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -1457,7 +1457,7 @@ static const struct ocp_selector ptp_ocp_sma_out[] = {
 	{ .name = "GNSS1",	.value = 0x0004,  .frequency = 1 },
 	{ .name = "GNSS2",	.value = 0x0008,  .frequency = 1 },
 	{ .name = "IRIG",	.value = 0x0010,  .frequency = 10000 },
-	{ .name = "DCF",	.value = 0x0020,  .frequency = 77000 },
+	{ .name = "DCF",	.value = 0x0020,  .frequency = 77500 },
 	{ .name = "GEN1",	.value = 0x0040 },
 	{ .name = "GEN2",	.value = 0x0080 },
 	{ .name = "GEN3",	.value = 0x0100 },

