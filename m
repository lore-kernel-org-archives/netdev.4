Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304719;
	b=hDmtDYFt39TTpgpWcn3fvcxg0KU8PDgLYsqKTYVb74ZAXFueXOlM+KSwmPKpVwlNPnbT
	 R4bXFR5eMv51tzW7UwEc7xxSFyvFmW8RF8CeMaW/1QDA1dLFu0RUmSOP1s7aYKva1ySMi
	 XJ62yPC/U5bgLDCoH8bL3RdS7opLzA3sqpBnu4sIBfNz7jVjyL77XJ8xm5Km0hV9xFHde
	 vIYTmYkP8GDYeHX+WVH0AY9Lp4JaFLg9Cm4NfuXgGGh12Iq/L8VmZuk50RyOhK2O7Ykr2
	 UDpILRNSPsAZfi9TaTa31NVGwiRTv78kYOmgfc5ZbdXO+7xw3UhNglsod2Iml4cuCww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ggs8lHBez2zREUMrWDB4sKsjd3CNJDudd82QzLZ11so=;
	b=Od+bwQsNGFH6rr6jm5CTohhYDI55kkBdDklHoff8rYv5PKT4y63SD/LJ+zsmVwg4MWvB
	 Ww7GscnoX3vEFEV+183RWvB4Nsq1x2mCi2E4t5WnVgmOJ91YuvE2/KHJEUEHGgVsU7p6Y
	 XPBxqdMXAAxhOXypIVtR5pweRu6gzKZzFUUJiSZ0ymtJCQVWEzb+pg+Q0iYiahaocWHe9
	 S4q8H4KYLmuiS8i9oe9PSepL5MjvXUjoVvPl+F64v2wEj1F+d2pG8g4Nh6EQJWkeIrRG4
	 p4ISYBSf3mr9zfRqRhyWSdVLu8xdiMrd0yY7yMHLligs55+V9fdOvIheAfwNG99HTSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEkc27uV;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F80A606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 17:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F80A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEkc27uV
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5874927c88.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 09:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304718; x=1798909518; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ggs8lHBez2zREUMrWDB4sKsjd3CNJDudd82QzLZ11so=;
        b=IEkc27uVINgfYZ8woXOVB1RJp6tbvzYKUgQ1W0PoFg6ofELuf6Be9KIxGXZwGTsfG8
         GqpdyTdEOltAKGJAsdvR72pphNndMatUZtITBmdpIuL5Mfb6ienFNVFU1tMHpiVDjjDk
         A5eqZX561cBTqfIWy2wabSdXHTQX9Y+kXi07HPgGHFDBPF+gV3rkG0G0T8kanweygeAG
         6IMIh3hW3qJRyzi7KrTbsmlEMCVpNJVShjp40jvysjUS8bzmwLUu2tmTOdv2dz19qGlw
         +F+ld/g/BRueimryEcnArdh54W0fOZ4xDk8sEh6K3xw1bn8jvzr0sWPgTtpS9NjlFAdH
         /agw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304718; x=1798909518;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ggs8lHBez2zREUMrWDB4sKsjd3CNJDudd82QzLZ11so=;
        b=mB5oDx3jpYv9/t9d0U1rwNnNfeXjUh6mcs3ewUnVU33M9NtqfedUX00gIM724d6GS6
         WIGLsTxVTA3PI6UJRzjzilb0zIH5lgoUIlM36FSeV5QMNVVUX1Y9ijLzXlfwbsPjg962
         ms8X+kkohEcrX48FjTWF0CQW6nJ7PZTlVyDoBl/gNKilEk87S2U6sa5GNye9JZVSvUHf
         MzbsgRlYb+AfDnRUayFYz1iwOOlPAsq7kew16wAuBYpvx+aXZbmmKx6oL/lEW26tF65u
         kLYO4JT0HNni7gUKji7A+bNtMhMsEYWLeELYDfPmE9Q9kAMVAM/ajT6zJR/ck3xYDnUO
         SjAQ==
X-Gm-Message-State: AB4q+uG8ETp2fdTXvtVbDxiIxMtmAU5TmNwUXAoVt7sMZhz71rVk8ow2
	smcLsRCj8wt2a75Vn5uf+ReVKRhiG18VuPecZ0i+q4FAAFWGKrIfh3JaYBuurglv
X-Gm-Gg: AZFdTZdr6mrLKn10C7I30uQu+F/Yyv9CJRGkvlRMp9GHrHlc5gmoI07fqTHznV6rlVS
	ySymKUKD9reYVMqiVtj9ZIlcNmqCkNJbghkb9aAC+94LXWsaH+Cdf8ABN+zMQ9BqruTjeoVRWnp
	K44WLknM8D6FL5mfYq0+w/QuDScici2aPKbBadpxjMlVi+KmojqMXl8+WzXtx+ecGi9lH5Nd1Ud
	f+xWk3A8xxJZEdUOkcY8uuruhxFy5dk13F9fJ0YZzm0HvX5tE42MR5Z0Tk9MLJyfz9uP0bZEqPG
	mJHPb1LJnIms1GVmFzOEoduOJqAj3bWha19VJOGWPutTcyAjaTYXxAxaefdku3C6ylKQYXLQcNc
	uINYXtNV9ETj9dFwL7dSGjTj2L4GF2pDL+v4ex9wYzYD8iWeLLpjRSHAycd7y+M7pLFnNt1myUt
	vs/0nRlEn2MfYiuRxglcqR3+dCDZd5H6W1w+llFcr+gET2lE7+oo+UVKMJ+9kHTPOZYS43LrVRK
	MvBRk55rnsSaK6t+2u/ZZR/sinifnSLSH69SRP2MrKk5Dhd8gHk0Kf4A9dg7F2QwR+4LrZFlDYM
	WqWQj7G7dls91US7elxm+7vaLKxTDkME6wpVDOxw4p0qJ4nd+m8Wt7psmTF2WhqbodqY1vO1lHI
	Ys8JLzVdrRvSJ+I8sHItwjKmtK5zMwrH9gM2f3STENvMgamFjAA==
X-Received: by 2002:a05:701a:cbdd:20b0:1b7:7637:2511 with SMTP id a92af1059eb24-1c9b731b75cmr13825676c88.13.1798304718229;
        Sat, 26 Dec 2026 09:05:18 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm69945554c88.5.2026.12.26.09.05.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:05:17 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: netdev@vger.kernel.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net] net: wwan: iosm: Fix busy loop in devlink read on a signal
Date: Sat, 26 Dec 2026 22:33:34 +0530
Message-ID: <20261226170510.3240-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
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

the function ipc_imem_sys_devlink_read() waits in a loop until the modem 
sends data and only leaves it on a timeout. With a signal pending,
 the wait returns -ERESTARTSYS only once, so the loop spins without ever sleeping / timing
out. If the modem does not reply, the task connot be even killed.

hence, to fix this, lets Leave the loop with the error in that case.

Fixes: 8d9be0634181 ("net: wwan: iosm: transport layer support for fw flashing/cd")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/net/wwan/iosm/iosm_ipc_imem_ops.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wwan/iosm/iosm_ipc_imem_ops.c b/drivers/net/wwan/iosm/iosm_ipc_imem_ops.c
index 109cf8930..019c2e037 100644
--- a/drivers/net/wwan/iosm/iosm_ipc_imem_ops.c
+++ b/drivers/net/wwan/iosm/iosm_ipc_imem_ops.c
@@ -630,18 +630,24 @@ int ipc_imem_sys_devlink_read(struct iosm_devlink *devlink, u8 *data,
 			      u32 bytes_to_read, u32 *bytes_read)
 {
 	struct sk_buff *skb = NULL;
+	long time_left;
 	int rc = 0;
 
 	/* check skb is available in rx_list or wait for skb */
 	devlink->devlink_sio.devlink_read_pend = 1;
 	while (!skb && !(skb = skb_dequeue(&devlink->devlink_sio.rx_list))) {
-		if (!wait_for_completion_interruptible_timeout
+		time_left = wait_for_completion_interruptible_timeout
 				(&devlink->devlink_sio.read_sem,
-				 msecs_to_jiffies(IPC_READ_TIMEOUT))) {
+				 msecs_to_jiffies(IPC_READ_TIMEOUT));
+		if (!time_left) {
 			dev_err(devlink->dev, "Read timedout");
 			rc =  -ETIMEDOUT;
 			goto devlink_read_fail;
 		}
+		if (time_left < 0) {
+			rc = time_left;
+			goto devlink_read_fail;
+		}
 	}
 	devlink->devlink_sio.devlink_read_pend = 0;
 	if (bytes_to_read < skb->len) {
-- 
2.46.0

