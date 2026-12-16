Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458737;
	b=Zrpvpv9d4RvpA5W+6ULM95DGoVlsFPHv5y+0FwmaHElmFF+JI5saArh4DrK4fO4BdUp9
	 ThP5HvyjywtlsiKItzOW/iRREUSV3/0gNshULSZuzcQHqE8ZVrS4OMcpq35CciEnbySwV
	 +J1JHFyLSfD+tskdDwuO+lm+36WTWMto4IF3v6UepEGyuIKz9QOzumoaqA+nJcrIcjYlx
	 mCK3748d8h1z1ELgeDtcNUXsUVx8rifEluZlm8FUEPRiaoFL/RfIMYUVUgLZKUiLsGj05
	 vDnYNdVCYlb8GLQOrYGv6r3fihThqBQv0N2FzpglIgLzyyAqTWJkiiKdhXqWTQNyF0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xr9Rk7+qJL2nr9LK2mlnGtUDomLHXGTXcwel5SXcO40=;
	b=eIUCk8JFEPBHUh4DGwyIfb59y9hEWjeci9JlmvM5MO2n6bzKa5LIl/pXoCLDVaZ3yeg5
	 ruo0/jIra8xvETnVz/bZGCMMdSQJK9HeyLpj1NiqZQywgIJuGMZIlr4APisn8Q/EoMxhE
	 dM9xzA54NwXbYkGj3mt7qUwg75Etsh/jNIj+jtb+6IryK6dZsqxs9fmFfBgHh2enb/JEb
	 iTul/c5q3cx2ML8WVXstqLEWCRZ7wvuBqmutEoza69GIjW5tV7N16IWiwtJeYWbAKEW9U
	 XudaVULVGqBex50VGK0lIZr9oJ9N9bp71EK7pfchXQmkTpFjoAtZ1u9zjvru2peA18w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2N2SC+Z;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD547606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD547606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2N2SC+Z
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55ee895fc8so23807466b.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458735; x=1798063535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xr9Rk7+qJL2nr9LK2mlnGtUDomLHXGTXcwel5SXcO40=;
        b=g2N2SC+Z0yLcEmqrcFFVrrWXB+8tagJPL2IWE3Oqg9nOfacdh+3b3FSuVMZp4nB634
         Q5H2+Hx5fHURA83oWQ6/jPiEf/IPau5l5/rsTyZzR3row1t1J7taCtYtbtKpDfZtD/7C
         KdpZuG+GnqceAPMUEPkmPV/nnwmmJ9SvTnjnxGi4V5BJ/8lBiYIyQdcenABhW4cwsOEo
         v1o5hiNX4Fba4oWePwlfXcj6/MNVe6bCTvc2KgBcRgOywCE+UHu7pT68qS6USrzrFCMg
         eOQOaeB4+/0hRh72l0VraN4EbOnxU3CSgSiIBh2blneds4euv4CSg8qtaKMKtCmr5cIS
         mIzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458735; x=1798063535;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xr9Rk7+qJL2nr9LK2mlnGtUDomLHXGTXcwel5SXcO40=;
        b=mpefgJmdtXeBZ1hr4v8e9E0+Jd52Zoy1RmzHm0pcPnU7MN+ztYpHd4LffGsWZql/NE
         hgTkXH1m3Iiu1Ul/1GT5uxtnKHPNpMRl/8A8EVOH9Q/jobrB2QEb/ZIClhSM0YBal/JE
         XMh8fqqMUR888s0EsGPsFVKQ+KHFQcy8Poku178X8oEQYIyYgViOS7pU1GpaKsmJKIDd
         81B6h0JsKpQVHnMPnZ0SsWx7moOMCx/kct53Wne0iH5youLkBYyLmfsjQERlccfyf2i4
         Hzet4Mr/ExXaH9nMP/5BHb+PP43rLRkdx5Bnp2q0BykS9MRhTwI3kmNsqsLhb48a2xzT
         ifOg==
X-Gm-Message-State: AB4q+uELIICpKNB1wFokszYMtfW5MfThPaIybllrObLnQruDjA2e21QK
	VGX8go2ozdZXbE1ggxtJpLq080xihtKK5qI8ApM12h/FNh0O/eaDUEFkBtqYq5yO
X-Gm-Gg: AZFdTZfOT+yNAcIJhursUHlBqH9OPjMrBsZlQmupoHeUIMMfrda2yi6vnbY8Zj/5ZK/
	2y/UgCoyxHgWlmlblVdrX7KTYIxpc3qEW5WEuGbX85aE4JxuteexfZBs9hg6Z9po8EE+nNdf4hP
	wiE6oGgtWpWAbK0vr7MLYsvL1skmX7bq/LigGzgGPAYiHh5ZF+Kzpc8aRxkA3HvLDiM10T2BqCk
	TJuwvzBWcNjKVRCdD8rlprlkCRJf1e5m6A3MXIYQj25KM8DpGyS84K42ExLvjynyFV0urTHHyB9
	LCDUmrkVQnWyuP5YoTlORuk/V11JExNSJ8mxSgcjuQsjQrVHG5bLHmiZ5qZFVOKLc86Vdd2duDv
	QE/fEgtgP4HomQIdPGSMNXgR2GSGudMjDtAOBtpapyanMDkzMjfAvPHi4MQLtjvHArXLPCoymXv
	AYuDDr0sPZGBRN4lFpx2CD8KkIpyLkb9HvckTdW5zV3ds2Jqp/6AqrRdWQ/7NokZVY8+/1QxTX8
	pMysNb+wnOnpphPWbXzHcmV0bRCxt4FlenLGv/eQYhc5BhwLZZpQ6JfsXZuLYrANJgGviNprmm1
	h44N6SRn7eiKlaZU+PH1pDy/EJMyIZ+meB0AMyFhMrNW8qY=
X-Received: by 2002:a17:907:72c5:b0:c55:a0c8:f8fa with SMTP id a640c23a62f3a-c5675150bb9mr281326966b.44.1797458734870;
        Wed, 16 Dec 2026 14:05:34 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567078191fsm118763766b.0.2026.12.16.14.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:34 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
Subject: Re: [PATCH net-next v2 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Wed, 16 Dec 2026 23:05:33 +0100
Message-ID: <20261216220533.320183-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179720078859.3136.11340661432064630470@kernel.org>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-3-wafgo01@gmail.com> <179720078859.3136.11340661432064630470@kernel.org>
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

> - [Medium] On BCM47xx, b53_switch_get_reset_gpio() hardcodes gpio = 8 for
>   BCM47XX_BOARD_LINKSYS_WRT310NV1 and requests it with…

Fixed in v3: on BCM47xx only -EPROBE_DEFER is returned, other request
errors give NULL (no reset GPIO) like before.

> - [Medium] Commit "net: dsa: b53: Get reset GPIO from device tree"
>   acquires the DT "reset-gpios" line too late in probe.

Not changed. The GPIO was always looked up in b53_switch_init() and
only used for the reset pulse in b53_switch_reset(). reset-gpios is
for resetting the switch, not for a switch that is held in reset when
Linux starts; on RT-AX56U the bootloader releases it. A deferral still
works: the ID reads succeed, then probe is retried with -EPROBE_DEFER.
