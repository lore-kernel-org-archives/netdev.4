Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689740;
	b=jyha7/+9UPM8Ao7MY93otvwv3HsOz+RuBe23K71FrKCSS5rW2x0N2cUa3So6NJAnkqWd
	 stcklsrFFLiSUdG4/wrGmY69E5omejqG0hOgTciI5kcGOzsn2IjNr79nf9Hl2pIZy6HYW
	 RqJZXLZY5Po5fqB32gcyz3sr+yHriUmTJ+7qUXNWEOl9ZwoW0xmPu4/GQpCnV1n6HoaAc
	 +H4bVmbrEPFiq02/ej55JZq9HweAZMNlbhANtNh7+lFHOQvOuoAES8qqQEfX8vK0F25sy
	 YYue4/nSVnECIpu0O764hBr6NXbEFdKuAUGJseX/hHEf6lkon8wsqjIrZYXrrZXs0MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yFBkQEj5GznEQYEdNNW0Z4u6IM3MHHsnFdi490TvAo4=;
	b=4ZKC872t2odVz/pK+0mQDdnfQbjYVsnU4U3tcxmyRKq/Sp9mnsEZBM82jmPP2OjZuDrY
	 veUd7DW9FkA4b0to2XnLBKUL0aD1BaZME3ySq+GesNKXwzEikKKN5ID226isc1cufyrpc
	 IOa+ZaxZnUlN4cA764qXTFQbTndUBT1OOYwgjPGPrtU92qe2VaQFPApi0hbhSX/Ig7UJF
	 T1jIAxV0466SujXyRMoIzbLb40anT92ffWIEFBOroRmzXlxbMsPdfSd1HrSyNBExA6OsP
	 vz747D4uw4CQrSNpWhynlrLbB8LNiNorPY79zZM+mHI/WzqfQqGH2JxVLakHAHF8RHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCM9hzTd;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CB5606A681
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8CB5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCM9hzTd
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f12565so2823247c88.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689739; x=1797294539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFBkQEj5GznEQYEdNNW0Z4u6IM3MHHsnFdi490TvAo4=;
        b=VCM9hzTdWnBoBtTXhFCLi6KMrq266ffiFfVRSvPLXjCZemX4O/w7Ur6twSMfV8dTrh
         pBm8UqflZreaHJ3aNgadA8qFWGT2+/HRPy6uHom41nJSLVVoDutc0+OhbuBsNF2NbPPW
         tLvsohe3kbeEMOPrv9uIcXZYwgxdroy7N6hkncost3FWAMEAi6JlTWld+WZMtQ/xPULS
         d+PW5nQ1htaeVTd7JnRJbrtgjZJDbeoMRnfReMD4mK+iZyLuBIo0s9lY/fxuZew84B+c
         xwoX637d91jId8FYExSjrqNxGiCGpqqBVOGH/68EMZ5S+blUgt8ydZLutBRcvz1gG8aG
         mkDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689739; x=1797294539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yFBkQEj5GznEQYEdNNW0Z4u6IM3MHHsnFdi490TvAo4=;
        b=s7GnXKQoZ++bh03lgNGYXxjNXC9zawSwwnrw5xuNYKygAnW/iOB+Beqd4q8lTEq3IU
         wPG09xSG1aK1uSmFse+pq+3pjRQHEyguT/WyP6p/x+eN5QYZJfK03qWDk9gzWsOwbfNh
         2pFSQs5f8zzddDrV1l1er5RkuV4lb3pYmaiXindcVSrIFjRujXiB0tyNUw9xKXWepkSh
         MziOZ6P1pJRcX15ygI/W3DjvT8/QYr/B+9GgA/WxbeX7+xUMwTqEmR15ImcnNdXPBW43
         vGPBzwMaNHdMbcIrI1P8nKOuD1lae5iuQtlem8bz7ckFXspP9BFO/AS5qiHfTWCJSrDL
         44Rw==
X-Gm-Message-State: APuU4Z8bJe7i9NrGvtourSnUZgLR86TJpN+9qCjCQzJMdkWVbiwXPrDA
	3J2O871FboZjukP36MJMx8YzFUv91Ex9G8G53/QCVyXvH67yn2YmLUHM3RVpra/yI/Y=
X-Gm-Gg: AZFdTZdAIOHXVxgFSJUVFEBFIF5Nc6RaMRm4c2HkHtuu8aAg4XjvoEug8fetC0qb594
	K6v1tz7lEw+tSqcz6BvebcfusNBVami1TVdWHJlETBpOurf/cDtVnULs/BqAWjR41Y2T7rwHy9E
	T9JZWC+e6+UDngc7z8QFFOD+h51czB3aaCs48nX/nF/wxelRs6FvvfOXTkWgKR4w9OUMBmm3ca9
	+PER1YWf2b6BbI5RUb2rfUUXcPTUIf7EanFN09HyXZGVldLVySmTrWDbYAyAvrASWX85adcEpsB
	gdoasntlALnduJdHOLyt90H08gn4m4IjpPBMFZXFeJwpZmBH1T92t54BoS+0fU1v4XZrGOM5Fgs
	iQ0BUamNb3qSs8xiP6HLgv7QRlnynTAdG9HWKn7LZXI5yx9w5UvZ1++5Z6pBrzF1LdkhPuPDqTD
	D3xITZGKDWIRoHzXL9vl24qWLnmDj14EwpjlCLvJXT8HdTzmqgnmN4KAUdYnvTDHoUrGfo4JLSD
	uPliyUtY55JXCXrCMFvdwRP53u0S5c7tEnunmvFX3R7d/kkMQWiyWDj9RJ4VW+XgniEB1BCexc9
	C+v+zvtZvNUxNUhKrY9h+z1NpGW0oBd65k7OkOdHb95D2huMYMxuxLtZ/6qbG6dr2xcLQSs8iiw
	DFyMWqTzRB98ZhDzcPcNjASyXaDefLKeZ2wY0lP6p6mdgvdGlUUFMHOHYRZuTHwiNQy+jiN7pYf
	ppeqiqJrIDZISE07/Eww==
X-Received: by 2002:a05:7022:b18c:20b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1b5d6fd6067mr11508768c88.0.1796689738572;
        Mon, 07 Dec 2026 16:28:58 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm36201550c88.10.2026.12.07.16.28.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:28:58 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	olteanv@gmail.com,
	andrew@lunn.ch,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v8 2/2] net: dsa: sja1105: keep pin function on PEROUT disable
Date: Mon,  7 Dec 2026 16:28:52 -0800
Message-ID: <20261208002852.27463-3-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208002852.27463-1-ahmadexp@gmail.com>
References: <20261208002852.27463-1-ahmadexp@gmail.com>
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

Stopping periodic output currently switches the shared PTP_CLK pin
to output even if it is configured for EXTTS. Select output mode
only on an enable request, after validating the period and writing
ptppinst and ptppindur. Keep the existing stop command.

An invalid period or a failure reading the PHC or writing either
timing register now leaves the pin function untouched. A failure
of the final start command after the mux switch is unchanged.

The early mux switch on failed enable requests was identified in the
review forwarded by Simon Horman. A standalone test executes the
driver callback with modeled clock and SPI operations and injected
failures. It fails with the old ordering and passes with this change.
No physical switch was tested.

Fixes: 747e5eb31d59 ("net: dsa: sja1105: configure the PTP_CLK pin as EXT_TS or PER_OUT")
Link: https://patchwork.kernel.org/comment/27445068/
Link: https://patchwork.kernel.org/comment/27445090/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/net/dsa/sja1105/sja1105_ptp.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
index da35805152e05..62e0563fba259 100644
--- a/drivers/net/dsa/sja1105/sja1105_ptp.c
+++ b/drivers/net/dsa/sja1105/sja1105_ptp.c
@@ -733,10 +733,6 @@ static int sja1105_per_out_enable(struct sja1105_private *priv,
 
 	mutex_lock(&ptp_data->lock);
 
-	rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_PEROUT);
-	if (rc)
-		goto out;
-
 	if (on) {
 		struct timespec64 pin_duration_ts = {
 			.tv_sec = perout->period.sec,
@@ -785,6 +781,10 @@ static int sja1105_per_out_enable(struct sja1105_private *priv,
 				      &pin_duration32, NULL);
 		if (rc < 0)
 			goto out;
+
+		rc = sja1105_change_ptp_clk_pin_func(priv, PTP_PF_PEROUT);
+		if (rc)
+			goto out;
 	}
 
 	if (on)
