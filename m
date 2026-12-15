Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300437;
	b=pjarXZe+KWaaPSoFrs7zrDaz9i7QbhGmUshs2fJaCeioCF5K1MzD3jKkTKNNE2bfcjM5
	 SBbWcYMQljalNfaNr+7D/NXUbiu7VnoslBWEPLti9w2bNi2KYVXGGGUzZDhmwKyL9Uarb
	 QLO5mXIm6V7g+/oJJXuRE4rMRhJ4nvhpFGjBk4ND1Z+YUQTHiUp0XiUFgHg2BS7tE3IkO
	 2FJPhd1i+q9H/2eiflA8Lyq3B5kMzoIBw54v4098SGDwBLOPqWdBtdT1KfwsbdWb5QXgg
	 ZpCuUF0XyPTFT5ztLBjXvokhTT2QQvZdCUn2oU48dt2mougVuObCL7HRUZQhKx+S/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=TFgcaGBGLnSfXFmSUugst5rt6TJW9z8PXJOxQvHenzY=;
	b=pm8eL7MojlEUaJ+c1WdH6CPMslUP6dBLN+gLY/nJDjEs01OOpaSxThXbcgjAa6ZkZexg
	 5exiSpdXn/+qY6qmb80t0BHuWhGzsZ29vbBo/ng7MSwqmnigVPtGLBYU9hznDSRw7vKu+
	 ksek627m609Vd5hrkHaG9HLdhnKCNVEkWmv6bEYv4mgdq9RZSGOX0jLIq+ZKiUN0XLuj0
	 7OCrEoowHndOX/RqLfl2zzeLNy6bA1vzu9IX3DMVPA7PGeIM3G4dENsV52q5GLNfJIw4y
	 iSxTpBd8VzGUNx4hbtA1BavHuPqdscsT9DA8qdCzSgjDVJYuw/OBbmKsKdhN4yryrUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMrk0oPG;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ED4606A324
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 02:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03ED4606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMrk0oPG
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04f61282dso1503025ad.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797300436; x=1797905236; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TFgcaGBGLnSfXFmSUugst5rt6TJW9z8PXJOxQvHenzY=;
        b=gMrk0oPGikTwHGoOew8ZVK6LDnOqUN+z16SofkHlhZfSprDUn4qLIHyTmTtH4n5Yt/
         EZUFojDghuGr1Ga2NE1f0udddTHiT85BqZd65ZTEZnHiXNRx4Z1xBQF1KP3C/kVjA5da
         ARkmKXb+qiefEWpIge9NqAvWGh8/PBhyvgjweiDC1xYjU8rf7n5B78pqMgeiHgpgIVWu
         icIdYNVYDQ7453qpE/H6Np0p78yfe6pfU6B5k2zVOPagQHNH60sx00JvPF6WZLx4wmCb
         IA7mWQS8SeAkec8YXZpBmCtrNII/W3dftH2vqOGkSyeTIp4WtyPiI44iHCePVHy78OdE
         WV5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300436; x=1797905236;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFgcaGBGLnSfXFmSUugst5rt6TJW9z8PXJOxQvHenzY=;
        b=pAZVYpaWZKh27/2hucPsX+xmCiv/la+pOBdaMxpJNqUWYwI+rs5mkw7LxUDSECpGCg
         G2B2Nr6UBlErqi/a/dIQTvsLNzrRAwYgqiCtONKCtTPQPi9xdou4fUQrlmo6ujotz50A
         sRnaYeJPojp31fPyO4/86eIWEWGXyLw1n296QNPsZjXeo26PnyyQflxdf/BeeT39ZNTX
         Muy0mFTnmrshegfu377Hsae9nH0VgqkjZGUmneFUHOpxkV9YiK21UICx561Ga/VGbrIX
         NecRDOxDkudnsXi5Wa7U4ZBf1OYTfZLNYlYCZ9+7qfvkTapaHEkCAHdtaTMdB8jlz7L/
         Hjig==
X-Forwarded-Encrypted: i=1; AL+hErG9C0lKbFi91mUx/MTm95wfr3NJJtpQA8qn1oDlXcSZrzKZ+xO7dfDrJTWWziGrG9zXet4+jpM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+8+KsqOfz4dPzExK9CTDPgd48Emr8/C5o7ZBf0jzW5ISHA96e
	x9HaJTS2KptaW9BGRpD3aNPk4xWP6JuLrJs9QBN1DVoR7ydFDnPxmaJV
X-Gm-Gg: AZFdTZcPS+5CIE0QzTgvZKz9lqbRbE4LwCbhWoZd+kz5zt56c0pRFNLz/piPYYhxqDr
	btCSIgouMZMtA3SYt87HBvUJN8Bhe8dx1mmq0Vnw8PWT+d6x+PtYn8gPS03+s8UPsJ1zBgsMUNl
	t4XAeSA9YpraWncdGEUVtRtjHGUyEjLSPrX/lPG8019PMCJKBWTL8Bs+KySpjHDf9WvBFSloHdJ
	J1D0An/NC9Ui1lFEi0i5SEjhdmtTpqJdSI7yagQix3ofp65+Kl5Wdskr4pTsQOs4udsM+GLbgO5
	qb938Ba75OrhGYPGbb56AS4N1OnXpuFvqbF3EF070Kgne7m/IuSddQACXc25w8FrQDJsViRLZPM
	8Hz7nmsLgTR3QRJWko4AL/JM+QJJE/fwgBH+JebYT4Cfvv5YSjBYGqtxj6phIUcBDtaioWZovDf
	lpSHt7KCf+CvaLGGAv0o6ZMhESe2+l/A3zfRZZ/PJx6J7tAfMOga+kUEbkPz9Nw5Aohg42t15lw
	2viwulkKdAecoIBeaI1igWbs/FH1jnWFhPblhxR70lx2DCpasczU2lLbZkl/1DaUQ1w9ER1Y68e
	tT46+3Ke0mhX2w8y3EW8xSZtX/kIGbVWRq1WN0A4/iinocuS4iYB7Uy1sPZXfDf19myn4J7eBSh
	02Kh+U72bDl+ksNbAaKgdzoJwQWib1npCJqv1/eW8T15v
X-Received: by 2002:a17:903:2ac3:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f4a92d96f0mr68138635ad.37.1797300436235;
        Mon, 14 Dec 2026 18:07:16 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc41f3sm2169965ad.59.2026.12.14.18.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:07:15 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, wei.fang@nxp.com, frank.li@nxp.com, shenwei.wang@nxp.com, richardcochran@gmail.com, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Tue, 15 Dec 2026 10:07:11 +0800
Message-ID: <179730043134.1585171.2486338666973433880@gmail.com>
In-Reply-To: <179723042794.3136.11401010496797351553@kernel.org>
References: <20261210060936.3482778-3-shunsheng1218@gmail.com> <179723042794.3136.11401010496797351553@kernel.org>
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

On Mon, Dec 14, 2026 at 06:40:27AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Does this add ENET register accesses after the MAC has been put into
> stop mode on the WoL suspend path?

Wei Fang confirmed in
<AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com>
that stop mode is for WoL and does not prevent ENET register access (the
initial stop-mode commit 70f96bd563cd / mainline de40ed31b3c5 also
accesses ENET registers after stop mode is entered).  v4 will keep
fec_ptp_clock_off() in fec_enet_clk_enable(ndev, false).

> [Severity: Low]
> Could the prerequisite be tagged for stable as well, or the dependency
> be recorded in the commit message itself?

Confirmed.  v4 will tag patch 1/3 for stable and record the dependency in
patch 2/3's commit message above "---".

> [Severity: High]
> The patch notes put PHC teardown synchronization out of scope. I'm
> raising it because the new NULL store turns part of the existing
> use-after-free window into a NULL dereference.

Understood.  Synchronizing PHC/IRQ teardown across fec_drv_remove()
remains a separate pre-existing issue outside this clock-gating series,
and simply dropping fep->ptp_clock = NULL does not solve that broader
lifetime problem, though it avoids changing the existing behavior into a
NULL dereference.  For v4 I am evaluating dropping the NULL store and
using an explicit PTP state flag with defined init/stop transitions so
fec_probe()'s early unwind remains safe without repurposing ptp_clock.

> [Severity: High]
> Can the FEC_TCSR disarm below be skipped on the driver remove path when
> PEROUT is active?

Confirmed: clearing fep->ptp_clock in fec_ptp_stop() caused the later
fec_ptp_clock_off() call during unregister_netdev() to skip disarming
FEC_TCSR when PEROUT was active.  I am testing disarming PEROUT in
fec_ptp_stop() while verifying that normal suspend/resume, fec_restart(),
and PPS state restoration are unaffected.

> [Severity: Medium]
> Is one write plus an unchecked readback enough to be sure the channel is
> disarmed before clk_ptp is gated?

Per Wei Fang's reply and the i.MX TMODE specification, TMODE updates
synchronize to the 1588 clock domain within a few cycles and a timeout
would indicate broken hardware rather than a normal condition.  v4 will
follow the driver's existing TCSR readback conventions and TMODE
synchronization requirements without adding speculative timeout-recovery
code.

> [Severity: High]
> Would moving the hrtimer_cancel() after ptp_clock_unregister() in
> fec_ptp_stop(), or not gating the cancel in fec_ptp_clock_off() on
> ptp_clock, close this window?

This is a pre-existing removal window, and I am currently evaluating
final PEROUT / perout_timer cleanup ordering around
ptp_clock_unregister() and fec_ptp_clock_off() as part of the v4
lifecycle verification before reposting.

(Patchwork is already marked changes-requested for v3.)

Thanks,
Yaohan
