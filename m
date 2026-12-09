Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786169;
	b=OOaJ88D140TuUuW1TBm5uupK8Vkx659Fo+XxOUd/Kij5mpQJAmPn0T8W6AwhcfyGDnOM
	 HaTDEsxOPDZknpFBT8b1YmDCKcsIdoq8+fvSGXeSPf3+LtRiuKJ69zUxSXxNEWFKLPZ49
	 C693LJnTfYfofxkNLvewfYplBmk5mtXgccp0CEqgGfkCyOjD8UBWCzAqjLOrDKs7LIXJR
	 NjLt+R3BbgC0GXcrV5+gjCmxCWc+uKDf6AKVCgWyoNKVhWPTig2sVP9aIaz0EPorL70Jo
	 yWrxF/nMjEKEBmUrGsuK5FMlYurU+s9uefsjxdH0oX8iPD/oYl5hSZ14wX1Nc4wEl/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vxVjwnxHlQbpRrOnuqXJYRe0v2ib6hUCcyvFZHbB7S0=;
	b=wI1Oqds5FHuWO6c/AAJha7X4YphwoxKuWMf4yoQ7JYjF0N5fTz4y+g6OeSx48aKZMmi6
	 Z2T42l/JgfkuQ1ah7/HIWEE9iAcaGh7BKvbko8qz2scHjneuUXNii/tbKcqgiDe9DOfcf
	 RLOHJC0qiI2dez/SOTvL+ThHoFzl8VUuPLLd7jVR96pi6msZMr5mv8YgwpXSgtOI8qbat
	 zJDkdCdM2jnw7eLAfQyh3bl8FegeR7Sh+hEd/c9FLNUtSq4tIzhMD7oMmLsHqOEg/Hfeh
	 9vYqb2KrVhSHV5Wos0LALL2YWhL7YsM56XWhYKOPQYC7eW93CDJs+Hnqb3alT0Y5smg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaI4jtet;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4745606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4745606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaI4jtet
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38190551625so732757eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 19:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796786168; x=1797390968; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vxVjwnxHlQbpRrOnuqXJYRe0v2ib6hUCcyvFZHbB7S0=;
        b=aaI4jtetm1zkAyTSLugHEljCoG/nruTF3tbsVkg0LkkY98vdblNmRcCpXfUESU1Jyc
         +wE+d9qtmliAnSBGVaYK0yfmtN9h58CAJSxLtsH4gPPuB/JnXipMMHbDSx9zbnkmkY+D
         plb9Ey8A81VU5Ti6qGaClINoWtvnxW5NdW3Hv2XJLcM400EwuTvlDl+WEMOfx8AACcEe
         Se0txhCI1v/CnRb9ioa1XgKRX7jZ2IDBLGRm9iPGsosqFvVIV+2owdT+GI4hG7wHUoh5
         jOd0lqojSDOIbg/XfTRDq1Iu+x5zFuck/2luxYvZ/yG9yZW6dlACDar2Dcfrv8emKfqM
         0Uhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786168; x=1797390968;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vxVjwnxHlQbpRrOnuqXJYRe0v2ib6hUCcyvFZHbB7S0=;
        b=YkwmXYBOYB7DYrE1nwaY07qOmmowSVVLykEFjiTkkrfL9h0RGTrg9t13uMt37hJtdm
         6rVnbrupnKA58I824kQJ9e0X1CSKtprVDRz4FK/qnGmVx+o7Ja9lhZL+8+oikLj/3a+g
         4s9SSiUjyJKNhH9LRGaC7IOrQYkUdwnuS91m/nmz4+5K6fIxelrNTZDxuj/OlHCOgI2h
         Tj/W0GUjtN/tSUo6PKKOcG3TkiMLrag7xGe/WD+2s09FhzxlSjzcH6rNjbBhYvQy1c86
         1NB5CxizxXj/ANq9TFIDv6bgxICXyeSAyte3bdyNiCBFAKylEbEsHFNzJIcbPzPXHJMX
         XXPA==
X-Forwarded-Encrypted: i=1; AL+hErFobaS0o4clhci4l78/5YagON7R/RFM8nuqiQBzisMKXIZf7DTMW0t/kxVKXAXKz/zBFDEc/G0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVw1dhsytcks3Qz/GLvjYIuhfsICSGG+ZJOqwZMb1P6F901tNQ
	drdINeMmyNXIpSmgJHvSIaKqlbZBfv35yfPZW/H47ucAFOE/g5/NhMub
X-Gm-Gg: AZFdTZfK5hbG5JfzIJO2cz6OVpdVlyikPs0UFTo8hO2zDg9zuGX5aJkPT1ETjDoMKjS
	8ZHdRIkWx2hesjF0ANBGhIT21rIwjM+C2L5SjiJfYGQiZlxo8ZxfeNG8QCZfkx9Mx8f7uZvHB9O
	TTAZusGDnSjfDo7OTKPLNYVEtVGQH4pzCD4NADQJuRxaDTNunxgJZuzbClTGeGY30tyqTQZBoyC
	kk4NMmyil4cMX2kp6vV1dYOZuHIpB9+jz/GWQL3qdwNRzEiYh7zbBEwkpasjI/waZ5j/snvaQDT
	l1huPbe5az+455Y3gli273nwF6HfVxW4yEQNr5+0I//igvKkN6hpUzK3yMu7D7izGINEOjpT6uP
	vX9Y6XQ/0cLvjV184oelVIVVXusY9CbRCJIc9wQt95Zp0tdync8trXZV283Xpfdhea4itturcGl
	VaZDbdyuayjUa6gxXdrd4aTp1pcA8L1aCH4RMcJkX1vucsKtzxjePLg1yfddk0PEOHa7wmtvQ6+
	fmsJM3s/4lZetI2tVXWUmT6YvOdusc1fXrjsqIM02yfmo+qK5LdfhQfntIwK2VA4nro2qt8Eza3
	gm9z+FIxCXViroH42PrW1L2NdZTXhLj7+4LBnukkusHV9dik0L7GUIrapCq8MrUEWFtmGFVB9Dn
	on91nKgtZImGB/wl3wheBQLtL
X-Received: by 2002:a05:693c:8942:20b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-389bc5b8a46mr1342802eec.27.1796786167691;
        Tue, 08 Dec 2026 19:16:07 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm2533591eec.19.2026.12.08.19.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:16:07 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>,
 Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses
 when PTP clock is disabled
Date: Wed, 09 Dec 2026 11:15:56 +0800
Message-ID: <179678615615.1325423.16450675304608741878@gmail.com>
In-Reply-To: =?utf-8?q?=3CAS4PR04MB9338FAA812F9E34DE6F4266588562=40AS4PR04MB?=
 =?utf-8?q?9338=2Eeurprd04=2Eprod=2Eoutlook=2Ecom=3E?=
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
 <20261207114906.2893788-3-shunsheng1218@gmail.com> =?utf-8?q?=3CAS4PR04MB93?=
 =?utf-8?q?38FAA812F9E34DE6F4266588562=40AS4PR04MB9338=2Eeurprd04=2Eprod=2Eo?=
 =?utf-8?q?utlook=2Ecom=3E?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Wei,

Thank you for the review and for the reminder about the netdev 24-hour
reposting rule.

In v3 I will use the existing unlock label in fec_ptp_enable() (patch 1/3)
and switch fec_pps_interrupt() to spin_lock()/spin_unlock() (patch 2/3).
Regarding the IRQ_HANDLED return in fec_pps_interrupt(), v2 already
releases tmreg_lock right before "if (pps_enable)" (and before returning
IRQ_NONE); I'll make that unlock flow clearer in v3.

For fec_ptp_pps_disable(), the first check avoids canceling perout_timer
when the request is already disallowed, while the second handles clock or
PPS state changes during hrtimer_cancel().  Before changing clock-off
PEROUT disable to always return 0, could you confirm whether writing 0 to
FEC_ECNTRL on FEC_QUIRK_HAS_MULTI_QUEUES parts (e.g. i.MX6SX/i.MX8MQ)
guarantees that the FEC_TCSR compare-channel configuration is cleared or
disabled?  If so, skipping the MMIO write and returning 0 makes complete
sense.

Separately, Sashiko's review on 2/3 (<sashiko-outbox-256326@kernel.org>,
https://lore.kernel.org/all/sashiko-outbox-256326@kernel.org/) raised a
level-triggered PPS IRQ storm concern: during fec_enet_close() (and
fec_suspend()), fec_stop() can re-arm FEC_TCSR via fec_ptp_restore_state()
right before fec_enet_clk_enable(ndev, false) clears fep->ptp_clk_on.  On
dual-FEC SoCs sharing clk_ptp (such as i.MX6SX), the closed interface's
compare timer may still assert FEC_TCSR.TF if the shared PTP clock remains
running and the channel is not fully disarmed, leaving the level-high PPS
IRQ line active while fec_pps_interrupt() returns IRQ_NONE.

Before preparing v3 and extending my QEMU tests to model a persistently
asserted level-triggered IRQ, which direction would you prefer:
1) Managing the PPS IRQ lifecycle across PTP clock gating and restore
   (handling probe, open/close, and suspend/resume balance), or
2) Explicitly disarming FEC_TCSR before clearing fep->ptp_clk_on while
   preserving the requested PPS state in ptp_saved_state for restore on
   reopen/resume?

I will hold v3 until we align on these two points.

Thanks,
Yaohan

