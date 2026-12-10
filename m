Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922500;
	b=TFcSbQ6fkoWCFOT/Tvx/Qr3Hlp12aEJ7L0UjxIJrP2bOcFVED6ELKDgKNY7BxuBGT3Um
	 xyL44JzhP8o9A4dJoP5pf4gd/SHFieKqjkPZj0gRQnsFJ+QYY7xSqhyA3mGLEWy/HM8FX
	 tz79sI5061Fcu66cM7B/brptTt+aIiiWlWCD/3WMSvOcuF9tAyW9yXMkUXcTEyOEe5Ql3
	 ongvtbciPnNYOCHlBuiZ3FhknaeisnMuopJuKR6UbRlKXmiohZjXCbCwesjcGQZZpmxuT
	 cLBGnJCMGunrcUutRN6rQlGydm55MImUWjOL6WcQnQkL2NJ92B0LjQa3TMiPUo6rnpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zZGqErSIOs3JVkarNZT+6CYUXOOi8rFjSHPWkSclAh8=;
	b=vhnLqZQ0I7WKITLxR0kasWWV3d/VVWkEQb9YZ3yMNUlmbAw/NUzJaE1AqcJr5kh0HFyU
	 BKxmNIESagrshB1bPpEh8ZnJNaZKyhMMtnPs6GXysra1YfnhKohy2HKKhAss3ru9ySFmF
	 AUNgUl47lfPYeqjiTDAr8oQnS9O/gS4H5C3i1l4RNG7i8Pxsgd+1X/v9QWa23jpXxQtNy
	 eHDFJoUCqCdVLmc4JieTJe1xQ21dlxdrag7xCQCTX9TINXLaLXL/V73bvgNDbxbHyqWLO
	 4ZmraRBg/9XuCMGactX3wq5ZnD3Yst2CMrex0ia/oePYu+3SBFhtRhS3QSH4cnk+0Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhCNCN4s;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72E3606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72E3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhCNCN4s
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso4565211eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796922499; x=1797527299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZGqErSIOs3JVkarNZT+6CYUXOOi8rFjSHPWkSclAh8=;
        b=FhCNCN4svv7kpL8SQQjkJiXp+091yTeKiAp7X94wOpo6ERpIhHNz45+ozjNwx0NgM2
         gD3ftyP/5AV52J649CLjJe+WOJa95NAY0MjaXGWnOaDxp/xQMwQUxfsvWt2V+IV1PSTh
         KHavDHsyMYDZtscw8PP4TgLnSyeekkitMwY2rT6btQdwuZgHJRqG8EOL2WpMCAB2Suiu
         id4qb1dWqjVg9ri3Ch+1/+jHFnEH4t194vIRUZAyUpV3aS6Q9SZju0Dwh9+yKlXGC1Wh
         kOTBw66w+2UBaJR0EpWQKC18v7s47daMhMQosnEX6qBnNJEaSaY6ZOQp75/TMFd13hKC
         rWsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922499; x=1797527299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zZGqErSIOs3JVkarNZT+6CYUXOOi8rFjSHPWkSclAh8=;
        b=j3NkHcT1i5bEj9NfdVoCQzdnZqhzLv0CoQ0+i5gO12e/x4XWY6P1TQ4EGsSrH6Hw2b
         lXicPXSZKWJ+TAw/oj3dT2FvkRE4Y7blj/skaxTTcfDBvk+kv/t9QLHYtb+rhz0qTAFP
         2Im2psk0fF4hIFOcOtUGwEilCzkenPyFVsjlOzcNc+/tTm287zc0GHOjsA33of0n5Yct
         vSJIwDlvOKg2HWrfv1GLCAkaG/L2LQv9GWr/IGNsIxBfAVPUwKanLxqyhkk6R/dh6b35
         qDhaF8IZDwqloWeQhiI5JWAH00pXIr2V0r3ml6fhZB3oUZTWilYppBOcOS25FSYOP3UZ
         ruzQ==
X-Gm-Message-State: AB4q+uGdU3/yF4jJXce361OdcJeb+ATgHrLEDObobT/BECBWjuIe7bUs
	i2Ia8FK7EfadMIV9jJGJ2/NFdYLq/OqZYKI1Af+sPQgDAVdVibBoveX4HhGaTqxuaKY=
X-Gm-Gg: AZFdTZe1VvqWjWJ30FEEy/tC+HjIrrnflatVg8tHASvETxkdPb8Y3lmUmZt0zqgoEma
	Oe2OtNIuHSocbARXT4Yg5BVyfxWt+2gCq4fO2tIKLjnOV6XhuIVibUP50331uA7/uRJ/KWSzwXz
	s7IYTiNzU01Khg9eX/Iv4umdnYcAmbTQV4KvF7Nm2+75/fI/P096cWfgDn3mn0ms6Ql9Z/A5X+5
	5EM/F+ECJv5Sp6ZWIFkSW3DA2io/63wavjeJC0dwug75gpbNMgsJmULZLBk7wJyIO/szPh4Sz4v
	QihlILrumCzc6MlFae5rSbtpJiNHwNLsqjhgDTHQhx/2mgsgFOzxtagcaDwA7qjdqCxKyGuEsty
	vU7s/cBcmMx1GmjbEwMZyVGiRJyPW5Dx32NEgY+HW2Ioul4MpMBkICVK7GbJZ1fGzbk+cv4rnB1
	GhhqXfhchUtHbLqiXctREMuY1vLyMTjBEMdOrOjaN447cwSt9Bm53BTchwW+/RtVHzXkfP2Lv8d
	pVlZhIddRoEBhomtI6IZgGVSZs6RiuntzODb/izE17GVd0gLbCIJBmcMydR85saEwqGghCSrUwV
	rFQ0jgZ9rHp58eKHcwV7crdWffFdtJnWtLiuKRrm4o8DTKDx7dTmqXWWMlZ722gMImqijz4yvJl
	qMtkpDeYcMqmcEUTZOWXTy4VmM2/SQLK2I2Wy51V0OPIAqA0+LSXVURrGgrntgVdxHQAsrCw715
	ljEjN6vBieEr4oT8gJqw==
X-Received: by 2002:a05:7300:ce85:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389bc6054aamr5097376eec.39.1796922499068;
        Thu, 10 Dec 2026 09:08:19 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm19996419eec.25.2026.12.10.09.08.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 09:08:18 -0800 (PST)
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
	arkadiusz.kubalewski@intel.com,
	milena.olech@intel.com
Subject: [PATCH net v9 8/8] ptp: ocp: advertise only selector-supported ART frequencies
Date: Thu, 10 Dec 2026 09:07:58 -0800
Message-ID: <20261210170758.5783-9-ahmadexp@gmail.com>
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

The generic DPLL capability list includes IRIG-B and DCF77, but
the ART input and output tables do not offer those selectors.
Advertise only the 1 PPS and 10 MHz supported by the ART tables.
ADVA uses separate selectors and is not changed here.

An out-of-tree host test checks the list supplied by the ART code.
No ART hardware was tested.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Link: https://patchwork.kernel.org/comment/27445212/
Link: https://patchwork.kernel.org/comment/27456772/
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index d42acbaa66353..c04ce3d46766b 100644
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
