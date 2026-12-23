Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012233;
	b=hjpJ3WV1b0g7CKg/31UnSXXrZ3ymHj0RiwLTVilmP+ctZeQKBwBA0R55XDgh+WmScnDl
	 fZWLB7SakJI/t+Z37x2B8QuKoQvKQvqgp3zxaBD8fEOjpb5YHSyWzONuXPJkaQubFRfZp
	 psh9W+XkAUNr4lX56rxdpP2PImwngByRnDeqvo5X+mSesri4Ykn7wWuljLSDTZIX4P3sK
	 E2395dtJwlGq7wbbazRILvmPoWvZ55X+MA4DmWcRPx2KhHYiufWGecQhaGiPyGx9LvDr/
	 p7gh7xY8L8v3QsRa2o2UXD9yP4VBqLI0hxwCkbqmA656Ijo0WJl3QCUo/m/m34C7sOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=tGpShVTcmdRGzj3EAov5E1akWUg06oxl8tWDV6B7OU8=;
	b=rJ8fOO/wA+4motaAl121aka7Mija3HrcdlTvr77okKj3K78GYLgnRQG0siuSIj2OzuRB
	 Y+srmC0S1S7eRCCEfUBr2uKfL0Vx7z4YDa9CJvJtYK5JZ0iEQCxlt10sUoxeiziUvkmHA
	 P40EWM6aNWKcgPOSyB9i5tI3RGyp1piqmRnOsJ6+dRNjkRWJr53BRvhlH8I75hbNljj5h
	 y0li/BH+QbqDApqYT10uPqXJFq6hDW4QrhuRqhJu1MCx0sPN4rTlAUvD41fWoapKVX53G
	 an8LAnI7TNcw2/TmI5YoGk4gSSOfFPSErgcA03NrfwNrCLmK+8UwCWaJpOZn4wD22XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI6PW+MU;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D903606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D903606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI6PW+MU
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f23caebb97so1040135b3a.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012233; x=1798617033; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGpShVTcmdRGzj3EAov5E1akWUg06oxl8tWDV6B7OU8=;
        b=rI6PW+MUDbx04kL7DUlenQCObZF3B7OTGHV43plhOSaI4uBI7GyaYYrh1kLHl/ON9m
         2dNBu83aUlYN2HJrQbRieNt8dFCiAcyqde3Xtf/EtVQn1UF8jg2AFwTsu27Pro2XuLq/
         qNfOJe3sAKYT8hbxlh65IZoOlJKZugezmgWPh7km5HnpbCP8/wwtxrMf4kcTPRZQ41y0
         nzxJMCA6yOc5QnTCTYttTUsCIEGYeG3lxPzqGDICo/adzxrfzx4KyQ+gacTFaxyulj/n
         nPSAK29K7ewNtptKO4pHJDvkH6MuHxout5QRkecdVb2L0tiqFNg/RZxdv/ht08VpuoBT
         g4rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012233; x=1798617033;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGpShVTcmdRGzj3EAov5E1akWUg06oxl8tWDV6B7OU8=;
        b=c5ZmFPaMHiIl+hjjncL81FXR54mbB+vPLQbBlIOwkdPNajXPoSBP7lfsqhDC5DjrHm
         5lUD9wWz6nm71KvUXjquoJMX7bt1z/Dgn2WmnSi0+ABl7MKigvbhZIzBU12YiMxadNvG
         bypnGJ+ILPJgn9oHCSQvgHrYi3yztLF7GkxLu//IvVu9kh/EjN9DD48lZwBPYzOhJ0+7
         d5JNGGlUzcvBrKjLWQIsSc6PZ8O6CNz4u4acLoEvBkNmJn1kPamdoH/jQRHdvdOu67Sk
         Hlir78AKP80YGNQRZDrxbhEn+AmUKU8lb39B0faRCgBnFeLVu+PQfdtEN2Af5AzNHm6+
         VmAg==
X-Forwarded-Encrypted: i=1; AL+hErEURPUEtXvoHm+Y08A+liuAPvNGbIjYWgvR5mYRT4RKCmNfe0R1RAHs76PneTuBFUHMlPeSQ14=@vger.kernel.org
X-Gm-Message-State: AB4q+uESAzOFbqRLQv6aJF0c6ManzBqj6kiFf5/lfvrMEUN4ETDNEyzg
	WHp1+/XVw2I6+K3pGIM0mjeOq4Goh/dUtREkaNpHrNZ7GLl2sqv5fKmBY4DkGQ==
X-Gm-Gg: AZFdTZcYo7t+Zlsd68CC4db9wiA9uiWqGs+kT9Kzht9/hsNpi1anHkkqmFfYmUzQ6O4
	8Ib+P8Y7TEDx8kLFk6HWBICN6tIO69CkGDGp0gmcAimFx0IJef83c1RxWunT+guYZX7Q7I/eqnz
	f/NqNz9R4tjrqOrLhvBu4xjgi3lmfs9XivbyXsJPxR8cg5wEZOE9wty2ATkR3AT72JU+klQ4zly
	/Tt3Dh4pBe7eMYrhKU5QPvSNF/TiaQxq/bcT8XZZSTPCD+1oOjzrRZ5D9MRsTNNZMvvy1YRXRo9
	rtl2ouU9uPGvjmJVZacTlwKSGU+5llFTiQqtGUT/ocp4b94kEvt0R7PYn/ePwNCYl+8JZAMyGwF
	yVHsVymrmaxR3XLAvgKjU/am8rxVZ81ZzaXFe1yMNwDcsC7MBsmfJyHV5g+BIPAAGnmxczRkWhb
	RovyvEA+xnw7Sdxcjfd2w97GrzPCO5uPZE6P9z45dsKCQ5V1+/0MVzmy11n7zv7/DJ0e+zk0Rd3
	nsy5G5aSXrhLAT7i5qYisovMFBpnnmbkXaMpqwQTd+XH4hbljyaumEAtV43i5S9r5rqE2Zuu8l1
	TDEXC6JIhjuMQZ86zsd7z9TkQmdqJdgNEJpl5egH1sSPoDj3eviVh/rKHkt1UA==
X-Received: by 2002:a17:90b:4a47:b0:3bb:f479:e26c with SMTP id 98e67ed59e1d1-3bbf479e358mr215996a91.61.1798012232296;
        Tue, 22 Dec 2026 23:50:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm10134604b3a.13.2026.12.22.23.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:50:31 -0800 (PST)
Subject: [PATCH net] net: dsa: sja1105: unregister the PTP clock if the PTP
 reset fails
From: Alex Guo <alexguo1023@gmail.com>
To: Vladimir Oltean <olteanv@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Date: Wed, 23 Dec 2026 07:50:25 +0000
Message-ID: <179801222589.3130495.14977763803577291865@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

sja1105_ptp_clock_register() registers the PHC with ptp_clock_register()
and then returns the result of sja1105_ptp_reset(), which writes to the
switch over SPI and can fail. In that case the clock stays registered, but
sja1105_setup() treats the failure as 'not registered' and unwinds from
out_flower_teardown, skipping sja1105_ptp_clock_unregister().

The PHC and its aux worker are then left live while the driver's private
data is torn down, and the ptp_clock object is leaked.

Unregister the clock in sja1105_ptp_clock_register() when
sja1105_ptp_reset() fails. sja1105_ptp_clock_unregister() is a no-op once
ptp_data->clock is NULL, so the later unwind remains safe.

Fixes: bb77f36ac21d ("net: dsa: sja1105: Add support for the PTP clock")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    sja1105_setup() -> sja1105_ptp_clock_register() (sja1105_main.c:3062) -> ptp_clock_register() at sja1105_ptp.c:908 succeeds, then sja1105_ptp_reset() -> sja1105_ptp_commit() SPI write fails; sja1105_setup() jumps to out_flower_teardown (main.c:3066), which skips out_ptp_clock_unregister (main.c:3109).
    
    Similar fixes:
    - dc596e3fe63f net: dsa: sja1105: call dsa_unregister_switch when allocating memory fails (error-unwind fix in the same driver)
    - 022522aca430 net: dsa: sja1105: reorganize probe, remove, setup and teardown ordering (defines the unwind order used in sja1105_setup())
    
    Not done: no reproducer; not run on hardware.

    Build: Compile-tested with x86_64 allmodconfig: drivers/net/dsa/sja1105/sja1105_ptp.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime.

 drivers/net/dsa/sja1105/sja1105_ptp.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
index 350f958dcb2a..9c8b68fbbc4d 100644
--- a/drivers/net/dsa/sja1105/sja1105_ptp.c
+++ b/drivers/net/dsa/sja1105/sja1105_ptp.c
@@ -879,6 +879,7 @@ int sja1105_ptp_clock_register(struct dsa_switch *ds)
 {
 	struct sja1105_private *priv = ds->priv;
 	struct sja1105_ptp_data *ptp_data = &priv->ptp_data;
+	int rc;
 
 	ptp_data->caps = (struct ptp_clock_info) {
 		.owner		= THIS_MODULE,
@@ -914,7 +915,11 @@ int sja1105_ptp_clock_register(struct dsa_switch *ds)
 
 	timer_setup(&ptp_data->extts_timer, sja1105_ptp_extts_timer, 0);
 
-	return sja1105_ptp_reset(ds);
+	rc = sja1105_ptp_reset(ds);
+	if (rc)
+		sja1105_ptp_clock_unregister(ds);
+
+	return rc;
 }
 
 void sja1105_ptp_clock_unregister(struct dsa_switch *ds)
-- 
2.43.0

