Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922497;
	b=Y9fOqbST576Cn3vb08ZbeNOTiry3ExI+usErocsQSeezuvETF48oLSAf3ZQw8vbtyzuI
	 d7ClVO/Qd8Rg4QDolblD3SxsOcF0+xD+MRGVzJww2VRFqUMMO1LSyGHNatgeIkkpH2hGf
	 +ejJl9fHTSOyNF4/MDSF/MFwYrMBBLqS8dYGdx3fpSR0A7nKiT+OXxHCkBpwoK0KQsUY8
	 EnfGUFkKTJ9CIqNvubhuLoAqqi3qzCxcrd2Tbirgc/qDkBwQhXqEg0TwTxG3tYvdzlzNF
	 MOmYrXexgmluwhD/w8VY4rAEAsJrnCMhpKtovyd1gDwJ7y4UppoSGwqW0I02mvWvhpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X/rmvBKzNjBoOj+hOqEGFZorMNMfy0UyyeFh5WbSMc4=;
	b=fUznBKhD+lS4O0Hiy+uOBHMxoBZu+6xpPqJCj02Xv/0cbjnXmIZ3lmpyyEUrGpQlFwDO
	 LihqzFKgQiVcDDEBa57X5+kTVOWtDF5yBOqCqzGMA02Z7yEIyC4kWXfxpdak72nVCMfP1
	 4iqqNsG+HcwqqYZJHnBosEQEyKS/8Sm0XtVFjdB7AE/XsuG8tRMBYwskTLeRbQVDoyAd+
	 Eg8nYyvOa6ls4Gnt+Vzvj8gKualW6sQlyjoTxOYN8OI9jQG5BfdzndrdiXJGE2MsWQhhH
	 sOXS5lWl+YE8FVkGU7e7C7Ur8s/3Y/IkD7NTZgOQyc++9BlipUPNl58VapsHKFkfmOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKNW2VBo;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64F7606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D64F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKNW2VBo
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so4534407eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922496; x=1797527296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X/rmvBKzNjBoOj+hOqEGFZorMNMfy0UyyeFh5WbSMc4=;
        b=PKNW2VBozU7BFeRnuydhuRfbRsGL1GPbTUKEf2D9XJhduoOgJ+t6/Yl5kg7ygCWnSn
         W+HomVY5VoRk2x5k3UwUtXqgtumbBkyfv9rHKYHvREckTM+93uu0At3vPE0pl4ONCFtc
         HbTxXjJIX1c0iEvJ59ivz1ERJ92aXO8xL9nvIzNM60tLb3+jb9Is6uwo7KldedNH/ZAx
         I63GcNr9IV7s7LW1AhYMIPQ/LmyuGBZCJJ2CyW8huYD4p89F5SWKIDZd/4qJXjp5c0AX
         S45XS04cnvoCPgh+3nzj7XdvrEEsufSrjQEAW7WmCIx6qP3bz+iykfRMrJ9Jn3WQkTDQ
         Mwaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922496; x=1797527296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X/rmvBKzNjBoOj+hOqEGFZorMNMfy0UyyeFh5WbSMc4=;
        b=06gObtAmeLiKSrbNNXSHi5uDkoWwNva6mZ9d/q4ONplcxMGt5swO8hY/wVOrM8ILVd
         4ZHUFuer7bhaZfQdC9Z3LAT/iKS1iiBiOMuB2Oy8Q7tEzSxGMo5VZlwM8e11dtHaHSE/
         wQQiMH2+w7s7wnAI/B/BuLnbfMSFAvHW+B/PwALJ737EbAECkdy1kfi+4OHpMS0TstVq
         6JBAF6zQMcA70ukcRSSb17xQpWYYz9doT+pBx2V36VgX5kNtvqiNz+KSb/VjvyuEpt1q
         NDWIEztftcTQecSOPV8JOV5vmkgkWoDwy8lR6O+aP0WqKCjHIoYZgb2fQ8NdSatwDZFR
         s5BA==
X-Gm-Message-State: AB4q+uEXfYcnjPaa+MZoBumpbwULGYqhJIvHRdbXPCkUeEH7fV6gR9Ra
	BT5v2WbC3v7Ji5K+Ong++yI0LpAro8hjDWwJoE05mI6A0igZ7cLQORpsTwgSSDtvA8g=
X-Gm-Gg: AZFdTZeZnMkoL0JcXg40ZqgJNlDRhnba5zWWaoH+/l4m9LuANJDRf6Yp+qbaGHaSW2W
	srwlw8LJK6gqV4JK+p7XFQgwGHIrvuHidK+fGu1U/idfpJXrk2vYq5nao3EbGGsHWpAprPxzsxH
	KMz6hPdBEoSoizXXpYdhZLpuDmS5mFEk1Gw7dJaoafOvJ7nT8bso9JSTu009v98h3RWv/evJo9A
	3ITEjG+n2XSdo9UQQ1Y9h6daWjr/GpF0jlyBrFkrXR+3sUJo3ZgdyzfxfyWGQvbrO2D1FXjwzHv
	04BgxOe/gRCrS8Z/yO0pwgNKu5Dgam12yne5oqQUDKfHKTng8LyS2JZpNLIMZFuOE1nBfWxGUnG
	vUDmeGz22nOQ2NfxBVXbKhOD6h2s15nBNdF8+483CfWfLSON8hfBw2iTXgtLdXjqeJbACpxXiW3
	cmaH7bfriRRhBqcVz4bSYoyVyJSVjZxQZAR9IMZKesRpXYM8PB6n1hGNGknyrLKeAZ6KTsNCsA3
	k3dc3Wkk5a583QeU5IFQdaCZrFfGiyVL/oJByOe9CqHgnH8xA1A4WQngqxntqzW+xg3cyN9kSwR
	45H7BXKxglS+ZKLobLqtDt9RbwRqmFAyjxXYRcVaJY/dOovkApAMiATZnvmTOuerhLUcSuQRH/u
	cG3Rv9iI8lmv76WZkbfZRVibzu+D6NsmxEo60s/iWGarZp6xGV2/h0Etr1o7EoDBtrajOqqRNSS
	nL/6ljDt6JlbU5fJJD1A==
X-Received: by 2002:a05:693c:41cc:10b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-389bc4fc8cemr6033405eec.10.1796922495763;
        Thu, 10 Dec 2026 09:08:15 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm19996419eec.25.2026.12.10.09.08.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 09:08:14 -0800 (PST)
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
Subject: [PATCH net v9 6/8] ptp: ocp: correct the DCF output frequency
Date: Thu, 10 Dec 2026 09:07:56 -0800
Message-ID: <20261210170758.5783-7-ahmadexp@gmail.com>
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

The output table uses 77000 Hz for DCF, while the input table and DPLL
capability list use 77500 Hz. An output request for the advertised
frequency fails and reads report an unsupported nominal frequency.

Use 77500 Hz for the DCF output selector.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Reviewed-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index 12b0bd35a19eb..df4cb5e90c536 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -1374,7 +1374,7 @@ static const struct ocp_selector ptp_ocp_sma_out[] = {
 	{ .name = "GNSS1",	.value = 0x0004,  .frequency = 1 },
 	{ .name = "GNSS2",	.value = 0x0008,  .frequency = 1 },
 	{ .name = "IRIG",	.value = 0x0010,  .frequency = 10000 },
-	{ .name = "DCF",	.value = 0x0020,  .frequency = 77000 },
+	{ .name = "DCF",	.value = 0x0020,  .frequency = 77500 },
 	{ .name = "GEN1",	.value = 0x0040 },
 	{ .name = "GEN2",	.value = 0x0080 },
 	{ .name = "GEN3",	.value = 0x0100 },
