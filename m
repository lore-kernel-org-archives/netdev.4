Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626622;
	b=5dcE/w6ID5J04vSgOXFXdZVuJHDRoh18hCWRDFbz02AzsJFSIiv/4Np+UyRZIwqfmF/a
	 4AXlgrk0uksJuNXDVm0nZwq3P1Y5ZStHH0GCjhqaR4PlMGhCXhLrYXr9MCBbPD/aLWw6a
	 rss+ChiaNpJ0gmlYxrFdPWVOP9guZ7ODUweD7nPsLywXKRs+PwVlo548O0TDpqIIvavDQ
	 aM8Sb6Ohd7NaclxqOL2qS8Ucb3ef7nd46U36QZQVcQCo/xYd8EPvPVdWhY6G/wzUt0xNK
	 uBJ0hldpSSeCQfTmND/3wXVuZid1sA46608/KOcZCdERAyjvw4+RXLFnjsJvn/xaBkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qtc2v2QjRCXXQ7Mov2D0EfJef3eULhhnkAcrnyu+Ixg=;
	b=W/KMBm0HhABgKMO255aEroOYaZhSOFJHUXnqbwVD9hb5ex3zB5ZQCuX/8767XZ5+2jK9
	 w8R47vWpAiOR6gkZq8z3+m8UC/k9WzLW5+f86xfGjIRFETtHZGIb9sjrIFCDy0H0Vi1/T
	 9r9p5TH39/Lkkm8TOnNR+G6VROupOCpGooxPVr/wyaM8Rw3BSHvjZoJBRzdLvR3P7N6As
	 Nocqx249nYcFa8hOBMRL2GkxM+lneMmu4y6BVAi9DPqLg3eGHc0MIAuPq22kDuHQ08Ja7
	 JzmQMzPxyzXvgDWovWiTCiBfTjYqLIyG2jLM5CvnwltNnMsfOXsJ+Kzl9aroPN6maWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZSuQdx/i";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0401E606A31F
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 06:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0401E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSuQdx/i
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so4286927eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 22:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626621; x=1797231421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qtc2v2QjRCXXQ7Mov2D0EfJef3eULhhnkAcrnyu+Ixg=;
        b=ZSuQdx/iwKyqW2t2dxOSEVcccf0u5QDVO5z2l4g4NT3nokI5rhQWspQsUozAM8aPod
         u5Vz1Xi8OMFcnyygy6+5WyA9Qw1/+qTBYAC042/4x5KvUCIn78jceCHYfMoHnqvRQE0p
         c1g0Z9oFOtSf3csHzYtiE2I+tVkC4Xtm90VSz/XDUr2KZmEFVC1J1Zzr0Z6rveno4jxF
         VRtnC0KeeTzOTuFmhB3/9OO4WhYMHkhyT2fwqtGYAdDU4hS0sEWE3W9Nb4Nmufy/mWAD
         mva7DjWt6vE9VgRtp7syLc0n2k59PZBW7199zebVFC6p3uDBysth7YMUrqxlXgP8vayY
         MXUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626621; x=1797231421;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qtc2v2QjRCXXQ7Mov2D0EfJef3eULhhnkAcrnyu+Ixg=;
        b=EN4FGhXCIxyTlxaJAvfMkXIyySepU2/AfThNJAvXsG/NCb3xih5wgDOmmkqQkhjq0L
         SL9e6ryDMAlwSZkfjwww55F5Jg2rXMpEa+zIbMS4M+lKsD9/7iKep4xalGtdFMypDpx2
         jHwu3ncpkfo2RdbYbhzJAXSOL6b7yGHNUITtimbnMkrwt3cuB2TDxCpSNckhd/m58CTA
         zKHzxNJ+Kpgy44bxGSdrxIXNoiJ20+HMmOOr2RCKzyac4SmuGjxfkltjxQ2X8Ef+znxS
         PP3St1PwuHheivkLn2zo3Ai3kebH1o5F3wR7cQPF+wbzf/DB1Oi6LxDnXKs99mwZ9g5K
         Bjiw==
X-Gm-Message-State: AB4q+uH7KIOKpWOZ5wieaNftuUOPMBVk3zduu2YTc2w9RkxP3p2DkTSf
	Wl/tzfNFtwEjsyRqwBQWx0UmNIFEdfgIoDbEvz2pEQtECJT/Pmy7df8i
X-Gm-Gg: AZFdTZcPpxBH3LVCoaQjfvi/FRXrH+gGQ7qBPsz8c7CiL6JNhLTlDscKHq4zsXC9Sn+
	73oH5edEJ8jrwHbrUJyFeE27poHXi8GGlZqwSt+xEdrjIYC2mJYJJnyhWIBtG3wXxKJSpf94LNP
	0PpG2U3SiGdnkCLc6dHK5CLS/lwh0I4YWRukqwCJ0HPmQct6UOjZsj9omWvU5vXYoGdEF17OOU2
	VPGKK8b+kuUIqCbEdMJJQC2m89+0y+QcJuGaMGzF5x7OCu7d8+En0RAxk2tu3YAPJVFpqyl9tgN
	TLLlVvRfqvUih1CA1ulPIDewIIPva0IrUXDN4xAQ9DOJowuYCF8e/fCl1dt+1fcOIbLL9bAg7o6
	SyhbaZewcLZpaybDiNmxAjMCKflPltViL5GV84Qe3YSUZte1XoSCiNzkJyV9TvZ6CVemYQE4+kI
	D67Hi/C/oYCo6R1S7jsx0IMa7zgBKy7w/k9XzONPLp5QX7APPkmigAX+vQd3irPr3sTY+NclPW4
	lo0PD9+GzEk9Lfs2FYP/nBcqA1c8lpxrnetTnMfdL5TZOaHH4zB5b/fNGK8FnutkbbJ0/u+jy6H
	Hp/gXPUoFRbq7lbmv3LuSX0Bog7C99MRFQXzIOPQwb1Q+pNiwMb8aw13MoDgI107wU2CuAT0cjd
	7n/kc7l2DCztd0xlkYdPtmFmM1dEAa1xlawwG9/VNS85xoJ2FDPGQ3+iw1x4HaMHYSInLkaUnvd
	fiqb6bmDSLbdMjezw3AA==
X-Received: by 2002:a05:7300:d20a:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-387521bb833mr9448186eec.25.1796626620677;
        Sun, 06 Dec 2026 22:57:00 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm43359613eec.2.2026.12.06.22.56.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 22:57:00 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: horms@kernel.org
Cc: netdev@vger.kernel.org,
	netdev-bot+sashiko@kernel.org,
	richardcochran@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	vladimir.oltean@nxp.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	arnd@arndb.de,
	john.stultz@linaro.org,
	rmk+kernel@armlinux.org.uk
Subject: Re: [PATCH net v6 2/2] ptp: disable unassigned timestamp channels on unregister
Date: Sun,  6 Dec 2026 22:56:58 -0800
Message-ID: <20261206-timecard-core-simon-reply-ahmadexp@gmail.com>
In-Reply-To: <20261204200144.GF192805@horms.kernel.org>
References: <20261126-timecard-core-v6-2-ahmadexp@gmail.com> <179579937848.3135.14198689317939903929@kernel.org> <20261204200144.GF192805@horms.kernel.org>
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

Hi Simon,

> These look like legitimate concerns.
> Please look over them and address them as appropriate.

Thanks for reviewing both patches. I agree that the v6 blanket disable
was too broad. The already-posted v7 core series supersedes v6:
https://lore.kernel.org/r/20261127-timecard-core-v7-0-ahmadexp@gmail.com/

In v7 patch 2, the core records successful EXTTS enables from ioctl
and sysfs under pincfg_mux and clears the bit on successful disable.
Unregister preserves the existing cleanup for assigned EXTTS pins,
but only sends a disable to an unassigned channel if it is tracked
as enabled. This avoids the new disable on an idle SJA1105 PEROUT pin
and the extra callbacks on idle, unassigned idt82p33 channels. The
core still disables EXTTS before PPS, after userspace operations have
drained. Neither core patch changes a driver.

In v7 patch 1, the changelog explains the ptp_find_pin() locking
contract and makes clear that callback error handling is unchanged.
The Fixes tag now points to 62582a7ee783. Both patches have the full
author name, wrapped changelog text, and contiguous trailers. The
cover letter identifies the local test fixtures as out-of-tree.

Nine KUnit cases passed in QEMU with KASAN and lockdep. I reran 100
iterations each of the teardown/shared-PPS and sysfs serialization
harnesses. Reintroducing the blanket loop failed the idle-channel
assertion; skipping the last tracked channel left it armed. This
validation used modeled driver callbacks and no physical hardware.

Please use v7 for review and leave v6 unapplied. The v7 CI report
still shows the earlier apply conflict. Both v7 patches apply cleanly
to current net on their own; applying v6 patch 1 first reproduces
the reported ptp_sysfs.c conflict.

Thanks,
Ahmad
