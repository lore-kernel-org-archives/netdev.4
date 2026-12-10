Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909180;
	b=4NYB0vMGtKD7CZ6tnHSPAEGrRJgIrKQ6gZngTE1RgW0VinF6RngRcYjZVunwzvv0ifdy
	 XsdIgAZrIKbIetomcHtJH5ZcPM5/T7duZnWfdi7Ij2dXPDcCJE4Ep3lCOpczBYyzWLw2J
	 x8CDnwVdW7e7XyWoxYb/MJGO7rVXMydK9W8eoPpcK4sZaKBn3lM+WMqhZC/dpWmpgOqbu
	 DYNq89QNEwvr1ilvZ8KyOB1W+/IjObTq5AePkBEW8sDVpWUUrHLesGCwOMIARTyFtZDfU
	 tU+u/SDTATaCQHJ4giwBkuZCKHCKAyPj68hXNjCWVRIiv7rmSovBt2XMDaDabfatstA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FIW7vlQvJpfX2R3e+MC+5l655D0v0Z/FMYgVfVYyVdY=;
	b=XXGTmrwVHGiYhna6Qq2CNzTWdPE7QWlnpDLQi/if02hLYAc+ZhlrDJqH3gW1BQWMuiiC
	 L3HSafktwV6VicCEo8IwnnjCnlKSozcFqpD6jZH7kaqP4PZlo6sa+2mFSu0W9y8Ak9HmJ
	 ZlNMd6u0OKdA4Sfbab/LB4JwH9Nc7zEZA02S30g63dOFbzoXjf59JmdFGB+8TzZiV7/Fv
	 d3MhpESWIR51e4ULPqjIvzUjSraGL5fx3fwwAZqzTeVo+DAjo3vg2tHZxLpCJ0OBDwblA
	 TLQxk8KkP6ZxwhGCER0QYa0pqkPJLhoLXOxL1lJkoaeTokOvzHIZYLNQmqkKcO7gD+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="K/ws2eAj";
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86967606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86967606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K/ws2eAj
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so7645985ad.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 05:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796909179; x=1797513979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FIW7vlQvJpfX2R3e+MC+5l655D0v0Z/FMYgVfVYyVdY=;
        b=K/ws2eAjsNh7HN26wGPq4Te9Cbwq72BD6O+AGteBpJVY9HDtuaq2IV+h5WyN2RLW4L
         j90D8fX5jppoWcAEvyUtJ0CcJQalnUXR3dh2KHS0VovV0uQaK7zSwjj/ydiXWBlHX3Qx
         KPB3axBisJvypELNCz6gDYJk5WCJ1dDpMownCemyOvCrpSEoffLm/IkXCjtoUGSkjIlT
         8ssLQBj+7yxPiZ6ARCqeVoRrJEBwud/TFSfjbfCcUWNLxe0skZPClTps1Am32MrCwXYZ
         vOWGCYkwQzRqslCxUSstXMYwV0Z0nlWImHlGqaZeq57JPGjzbUO+OYcQz54XKG0+5D6F
         qdAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796909179; x=1797513979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FIW7vlQvJpfX2R3e+MC+5l655D0v0Z/FMYgVfVYyVdY=;
        b=z+mYPGl0n9hPJ4glVRKTs0m/X7ZRm+HBalnYmcbQQ7eqPCK+WlU95aRQMjsx7x5lHS
         C2G396H+OO4Ayzfcc6mAApWtWqrJ7k8qhxM/fyTXInl0Ej4HT6SSEOpgH1bOLn6b+iH4
         51EkuXEkKmgdFB1b+pITmbaztqDQafu+8VFNqbo71XI2soZY3Cj0lTcy5ZBZHomBb70q
         B1iq2CoYwwzm5SU3SQYqXWVkII+gjg9IrTQhZ8MCRJwrjoBc7bXj9ATVC5Tl52OklQgS
         Cjh2Pxl2NoPFr6kECvK8u0ScC8kOiQWFqBiHzbfMURCjojSgmvLNZKv+E3s9dCCWyGl/
         4JCQ==
X-Forwarded-Encrypted: i=1; AL+hErE8y9gaOgjIDEsQH1mglcI11BOnKRWb9OT2zRR+t7fQbaLkaO6nJ6fjsmecy9nfHLqDyGE1z6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEadpJz3V/KkQPguyoPJVORkmtts5olnf5vT7uHy5S6k0ZYKJyI
	1/xRWbNg8jWdIPqq80ZE3iFa/02rMAHRVG1teyP3REZ+JLIxOqDlN/FuVOb0SFGClw==
X-Gm-Gg: AZFdTZdmVrKU8cwc1aaDtkSiAMjtXMF2R0N8HrCYZReIOrJfmYMz5PKft1cgb+NoYok
	Igg70RQK726D3oDjJPyP5tLGfOsc4bOCGVA+l1Ay/7Hj1xObDlM9HHBgQoTtJNL7Tc+HJqA405E
	CNYpB/NVAL2K75bdbVWuNOLrFsQZmLkcUILCVyKm1vcer3zvOn8UPKN7ksh4xyaDEmzszVn4O0R
	N2GEiykVKSVdlF9CLZ8MOBePvmzzloWrNJomLyYsdRAQl4VNL1FmW/noldRd7lOyg8a+IgAVuow
	C9c0BHOH9IW/8hwpl+49AD6B6jHuxiFAikel79SPTJAAvTrIKnR42uxeTPZqchrgMmZD3f5bgvy
	+NN44+yuYdY7w64/tU3m8ZnZx1FSzKJSRs5VS1vaPrA2JDiTVMuPchjfzT3HewWDdE2mB6jC4Dy
	PCnJkdj1BbqCt66fJtwiYpFrNtsL2xnaTNT1QrYGnpcTniYTx0ALEYdrL8Tob+mqY1THf/8/0Ry
	dMV//C5rvoNs3Cia+tXGb2C435pOm6Iw8Nka3yFJOsbT4lKTYyze8gI7c9uJTvlOqsyi1gh6M4i
	g8rOEvgl0iRm6399AMLaZt/dl/xlM1AFAG8oHvQ+M/nohjiP9VxNZiWwPiQnQ8+eq1AYx+9E7mz
	M3xkcrIHpCD615xFIa7I=
X-Received: by 2002:a17:902:f64d:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f42c3f6a7fmr57326805ad.20.1796909178764;
        Thu, 10 Dec 2026 05:26:18 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm40535125ad.73.2026.12.10.05.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:26:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	zxyan0222@gmail.com,
	rohan.g.thomas@altera.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next] net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
Date: Thu, 10 Dec 2026 20:26:11 +0700
Message-ID: <20261210132611.879197-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179690806643.3148.11454774743688410622@kernel.org>
References: <20261209121054.695949-1-jjc@jclark.com> <179690806643.3148.11454774743688410622@kernel.org>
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

> [Severity: Medium]
> The commit message names the commit that introduced the problem, but
> there is no Fixes: tag and the patch is sent to net-next. Should it
> carry Fixes: fd8c4f645496

Yes, it probably should have.

> and go to net instead?

No, because this only becomes a real problem once external timestamps
work on XGMAC, which needs the series sent to net-next:

https://lore.kernel.org/netdev/cover.1796744156.git.jjc@jclark.com/

Until then nobody has a reason to enable a channel, since no events are
delivered. With ptp4l sending 16 Sync messages a second with hardware TX
timestamps, no PTP_SYS_OFFSET_PRECISE call timed out or returned a
wrong device time. A flood of 5000 TX-timestamped packets a second gave
9 timeouts in 119441 calls, and no wrong device times.

> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch.
> intel_crosststamp() in dwmac-intel.c has the same structure that is
> being fixed here, [...] Does it need the same fix?

Yes, intel_crosststamp() looks to have the same problems, but I don't
have the hardware to test a fix.

James
