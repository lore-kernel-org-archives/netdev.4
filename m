Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127911;
	b=VZcq2NDGcmO26DbFAIBzQEdxZW+ny5noWKMEgAwKyJrlcAXRmzqsaPUFMLiX9CLcxspz
	 Rs8LTuZ2pXbMGmxBUenlpiFYZ5EMBgqURYRorHWD+gB7ZgJfdXqU94dl9Y470BvikW6k2
	 IkCUqXNS4edNR7jDHwm4m9xysaBUFrHfHleVqpzXO0kaw1X4qIanODyY33phgjsk5D5xV
	 mx+nr7jL1DMeEapp2q0RT6vcC4rB+juQtsE64n0xnlofJt3vml5iRLcMZ3y1iqW50M3Ja
	 n7u/F/vCFL7xQ6ErC56trXCKVLH/0r0zYZezZibN3svNdXHueTgtwTCrsu7TjGTQRLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rYkawVBC7Gg1A2NpHhQ4GYrYgPo2Oaex1zRAH/J51Nc=;
	b=ZZkgWMh54NokLOru15PZCuatnYBZa5eCaWlyHh+6/jWPTnitP5tndvax7acQNOcoXfl3
	 Ez/tYyK1ZstFrZuwNBpXsqNkJbj3Ol+2ZOrAD6Zp0RKBRW261v84p/E64LzddADd5+Dof
	 pzkP4EZAy7PI/6qrpP1g0FnYBhYmyQbuFnkooli6lYQd/NlesRn4wDllQm0B+fLBNdwb3
	 Ft4Q0cfhmjf8csdEFl1nCvZS0e3Zb1YVj8/NEjrwbXDW0y+D9NeS/+rSR0bvc81hCpwlF
	 CY/gEKka84yclMvXEWr32LgaUrqltLCKt3dBVBjjLEzob/s8FC1XTnAOmry3iRGGzKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bNibo5Ku;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED0C606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ED0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bNibo5Ku
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b6202bd000so3333749c88.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797127910; x=1797732710; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rYkawVBC7Gg1A2NpHhQ4GYrYgPo2Oaex1zRAH/J51Nc=;
        b=bNibo5Kulishntgp7Uvg3vYJI7FAbtGXv6TLQ8E7BWOZG/Ig+o9RxeRCmyji1AcAE8
         pDlC354LRcrEu4yCLgjYldgX7rcn6faQJhBt/+HzrMdhrqeYxLPhMJOgHIWg8epbeMzI
         O3LmbDWc55MExWV/FPvpYFlZlCdrtBSxcNV2RfLZWdU49l3eCuGvi3spIHlJ0RdqCWjN
         iDWEjSN2/Ynceq+gSvyyBWsXgOMX7BYYVKePjzdW7uoeDSMCNzimtk8knj1naQR4BW8e
         a4cznVWX0M+csLKrSpmoXaptAd2qDII0BEQw3gEiTf3AWWFTcQm/9IF/29fQOZq6CTMg
         5nfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797127910; x=1797732710;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYkawVBC7Gg1A2NpHhQ4GYrYgPo2Oaex1zRAH/J51Nc=;
        b=gf0lFAZt5jVSE9o6uGgHFSlJi20b8UrkpyhTBZmLc1riVRSk01XySHAvqfJjnFcXsO
         EGlAVKuZ/SRk5ggne0NwnDkP95WTnl28cC19Cx/G8R6La7VMPKVVQrDvZPd7FJ1hDI1y
         stO6EFM7WpV24GqD93gymw7dgSZlSkksNkYdAx3Hnvtfq9LYCPrJzcWusqQ+9r7LZZBh
         sitHgW5j2r5X8Brzz8bXQUhzf8m62qSgtq90jAeX0VRQsNVxq9wPMjH3Ss/Cq6DuQG3X
         3Iy9uHeiUt/pCQn0rCTM7OgCqhxoNoLs+nO/KEJl5TWES7BGvj7FzIE9KLWRi1kEKJ+a
         VYgA==
X-Forwarded-Encrypted: i=1; AL+hErHbrVIx0V3EotFbURBhZbmBE+er320LPcaooRuQA+UKrKV0LsN/h0aj+lPxfmFfqtepB/s9fUw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MSDBR1+5d2Ei+Fs+U/ij6G+8gK2LuLQK9pQbo4d7zGmQlo2y4
	bopbgRsKAn9dnIPyzp1zBygCwbvKl3xrGwfyVKu9hGdPBYu2EqQrLOfOai8vVa+PQrd7JD5vN4D
	gfi/EZ1V8PKkilpUw3pVufW3AYJ1+Ig==
X-Received: from dlgt33-n1.prod.google.com ([2002:a05:701a:cbe1:10b0:1b5:df10:111c])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b053:10b0:1b2:649d:dc23 with SMTP id a92af1059eb24-1b625341cd0mr1669257c88.35.1797127910264;
 Sat, 12 Dec 2026 18:11:50 -0800 (PST)
Date: Sun, 13 Dec 2026 02:11:45 +0000
In-Reply-To: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261213021145.3409452-1-samagazaryan@google.com>
Subject: Re: [PATCH net 0/4] net: mctp: i3c: fix locking deadlocks and
 device/bus teardown races
From: Sam Agazaryan <samagazaryan@google.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Frank Li <Frank.Li@nxp.com>, Leo Yang <leo.yang.sy0@gmail.com>, 
	Bart Van Assche <bvanassche@acm.org>, netdev@vger.kernel.org, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Felix,

Just a heads-up that patch 2/4 overlaps with a fix I sent earlier this
week for the same mi->lock vs IBI drain deadlock [1]. It has
Reviewed-by tags from Matt and Frank and is waiting in netdev's queue.

Patches 1/4, 3/4, and 4/4 address separate issues, so if that patch
lands first it should be straightforward to drop 2/4 and rebase the
rest on top (or follow whichever sequencing the maintainers prefer).

Thanks,
Sam

[1] https://lore.kernel.org/all/20261208075450.3594767-1-samagazaryan@google.com/
