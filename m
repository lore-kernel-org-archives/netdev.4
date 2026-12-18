Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609021;
	b=5c1gxQqaLPa3YeDfohuQ70GZtpJ0hfRxQYtBkz6IeArFiVic12aVCuIWG0DH2i5u6X26
	 /NDheI63iV7ds9vy/pIyliDFUbgOFlJUy4bgh+p4pg9pNPkKeb1v8fAg8RTH/xahx6LAN
	 4fB2ZeQ31raIBiUm+/XdOzHb4C5mcBDTmGBmRfOd+lXKE6PTZ4xJ3sO4m/yev2x/LVJKq
	 iRCpsxVma+sAMCZ+E/zjaAdlup3+b/+AiUPMvBjLnTKYFDhiESRw2tVHVm/p357rtQpQx
	 IToc3x4SuI6vC6E714AVGxFMkOSg0CYk5e/sAP01FoOoRBzQIlvbSPecz0SDVqmFaQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XFnbBrLOg6vyViIIHi3m/XmiLF4ydU5lKndiyKbac+Q=;
	b=lXIP1HxUV8HyvqXp5/WnOi4f8XBs9wdP+afntNOy96npl7aTehMsxxL06DKhHi4hDfbo
	 M37zlg5OQtXd7wFvl8ZAPd6FVkQFL9G0U2CBmicXhvmwnM157bUFhlRBhHe3CZaZDJrL8
	 DSlWWmT01kE5iUtYxW28iyB9hTSCrJvIWxUlmMB9EXIfT1NfVy044+japTriknzTw4HBe
	 mG0OawIXYFJlVP0HZj/T1+O1GJCBZ0ZCWNTmHYEn9KxL59zSQ00Q+FhpGkjIcequ6hH0g
	 7yweUyuKWty2ZxZWeE29KUGp9/V4xZdRU1u/DCyj2oxg1ub7Hx75ZhIcplZx+ZQKVZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pqdCi8Js;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C128606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C128606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pqdCi8Js
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso2935821a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797609019; x=1798213819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFnbBrLOg6vyViIIHi3m/XmiLF4ydU5lKndiyKbac+Q=;
        b=pqdCi8JskcshE8Zs2vScOIFDjFpTYLhmMVbFug/Zs6TzeEqqsplwame/BAF/dDPoYX
         uW9jwqKQI+uqyvHJyMq3eKqr9o//3xH/OzI4W5qill5kzBfxl4Kl6haCcvCX3DzsVIjc
         wYGmYprJc0IGNjQMg1PJ37dLbrPKHJn/gkAStur4Cqq1NClZQJcsn/YuqTN7hFPY7kUY
         4oCuKh3RZTiOXQ+9ghmgEX0VPeVqAtjAu5estl6wY/uZ9p2a5htjH6IrJdzOQM460hGt
         LTSwHruR+7S8PR43DSLAqZE/pjMzuOMv1eXrB44EwgBTYG0nmmrLrAPooRq/K/XjQS74
         dl8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609019; x=1798213819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFnbBrLOg6vyViIIHi3m/XmiLF4ydU5lKndiyKbac+Q=;
        b=xBSOibsd5V8E7tQazc7XjrU8uibakimon8sWSUkcp1BYK7M9YVi01kTvkls/M6avde
         K99Q1vEtrn6hEq3bkmo3YO6W7lMu8zD1vAde+IW+PWdxj+ha+mYTiDSVqC0EoDqw5E+4
         iq6RbX1Io14yl4r9Mr2BTeE8yFg/bA/lAT3C6y0MZA56746zzzQK05BN2xhqDMd7OE7g
         zoKBxENhT9UBAx8tWMVNBiKba404LxeMwegtNh97+InWiespVO5iSWNfNRMKEhFjk1fK
         hD3ZcE1dC/zYmjdbe5INQCG9Nr3b+rDOOQKMkxlRTmaUHwlz3HZNLEjyZ0El5097locs
         3HEA==
X-Gm-Message-State: AB4q+uGjWiZ5oYnNQxr7PTEURWBW2EtDzS2np7yq5V1QTKirFLTMlD6b
	7EcXDxJ4JXEGFMQGBg7OVKGu24ORzELmB8VM6d/nCiYBGBEAlLeX1CDYLZbq+jQNQc404DT7AHN
	FdUDPVMi2
X-Gm-Gg: AZFdTZeGarAPujgDaRJfRycM5LAh13mTtFGGCahwpxLG7wr7ErDIKQcSjFvM0EIlOpB
	CNeq2VH+OJOLho23qKNPspwTUtJswmqkWCez886hTePlWYStaT8hoiYFvQRYhG6JqB0nsfXRUq4
	0x3XhaHwc8LzI2r+vzm+adn/IoMNCAb0XuBkArW1Zaey90ND5apvPjywdeHj1nrXKpN0iL+y0R2
	RuQK1cqoeH3d0JXKjgm/dXoNAvyPkdqFA5gtwfmvOJ6KOocTBF5CooU1yy2uPKVhOV0XyHNO72R
	HXv3OqS+0m/KbHYG1nNe9CKI0SQ2chU2goeOsNo2IWxguSj3MW3zYU5UvEzhFSzDBMBUBJbQVKv
	7pMZ5LeqT5z60qaPiL+Ux/lA43FUIgBQgwkh8xUgCD2gloZK6kbQW02vB5FU0wL3RrL/0Yed3ZH
	99XQ/SiNHQD32IfW6KvRhhudDRwv6gC1Jbn2IPr6jkgNDQ8+ZTSQ5p+izIWbZp56CcSA0b+iYtd
	BJ6HmrNbFnhn+pyjRQw0mYnrRn52hTJfbI24Ive/I1UVq22bFWMyQkWT7mXJ6Pv6eG+87STyQ9t
	rVLfW+9mBea5KaIex/vypYuyC4hqTK1ee1AiM/DpkBWU344pEEzebVJ3P0B0AP4dEBoHth/rgDy
	sdjxnpWRD7ElcnS1Mh37dHuh2uOyjUj4DhGG/3wZxAwd1LtNN4rYzQxDEyVblhpz2J/2U7NvLN7
	/31Ts9cQGZfa9XATng0xQy7QvZ4PmSsd2YxT6RQ83PbZVooLuLYnVJv5VJBJWqWAICmAYW79QhT
	mxR603Ic4wz462iLLmepPCQ3hUyI9c1F/C4VVW6vtEv2YWDdlwIYhOXjvNmP7bv+N6SUIvNr5Pm
	zqmv1XaWajPqaQRZ44GLeTqGphcvTUPrZrY=
X-Received: by 2002:a05:6402:50cf:b0:6ba:128d:24c with SMTP id 4fb4d7f45d1cf-6ccb0239747mr1723195a12.34.1797609018812;
        Fri, 18 Dec 2026 07:50:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fe82325asm3317506a12.13.2026.12.18.07.50.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:18 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Fri, 18 Dec 2026 16:50:16 +0100
Message-ID: <20261218155018.993217-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

When a netvsc sub channel fails to open, for example when its order-8
ring buffer allocation fails in a guest with fragmented memory,
rndis_set_subchannel() treats it as open and the next MTU change, down
or channel change hangs in netvsc_wait_until_empty() with RTNL held.
WSL 2 users hit this when the host changes the MTU of the guest NIC
(https://github.com/microsoft/WSL/issues/41622).

Patch 2 records which sub channels opened and falls back to one queue
otherwise. Patch 1 makes the channel count and the NAPIs added for it
agree wherever the count is lowered, which the fallback relies on.

Tested in a Hyper-V guest (WSL 2, 16 vCPUs) on the WSL 6.18.58.1 kernel
with both patches applied to its hv_netvsc, using fail_page_alloc limited
to vmbus_alloc_ring() during an MTU change: 6 of 15 sub channel rings
failing (3 runs) and all 15 failing (3 runs). In each run the device fell
back to one queue with every RSS indirection entry at 0, only the primary
channel kept a ring, ethtool -L combined 16 worked right away, and
ethtool -L combined 1 then left one RX and one TX queue; no warnings.
With v1, the same 6-of-15 case left 10 channels with a ring
behind one RX queue, an indirection table for 16 queues, a channel
maximum of 1, and 16 RX and TX queues after ethtool -L combined 1
(3 runs).

v2:
- New patch 1: delete the NAPIs of the channels that a lower channel
  count drops, and fill the indirection table once the count is final
  (Sashiko: NAPIs above the granted count never deleted).
- Record which sub channels opened in netvsc_sc_open() instead of reading
  the vmbus channel state (Sashiko: use-after-free in
  rndis_subchannel_opened(), false match on the primary channel).
- When a sub channel opened, set the device up again with one channel,
  which closes the sub channels that opened, keeps the host's channel
  maximum for ethtool -L and gives an indirection table for one queue
  (Sashiko: ethtool -L cannot raise the count, stale indirection table,
  opened sub channels left open).
- Set the real queue counts to 1 whenever the device ends up with one
  channel.
- Rebased onto net 3e1ea6f1406f.

v1: https://lore.kernel.org/netdev/20261114220358.5429-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  hv_netvsc: delete the NAPIs of the channels a lower count drops
  hv_netvsc: fall back to one queue when a sub channel fails to open

 drivers/net/hyperv/hyperv_net.h   |  5 ++
 drivers/net/hyperv/netvsc.c       | 54 ++++++++++++++-----
 drivers/net/hyperv/netvsc_drv.c   | 88 +++++++++++++++++++++++++++----
 drivers/net/hyperv/rndis_filter.c | 49 +++++++++++++----
 4 files changed, 164 insertions(+), 32 deletions(-)


base-commit: 3e1ea6f1406fba17c026b3acbd5998edcb7c7240
-- 
2.53.0

