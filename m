Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668431;
	b=39JHaNJ1e5l2sutRVresC5ZA28JD21iXxFWVe+ZrFfE+fgFKRghSQmG3EKGOzutF7chD
	 JwDbuSpT6bKqD2lkc4PzGxrut296gWZEyPPkVnbdgwIbt5fg4+eD7yyNFczi74GbtdcQU
	 lO4Z2WHzpx9SmqioeHBJqAeln6QDZMLkEWw0ekAgyCw5AD2eEQd5gHkaU5u6i+exxbXa8
	 Aism8n7TUHO5+/DWIHeXByeAHEZ79ChMWQViMIFyKaMEKe1yGYVuevV93qo5hRYqOtLEk
	 Q9P75hwUMNCOs+RxObR/8PpDcEGqCBn9j+pATN8OIoIUtt9GFtE8PUShW5YpuitRNtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y9E1uMyey3tvPdEok9EGJaRWOoGtW5vusnEj9z18keo=;
	b=pvF/MR8zXjcDvFPvfhWolhtKBHT8DEV0HxzB2pvcOBrzTF+DcLUmobNELlCWp6uBZ/SL
	 R5qo1RsnW1hSCtAc1wch9un76syvSsoiAMkFPNM9Tz2jf4IyaoVCFNObPJfWvrW5i+6Rf
	 xsquo7kIQuG8vY2V/gT5F7BzCkroMvYtJwVtnDXPUMJ2DpUNftRLXS8MCawT0edQHC81w
	 oV00+BC62fSu0iZf1IPLs2CjypvchcmowfiDwGhpV3wZ23zL+dOy3y1hpiyA2HXgTDBM1
	 jx9gKBnTcTS/yZzvmq+4unTsa+9OqNEe+jp8AZssr/4/xHPavOCIMDtw2YMUz6S+Z7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2Dvr6b4;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC053606A337
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC053606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2Dvr6b4
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38692f62b22so5107858eec.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 00:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668430; x=1798273230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y9E1uMyey3tvPdEok9EGJaRWOoGtW5vusnEj9z18keo=;
        b=S2Dvr6b4dg3VUYPqe0sAKq2r9EnFFm9/D0rv8kvjodtJ6e6Er1rJezNgWdYW/yqr/s
         rvmb77VvsIcITSwSif0DZn7N/yTLLiHC2IQnWmxAxeTySZn1JQQHs0NmTEUF0buBWkoe
         TXS9wCVX46BndPP0hFvKAaJKPUGN3QZ44JEQsBDW+gHSmkRX5Z13to2JftjJrbpEGbn1
         SDwgsWhdcSfOvCncAYLCxLDMPJRXK3RKXwn0zxgh6cv4+Icjjgcb0sIZnZeU3A9/ws//
         1f2Cp3B/Vv74jFMER52mvpdLc11wmi5uvLjN8PdI1JhRVhevsqBxeID0g21St7dJwYog
         StbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668430; x=1798273230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y9E1uMyey3tvPdEok9EGJaRWOoGtW5vusnEj9z18keo=;
        b=JI6tzdd38fL/Yyzn8EtZNVjwgx2+ZLDlZ24LXnPxZLsaTr7lwIYDrsWI1KOtVpX/bb
         eP3zp7zFvXvHI2kcbT0ch91PUOzOP2BW6WqjRPzrWZ4xKefUixvbXLfMqFPE+LDv3+2Z
         1R+qGjOgd05ow6Xmw3ApPbM+8YrpAz5Ok8Te6Yt1Tql6RQm1a6IjrhTXglOFy2RxJGrI
         iQBCHuqWtH/fa9kEAAlZk6BY+XVsOoKUiUGjFvi+eo9k9jcXbB0u3dsCEI/CQAhjY4lY
         hXAhytDKgjHd7hys8IDgYa/VwGxXTuvJ9p3tKL4Via5YeIp5Zihc5qCHcw4G4ZACEeTb
         ELkQ==
X-Gm-Message-State: AB4q+uE90THkvdaZPF+DClaJHuDfbot2uovXeNyCnczzwUu77UtKwYg3
	qFTQOHMlCwFemZZn1fQQYxDISb1GngxYImJU9/MjXdZWkUx+nQ7H2NRAfc89fN4m5mA=
X-Gm-Gg: AZFdTZfIqDAoGVCjC/qC+gGYdyssLKg9sD/GgDa7S0cRM8H2df9mYcM6U0VgHJk291t
	z/5z3VlmFsIU4Y3YwBHMUw5NTw6m9v6okxGouwvD8kj0JzwVCMMn+QK0gnW65wjxY+xEdFq7Wiy
	IJjP9zdInEMhv/ZBn8RCYtl1c9KWxRanH/KjKyVYRnUo+7nTYin7CoOaQqJpyHOKwXEEVda9uiM
	waoZ1d3keQUDjz9BAYz8Ow4dBA5Bi8Tlg4yvDIhHYmqTOsR1XNTZ2Ze9Teq4P+ZRUnyZeDDPN+e
	Pada0RY6TMulszG6xIQN8ek95hkEBIwDA5p5qdcebubD7uRZI7332e4Sf4OYS7UAIvhaR7LwPP4
	EcNutp5Gbt+u3CqiCapdKjsQnOeux+DkS1DFTb/hmIo5sDJB9uYfLUgZip9N/H7MJYTODwml9WZ
	69Zd0M7C9nICwFcfFcp8bUHjDF/WxF0JBjGFFLh07ryRjDOMQwnCp3FopQlEOnLUHXsdsoiGNuc
	coheZ1IsHedUyF6sIm35HLAYGByVbsmhgHmGUrPzMjRImYXUDXG3Yq6CLVOSahM40mxqcVuqYCu
	L45gmG0CUURcuuMjbgPHwflYywGU9/X+0MdhF03RGYJMun+glpMRbux/s9ukSU7SO35tnckQAbm
	dacBqS9BsqqEMh2iVcoZuHcgKU2l6IqLm+7Cow42Py+7uOZWojJhQhQzDV3gZmOnLsxf1oSbLpI
	aJDm6V4B5DdsFPJLntg6epnMH1djq6G+roKhe+gA4=
X-Received: by 2002:a05:7300:324e:b0:38a:59bd:592d with SMTP id 5a478bee46e88-38a999c867bmr1948987eec.0.1797668429688;
        Sat, 19 Dec 2026 00:20:29 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30051csm3842760eec.5.2026.12.19.00.20.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 00:20:29 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	vadim.fedorenko@linux.dev
Subject: [PATCH net v7 RESEND 1/2] ptp: serialize sysfs enable requests with ioctl paths
Date: Sat, 19 Dec 2026 00:20:25 -0800
Message-ID: <timecard-ptp-core-v7-resend-1-6bad78c9-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
References: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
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

Drivers may call ptp_find_pin() from their enable callback; that helper
requires the caller to hold pincfg_mux. The ioctl paths hold the lock,
but the EXTTS, PPS and periodic-output sysfs stores do not.

Take pincfg_mux around the three sysfs callbacks. Leave existing
validation, permission checks and callback error handling unchanged.
Return -ERESTARTSYS if lock acquisition is interrupted.

Developed with coding-assistant support during review and validation.

Fixes: 62582a7ee783 ("ptp: Avoid deadlocks in the programmable pin code.")
Link: https://lore.kernel.org/r/179579937722.3135.2568812643544816671@kernel.org
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_sysfs.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/ptp/ptp_sysfs.c b/drivers/ptp/ptp_sysfs.c
index 8e0e0aa09981..90fdddc1e6a7 100644
--- a/drivers/ptp/ptp_sysfs.c
+++ b/drivers/ptp/ptp_sysfs.c
@@ -60,7 +60,10 @@ static ssize_t extts_enable_store(struct device *dev,
 	if (req.extts.index >= ops->n_ext_ts)
 		goto out;
 
+	if (mutex_lock_interruptible(&ptp->pincfg_mux))
+		return -ERESTARTSYS;
 	err = ops->enable(ops, &req, enable ? 1 : 0);
+	mutex_unlock(&ptp->pincfg_mux);
 	if (err)
 		goto out;
 
@@ -130,7 +133,10 @@ static ssize_t period_store(struct device *dev,
 		goto out;
 
 	enable = req.perout.period.sec || req.perout.period.nsec;
+	if (mutex_lock_interruptible(&ptp->pincfg_mux))
+		return -ERESTARTSYS;
 	err = ops->enable(ops, &req, enable);
+	mutex_unlock(&ptp->pincfg_mux);
 	if (err)
 		goto out;
 
@@ -157,7 +163,10 @@ static ssize_t pps_enable_store(struct device *dev,
 	if (cnt != 1)
 		goto out;
 
+	if (mutex_lock_interruptible(&ptp->pincfg_mux))
+		return -ERESTARTSYS;
 	err = ops->enable(ops, &req, enable ? 1 : 0);
+	mutex_unlock(&ptp->pincfg_mux);
 	if (err)
 		goto out;
 

base-commit: 4392bb809812ac79449cd0cf1f5e00469ee102d1
-- 
2.54.0 (Apple Git-157)

