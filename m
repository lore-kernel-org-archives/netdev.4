Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559057;
	b=Ayl4x+/0AXtUdvc4rxf4jw0KQH5Tcd916hCsyj888LZy/uYrL1aBkOIpH5CVLMlAiHvE
	 lD/PHtJBx5GLVpDG8I4JvtUrVM9RpWTc92SoEr5i5bGHHoIyVa0v84A5xdLrOIDDGjkZj
	 uq88vJlhIK5ikvEWw49Hah8hs1NSN+EGNrXOG5ZHF5lry0GNc8VMIRULYdoYes4qXj6Ko
	 pQ5urJ8v274qTc8nN1JRHOTJVkQxa2h0RaqItoQxB4laqWB/q9dFIF7jN1kN0kvvORPYs
	 QvdxdeWJQvn7BsCr/gX6ISSavQ3yOFLL2mwb4G0Jxgu8enS0wCHLuwn/8Eezpnpnu7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=WMNk9l/yg9M3T1H7iS2aECQihukhEIIrR2c3SU0M2mY=;
	b=Caxc6wQgNj6ymBRo+64RCnj/FMmJZPl5FJ+a8GoTCi23fTS35XVokU+7zwRSJD71kVbF
	 fToEAOC9eXwRR3cLnVmEfNjoGTl9neKN02bEtmVDkxGDZGKaC+Gi6ovy3pXp1hwDr3osg
	 BWyDTYiHxrCUtQBdjthPK1adpUDC0nTLYm1UFVUmINUpKWFMvuLf0muVbsFy/OnuWeEXI
	 yXQSglFENF5m4rjb35cjeiiGbtFi5zq2xS4ntXm5eUuXRbU1pwh8zxfsYbMgM0/RLDCu6
	 5Y4vy10HIz6TqYaCI8CAknvD8qVYmNer2Wzv2hG9n5faozz6yDV2tEEzdynLt9aWOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q04Tz+wU;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE422606A6BD
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 01:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE422606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q04Tz+wU
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f045b921caso7934285ad.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559055; x=1798163855; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WMNk9l/yg9M3T1H7iS2aECQihukhEIIrR2c3SU0M2mY=;
        b=q04Tz+wUE8yfzVVr/ObMce6j6PKaLmwfLVhg/p/NFzFjPamX/bh8xbpswdtnVVrCBo
         cyFElUBmMEwnJfbkxocLLh1Atcwt7WMXfzanadffKimCy78mUOwhmAzkPQ9mmBJxjH+R
         Pmje+BtLvw7uV9N6qg5myzti0u8rbMv1gJ1ydivfpX6Z0ksg8GqKSAhglMU2WL1trD/n
         9uuM7l5vjxbnyHxsSP/HWQr1DQHRdQmKF6jGCqxQbf8QqyBRQEybjWpWIqLRKA8/xg7+
         SHqyF/7LrhJU3MuT7/QWq7bXlW21Y7nOJwz0Ik33D+yFJSS+hsNA0Owldydil9S0/YWx
         flTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559055; x=1798163855;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMNk9l/yg9M3T1H7iS2aECQihukhEIIrR2c3SU0M2mY=;
        b=CWfcxP8mYxWNmoT8O17ltbf+KltFTC6lDooh0zrrcRi+kPwsWP64qkxGABMRMKeMFo
         DvnC9vppoCRczM3Uy0G2xzuUPaIRjaK5rJou5ZxnaF1n48cA2joEC5DlK2mqHeN4LkdU
         3kn9TLxf6YvlK+1Fev1kaH2BxXESmOuN3tqBFb/1dK5RZ7vivam85fhIS8x6PSYg0IfS
         0lHiMnKCme7DhuTBtlyiw6Cld7pWgwFxDBq4QS3wkAOuI6dRDDaL78i4Cdz5SFySk6EP
         CEfsMXG8WZXF8WGe/xSDCeQckYhs8b6fFO1IHiK/uYJtEOVHPAdbDO+pGCsfiVilIKtd
         41sg==
X-Forwarded-Encrypted: i=1; AL+hErHop1x8gd4zmI+oA17ZEugoAtXlJK8lwRS+HcxOjGXsj7CP9HR5xsxD3VykzVeXvrOtCu2dp3c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa2n597DcBIacEbKfgsZutxDTs/QqqIRE5fI1x8/xAgJf0fQJI
	bTMg930t5u6eDGfI3wqPLmyRgEqvNxFHleJqBojJ44pwrPQ4LvuKMgKE
X-Gm-Gg: AZFdTZfNWBD1RVLNgPybvFPd0u7uWXv4a8OXvjzbqvPdtq02TE/sIlijTVO1S+wgqpr
	7fiimbxuEjG1vnNVm9GCzRQFltEK1S5544YYaNARto8a2+EDJZZ1Ts0XVmzk3VfHfUqREaaWleq
	ImCL7NMMSyVRmHBrAPXhWo/XzIEUpakpTClnRPORyINWehRwpq5sWtO2NPtPSDebp5Qv/XcCsml
	yoSgxguf73yBOae1g0gxCaPoq0mYFfP1Zw+34xwK3BzUm7kVc8BUPcKV3r1LvUFBlAGxePR5AOJ
	Mc6Lh+hXVSYOgwDgzo++QcSWiM+EbiemXFtx4uCgtrzZrE8trz2+fn0tIYsvlmbHxnjMOT6dgkq
	AD2z3uORpBIth7eEl1ck4oPG2nQgxusoHUKB/1mUZioLuKaK59K2Syk671dT+2ctZtTxV3v3IDU
	egf8G517cc7dxpDUsBeLwK94Oxf+9d8DnL98ftawYR5BUAsJJJ4QeWWPRXd960Dt9G7K5IywNWl
	mkBlgJh2e4UkpY5FIlRyOfn8DzO67ag6k2koGSFjGJv2/obtVdsDlxFKqx/akhSJ1PfTPtFlkAU
	pJUbKb7zdmg2QH98IZ9wDdEUzPimQE+iFk+MzdN105QXO0ksvxeqkjGKblSR+StYzOUibD/5cQj
	jqEtmPOhnZmYxDH1qkK8BB1bCkh5hWikM6WH5+8r2rN/peAas6EfeHfGbqIFInTQZ1TQ=
X-Received: by 2002:a17:90b:4fc3:b0:3b9:5155:eafa with SMTP id 98e67ed59e1d1-3b96ff8d5e9mr3158019a91.36.1797559054928;
        Thu, 17 Dec 2026 17:57:34 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm6076548a91.3.2026.12.17.17.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:57:34 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Wei Fang <wei.fang@nxp.com>, Frank Li <frank.li@nxp.com>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Fri, 18 Dec 2026 09:57:30 +0800
Message-ID: <179755905046.2804281.3946823514800413233.2804281@gmail.com>
In-Reply-To: <179752697810.3147.10758551860168725975@kernel.org>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com> <20261215050030.1809001-3-shunsheng1218@gmail.com> <179752697810.3147.10758551860168725975@kernel.org>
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

On Thu, Dec 17, 2026 at 05:02:58PM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can this loop spin forever with interrupts disabled?
> fec_ptp_disarm_tcsr() has no iteration limit or timeout.
> fec_ptp_clock_off() runs it with tmreg_lock held through
> spin_lock_irqsave().
>
> [...]
>
> What happens if the 1588 timer block does not handle the TCSR write
> while the stop request is asserted? The same question applies if the
> 1588 timer clock is not running when the poll executes. In either
> case, TIE and TMODE would keep reading back as set.

Thanks for the review.

You are right that fec_ptp_disarm_tcsr() has no software iteration bound
and executes with tmreg_lock held and local interrupts disabled. The
readback sequence follows the existing FEC_TCSR loops in
fec_ptp_enable_pps() and fec_pps_interrupt().

During the v3 review, Wei explained that WoL stop mode does not itself
prevent ENET register accesses, and that TMODE readback is synchronized
to the 1588 clock domain and normally settles within a few cycles.

In v4, fec_ptp_clock_off() runs before clk_disable_unprepare(fep->clk_ptp),
so the driver has not yet gated the PTP clock when the readback occurs.
The fec_suspend() ordering remains unchanged.

Our QEMU MMIO tests cannot establish progress on physical hardware if
the 1588 clock domain unexpectedly stops responding. I would not add a
timeout-and-continue path without defining how a failed disarm should be
handled, since gating clk_ptp with TIE or TMODE still active could
introduce another problem.

If there is evidence of a supported i.MX clock-off or WoL path where
this readback cannot make progress, I will revisit the disarm ordering
and bounded polling together with error propagation. Otherwise, I
propose retaining v4 rather than adding speculative timeout recovery
code.

Thanks,
Yaohan
