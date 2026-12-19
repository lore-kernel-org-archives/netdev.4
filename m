Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644600;
	b=prkSAscXUhjzlz6dGmo0TibScxz7WylPiAvOtoAsTriYhr+g2pUt3hAN0hukXP5HqI+W
	 NhV/FM3ARTz5gZ6zXOAU2gqmjQZkOCL8DTGeAga54N8+SRsUf/43NiAJ3GSKujGRHjNkV
	 H5K4uJR2k9WQ5SGLJQ90Yx6K5VoxLbwwjC4O21xEbHZEg20PVtqN4tfMxsR+qRlwCsYvi
	 7zb9F5xOMjq1f8PedGpYteDrn+K9nXnHQ1rb7MC7haiJikpkl+ojjZk+UufM8jI4X0RCu
	 isBaDHs+R9LpxbiUIEvZKVgyRgr9+Z+nIQ/A7AqvbAvZM/4rJnRfJkZSahPammWkOng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2LpGo9lB6jbjR8RLvbYm8/Rs2MiKtwOPxVMZ+1J6rOM=;
	b=XcJwtnicx21R8fZRF2fj6po6WN/MxjS1oBOhhZKT/hGjIwx2nnce86XFAEKUawpuu/O+
	 lkPc4UDMm8Oudpq8q5wPVM3uNgRPUuby1GVZPVVM//1rAoyThwIVz2JS/kPxtklORACEX
	 Qyzcf0I3sRX29SJ15npVi/3T2kr0rjKVI+B7v7yqef1JUlpAxrv+DtD3JiQpuqYMnjPzC
	 4akVFpCt4g4y7tNLLPz84leaI8gBvUhdi8jhpaCNzAcV2eLXqu05KenN7crz1rVVP+uj7
	 ck2RTFI7y/Fa4g4wgKxLhcZbo+R+MIY+1xfbb8th0xCpiuH6dSzxfNTovfgJ3V06Mbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfITpxHa;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEB9606A332
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDEB9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfITpxHa
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so4190298eec.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797644599; x=1798249399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2LpGo9lB6jbjR8RLvbYm8/Rs2MiKtwOPxVMZ+1J6rOM=;
        b=WfITpxHaNXEt5KGKdO1LcnoXqcOL0eysZcHSLJwi2314Ag56Nsvpy7xbLWr7zjESMD
         trMKuufuT2YZkW475IovRqVhD65DM/8cPXpC33gQA9FDkHCwFxQpaMziNJQEJQjKi/vd
         Bn1TVqBiLCHccCeOCt1tZeEBNLLQT1gXnFpIxDr9WTSQ0zsi7kDgaxC86ob9wb8XfF5V
         Jq6YX69xF0pC9RUBovoEN03FiRD5/mAAKera0Th+8lpx8tosBumHOhYaLO8lmfJBwItM
         5VuSjjeBz+/jmVHrxhti8ccPKTWqxgl9SGp8nf9RnLzUI3bPiRztpnp6ON3ELC5b89ff
         4Usg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644599; x=1798249399;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2LpGo9lB6jbjR8RLvbYm8/Rs2MiKtwOPxVMZ+1J6rOM=;
        b=tBP08WApJ6cjEZMRbJmeC1DzINM0JIJw8V4Q7m6PHYhUwS5KJ6P3s21yU+e6gO9d+e
         eIKMx5y0lEKh6/C5juebdnxTZG3hBZPbovpS/PKHarw+92ccB5aLWrfxFyPu+MzouW/+
         MptGi07IJ6fxSnrkAKTXl/n4UsazTjIbI/kJKZpTQ7P77KLRdgcCPhnyTdF7Zz9vzfeL
         7HDX3u2Ne9gyb7FV9YyNx7Y9cxmVoSO9+H6M3kDtS9FGIwaJR7cNziW+s75omzEI3M9p
         urgLEEUUaTiQcIEmQmVWiVMGEqUgr8TRrmgF4woOW4j78rgcVMeBpnbDFi8e0EaYcz20
         wxQg==
X-Gm-Message-State: AB4q+uEmFrUcCnjhc2b6BqPtOM0241UWbCexX2//lpdPtcXcViJv6bXa
	ORLosWv27kTIMs1SV8jcmxOCgaD/CxaLaztGh9MkT2JfbY/6idkCj6SHO/VJEPsG
X-Gm-Gg: AZFdTZcyGHTFErf22sM3+RqIxs75F5NRpnnk282rMIEO2ZOBc0OYgiZf4qxJ84C3vM5
	rl3Z2tmqiauSthWhSTUwVkb57vAO1+rNsJ8RizcqpkuIwOxZr/lLk9XQZtIs1AtfkOyjEPxyunC
	Nw8yqU+vYpjb6x6U05o8P5dSA1NTm0xY8mUwgw2Jp0oxeryIQ8K0osrFxrPe+VOOxQDH4WChpe1
	31e68KZ1gkQcIpyBNH0QdLjCZ7ePgKhYOsvP5DPucFh9tx1g7vzDCPd3Aih5JcwNRRsRi4mslw6
	LZ27d5PwIYHZbADozBQO9KbvCnvUV0z5G6oZ0b4vr3eX33zFJYccLOYDUBpwERo/GZFj/JCzbbe
	5TqLV3xRW+4uuxrP4yMjJFrvjGvI3sqWVkI92kjqZQjZROtAfQwUo+n7hM+1dM07YMr+vg0KQUh
	W0rNLyjgCAlOdqWDRo9a7GgyACxe9FXNaPD49crsUN4B3xxbMu+ZLDusgC46DzXs87Qdn5GKvaB
	Pc/00kqpWWQ79dr7+nwPhNsuwC0Kz0lW0IMHGwErDGj1eY8IXPlU4PhSpSOJqUlJMFiNsE+9TbH
	swxSI3MAxmLrCIO2gjpCfjdrlOXH9o6Zmt9JsU1RlVsVVvLrxpQtu8DX1Fl030aZWbnunm1WRpM
	L3gJRpLG1abZY4wmCn5eQ
X-Received: by 2002:a05:7300:8189:b0:38a:3963:e636 with SMTP id 5a478bee46e88-38a9a33ef3dmr511596eec.9.1797644598636;
        Fri, 18 Dec 2026 17:43:18 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm933402eec.17.2026.12.18.17.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:43:18 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: intel-wired-lan@lists.osuosl.org,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	sasha.neftin@intel.com,
	dima.ruinskiy@intel.com
Subject: Re: [PATCH iwl-net v2 1/2] igc: restore hw_addr on resume after a failed register read
Date: Sat, 19 Dec 2026 09:43:14 +0800
Message-ID: <20261219014314.3737816-1-fxgsell@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-264860@kernel.org>
References: <20261211012057.3209941-2-fxgsell@gmail.com> <sashiko-outbox-264860@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/12/2026 sashiko-bot@kernel.org wrote:
> Can __igc_resume() re-attach a dead netdev if MMIO reads still return
> all-ones during resume?
[...]
> That leaves the dead interface attached with bogus link reports and Tx
> hangs, contrary to the commit message.

This is existing behaviour rather than something the patch introduces:
without it hw_addr stays NULL through resume, so every resume after a
detach ends with the netdev attached and dead. The patch fixes the case
where the device is reachable again after resume; when MMIO is still
broken, resume behaves as it did before.

The commit message overstates it, though: "the next register read
detaches it again" does not hold during resume, since the netdev is
already detached there and netif_device_attach() runs unconditionally
afterwards.

I left a check out to keep this minimal for -net. If you prefer, v3 can
fix the wording and bail out of __igc_resume() with -ENODEV when
hw_addr was cleared again after igc_reset(). Happy to do either.

Thanks,
François-Xavier
