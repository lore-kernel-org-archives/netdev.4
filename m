Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797785091;
	b=Hh7CCErmzEv5KSL5WhyrKiJSZRw5BM44OBlN20L+U/k8l96W0oqoE8RR7T6W4JiqbEV/
	 r5tEe9frH/qbD68QyQ2BC7YyCrGo63TLYpBUQAwlttTVHhqlF6gH8tZyWy18EGBljB/Ef
	 T8nylVwWG2/5Mhn32cfxIiNR1zSxdMqyoWGCvTozhRgjpQ1j4PZRz4SBtheYtL7QmZq0p
	 63fquo7AfACDIvaFaQhdW2dgT+mc/MxQmrvJWQBK1LmS+SFb7OwR/KSbvcxDE0ViWvPCi
	 3ciRmh98TqjmuinPrcdxMHC6WWfAkB5YcaI15n7AqPPuVXVVpBVKz4/WN79rkx7loHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8OjqdN2snmRMzxbHTzVt3LB5/PI12Gx802cbS/xpU8A=;
	b=YTC6cMziFrxornRbCctFIrArm/RqayeFPPwkrVl9OhFFDVFv4UIjSr5SM39dZDkXlsX6
	 8jSVC/bGVE8w1WsrT8Y0nJWjJigOu2kJREYOscpZqt9pOluTP/MnIwYrkVrCTg7GcvDGe
	 0ZfPpT2Wi2iMf1y88X4RM+RaIfrcxRSz6KPAfN8WSkEp4QViDgMM8745rg6MrROh5LE9V
	 hg+yWO3CoT/i98iYb4Oe4n0uddkJ2CW3yyIPZRokO64D6e4p8jmcu/fsAcFZ3DNwpAEAo
	 3Aba7JNfSTvZj4PmaX0tk6mSyLSY4jAoUYRSAZdVcIppFlwBx0X8uc0G8Ffp+vjzFSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpV0h+mR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DF5606A325
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DF5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpV0h+mR
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3bed8664bbcso9042851fa.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 08:44:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797785089; cv=none;
        d=google.com; s=arc-20260327;
        b=J1r5B2gzwBjdkILy+gdbxruzoSjZtc3DtDvucHbhkCTtV7406yxnP+k1N0o/cGH4mS
         hCJK9JjpikVxTrBcFkh5frytD3TZXJUm0WfKMLp9yO/iiB0BWV41t7A3XOEr9vM6ORQP
         NxXi+k2LHncz6JNQBJuGhMMmK8XpjQbkOgaIIDiLYifZ1FxE0qbDxQoaFe56342LEDNW
         qXbricD8q0hfiPJgEHlQ505kCudeIJX6XQNLRIHTvUtJbfz2fb42r5uXACK5vLYKdNp1
         P+Q0mf9idRvaPYeKcNCB6WizlC1DdNXIi3cB29WRnc5DDczsr+dN2uEvozjcVtXKiMtj
         e7yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8OjqdN2snmRMzxbHTzVt3LB5/PI12Gx802cbS/xpU8A=;
        fh=DbDRgqtSGLiEwXGdEBD4K+wq7B0UXrJXt+sRerMETcc=;
        b=EFmzZuMU/vWxdc65oNlQSOKFcfmcxiFvtOsVLmjbBypN/mbNivhltEUqAQY38HJM43
         9yF/CTbKqhdDgdV9HjfX8Qc6d9s7ItaVBggd2tzG2thxa7js2ndrCqpx/iwvbMPtg85r
         xSgVyydV8eKav2ZEqrSCUxTg8YHU31CRJVxlLTCodr8VaiVxSK+/wLPVakiYjaHUY/nP
         LVHc+LsJXjN9W2k8lHy1cmGdXBtEU5eW3qLSd2Gt4pSa4ZTl0fZNEpiAbl5I+wNQKzYo
         e0VjL2PvJmj2NQmytTQ5Ex5i3yMsw7ypw8bMhfERGsugOCca+QpRaVFAAhefEV/Fpdnz
         4+GA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785089; x=1798389889; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8OjqdN2snmRMzxbHTzVt3LB5/PI12Gx802cbS/xpU8A=;
        b=dpV0h+mRGtEp2Rlaitac+UXjmxtQIlv9cSRT0m8oiWx2CVyzc6eQR+bIcI53/DuHBC
         N4sPN0NOaV+Z6L4Ahns7IbnOJay226JQ2UK4crQcGISEEakjuD4UnVvYqwO7xRMGX59n
         qZreHtSj9Ahf50nnaKIT4Jw2I1WVqeCnejM5539SxPOyb2+U8L/2lF4jZ6sMVeWmW0sc
         27xQcuJO87gWvmtrbiYhg7gOVdhPokTMX2+Ut6VsHn6nE39QorqvBj2g39lCNXsxB1Bw
         y4o0yXTQRxzprc+Nk12v2DEq/LV70NeGiyGuZiMgIIjBi/I6CwT7PDn0UDQZQcAIlKpY
         lxDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785089; x=1798389889;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8OjqdN2snmRMzxbHTzVt3LB5/PI12Gx802cbS/xpU8A=;
        b=FT0gXY7yuSZzbnQKfP87wc923tG4LBGhk67OFle9T7/nw3/Yg41h0QxgB6zYucMC9b
         2JkAoNSDzGPcgf9QEeRK5PBiYKGDIAwzfApEw/FU29GCfLV9CUNHoItuwsRFSXVEhHcw
         XyhcivGr7yrwrt5Iq6G7L94VlwU8xLxd/oObNSTHjok4KpLpuRYfKs2wrj840uqyD4UP
         G4dwwNI3T1aL/fxQ5h58xhuxuV0tCcTrKav5UtrQFoiCl5uypF5vnNbfc/1OzDCalxqH
         bv+IOvr/CnJX2/PW1CebI+BKOLR5rpCF9D1KB1CrBUQU4d2MBkSCPovGBWCU0b0a7bmF
         SHQA==
X-Gm-Message-State: AB4q+uEuNA/OLq3lpDTDFSF2zXWJOfwSG1jicPoh+pOm+vq+UVqywlfN
	ILjbU0/yindLTQeZuY78Hv39uENi4cTX9WfEjxI8qNSRRKWeKVo/3MTxD92gApoNozhKcLDDGMX
	1tj1xw/6iqexOUEZXfbjUBb8Apx4myOg=
X-Gm-Gg: AZFdTZeF18fPf/h5WKvLE795weDwLNaGonqcIre232LyZVzuhBwBj5CSoNlHcTvHDor
	NflRogZxRGHT+LMlk5Fs1Fzho7zW9NDNGs2O9OZvy6uKoZ2j+x4uWK008XmQLOJ+mOPd0L0M50Y
	hIHWyv8WO11XmNRIa99i9l6nX0qSxMGCItusHDGicsq4M4vDWS8tbX4xJA39n7YMgG1954QzmTU
	jut+20wWqJzLbyRi5D12yZXpcAiJft8oDhmp7KYH8u05W6+E8yBVD5QtJy0X3DQCpoptZzghKRd
	vFVCTlnD9p6JUV/hn8dBWoFTMwAsNjJKaorJDQWVG3HO3oVs1GJQ4gBJvzevYB4HnmzAP9b/nF3
	Y/EDMhEyxMqw2Z/NdSOaClLt4OJaes9BVZ0j5i2vWfJUPKo12CRWG/Euf7h18S3hCq0mhED5JE5
	/4AcQHF+HW0n3JKtP4Dq229al4cW5w+hxFY/uLIQRc0fJZ8U/G1O5X48e1BObaQ+d0tl9s9uzI
X-Received: by 2002:a05:6512:3d03:b0:5c5:68aa:99a6 with SMTP id
 2adb3069b0e04-5c580a45e35mr1064350e87.42.1797785089107; Sun, 20 Dec 2026
 08:44:49 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <timecard-ptp-core-v7-resend-0-6bad78c9-ahmadexp@gmail.com>
 <timecard-ptp-core-v7-resend-1-6bad78c9-ahmadexp@gmail.com> <d3d0a909-cd3c-4254-87e5-0aa415bb7ff5@linux.dev>
In-Reply-To: <d3d0a909-cd3c-4254-87e5-0aa415bb7ff5@linux.dev>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 20 Dec 2026 08:44:36 -0800
X-Gm-Features: Aa3M54oKa7LIY50WdXlp1SuuMeLwXEaR1rLASansmVWy7CILEIf-VZXVAQUxei4
Message-ID: <CAOQiBWNQN+7S5sCFRWo77QwSK+tQYbM0HFhBPT+gS7esRZCfLg@mail.gmail.com>
Subject: Re: [PATCH net v7 RESEND 1/2] ptp: serialize sysfs enable requests
 with ioctl paths
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Cc: netdev@vger.kernel.org, willemb@google.com, horms@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com
Content-Type: text/plain; charset="UTF-8"

> Looks like you have lost my Rb tag during re-send.

You're right. I missed your Reviewed-by tags on both patches. Sorry
about that, and thanks for re-adding them. I'll carry both tags forward
if the series needs another revision.

Thanks,
Ahmad
