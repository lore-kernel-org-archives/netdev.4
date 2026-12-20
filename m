Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797786691;
	b=Tv+cZcAz3FinZgtl6D6aBhmlBGsL0x0TTX6lKKUUVZswv6sIbYzsiZtMFV8mcZgCZa1i
	 VoqiMmxHUygzHi/zjSQUpGwELmgW/IGRgv6Tc9/fKdyGUPmPEodYF8tjB2et0kL3TCtzV
	 C3GF4TytH18Ie99F0j+qvtn7y0Hqmhm+6FNKU0rSH1kk9Grd0mWUegYLXrzC2LV3yeALw
	 dmZDus0V8yie1EgRvf62pWYuEaplQYlHmoldoKYQePc3nt/KRKiRMkcXPS8naeWfuni8o
	 r3pgk8qk80ufJKGwYciHtHB/HVoW6vqiywiosJLuUFcEAve5BH30BFzwdpJEk61dD/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uEC+Bsgqvadmcm3uTjRee0u+nJs8WLe8BR/dnATq6IE=;
	b=1QZNiVKit0pck8rxs317RXOonG1TZFnWGEXpIBthKBVRM9oJgaOMrWTHWTGB7GgcrBb8
	 bjuNHtB3l2+Vcp1PIxumiKInsI/e36lQMY5gtKity4ppShYYQ8rgrnGX+GkrYlSpOaQDi
	 f/31/T9WACIfFxCMgIt0zSiiu+pGf7uZuA06K0AIguZHqjpDCypJT+AI+aSx7xCDDSGWe
	 fRX49TzaDkF7NLI9k+8qIf3qHnDOkj63rgH4vQtTxMcI9UjuIbCuNfH+Az2jL9AVtTlSt
	 F+aYv691g/se0XITbB1hICtanp3Er+vZmeDJfY7RGT3gFNqV9PZyITPHAYcdjWRnC3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qCmonWjh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBC9606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 17:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BBC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qCmonWjh
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so3119127e87.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 09:11:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797786689; cv=none;
        d=google.com; s=arc-20260327;
        b=TcBGxAc28A4K5inf5ws7dXYDnCSuDJ5v7OiFcIxfD0+PWPkjY3E3Sv0gYExpJrt0XU
         HKRvoqB/Vn/scr9AetN0c5Z0JtSipQpZynLIyD6oog28Vxir1X1yCQjh82Upahgbzyvn
         lI6UUsO+j1+VJpMNx6ADn/OiKUDY8PnnOhsTG4rJRsng73jYm7/goDDF+/Y+YNUPzJmy
         bnJnKoAv2ajtSusHyu/l9B3fOcKf9LXM5+NRsL7sdSITBTOQiRwKxJLg2mWEs0z7G6U+
         ahCRZ9Ouk0i5PEZs6hXFhm29ZJu7Xr6agmaXZKgPnmddrbj6NyHZDZ/bmnMM08xdTnqF
         tOLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uEC+Bsgqvadmcm3uTjRee0u+nJs8WLe8BR/dnATq6IE=;
        fh=ILagw2ezPJnI6A2wvFQLotf2dzrWIMIk8JFDpuY5nKk=;
        b=AA091d1DFwyj95Igt6UQpjlTXFzlHAMkIqodJItPoU9urwgQP8Mo7zs0qTu50fi7se
         iL0v4Ck1iNJjz3oLv4+H4ryguCRzFjGfVSHsEBCDoxi+cyXl0R7UTcveHk6FBMcqWfT+
         B8BugOYM4RrZNOCj8w615pFyjdewB8tobWaWMuXWDZViWMVvHrTQ62ArvnRc6lhgDhpt
         6bh1xkO37zXDgiwMozVE3ibO63Y0jEyNIKOxLg/yaNkPBeghWSZsPfwsHi/emPUWbSUd
         zycoLXl4RBkqc0YWy/FM3WqN9kRxYUwbMfKiKWrie8zHEdZp5eZ8Ruve7jnRHQECB2sp
         iUTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786689; x=1798391489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uEC+Bsgqvadmcm3uTjRee0u+nJs8WLe8BR/dnATq6IE=;
        b=qCmonWjhskRf9uyqoc7xnD/P1R4PI6qkLh/5YlolpI/IuXr3mb59gp4o1rKo6/9wAd
         3VDnq8Ieen4WhrqS+vqgAVfrnWta0vSoG8qP4Yil5MkhLgvxtt4Wf78J8K9a+Rj1dUu1
         bUURa5EqhoJ4W+hZhFGKemv4dbDHMMeSwrme2pn9joW3Mf1CD/LmvttofoqLoI6zb/M5
         AeRWMTwLKqQv0d7t6zP0AUOJ7zztdL0YxDijatLNFd1/RT/Vxu32pM9kZviVY0uX7feV
         nfny19OjevBj2Wp5eJ0TxTds41s85/mSsP1n5qeTLouCJuMLhkGFcyDnH4nYR4REFEUu
         fSLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786689; x=1798391489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uEC+Bsgqvadmcm3uTjRee0u+nJs8WLe8BR/dnATq6IE=;
        b=ejsTKhErdguZe+cUBHHSN1i5+JDMiNjgAu84edaDH6O7i0u1g6gNCLdUNFJB2pPOu+
         hSm922FkZfeM+1UjQqUH434ubA9KrAZ14o27fZSKcTrzZ+ZrxgVDD2e1LbwQiF+GV1ZQ
         uJE0dhJ7FqYBhnHpmoWni9cTGA5de/vSnMU2UiWZsFgyQYWGFsq8MQjOTShPXTZo5+Nl
         XXUCHxWAq6CWvbws5rAaznwr8oWTYEo1c+zIukj+7OWCHdT4UgTVuLX2v7vczAZb7xL+
         RDjmkKgEB5XPkoBdHEJ/QE6pa69C00DMVyb/2TZFluFCbvt5MkQnYz/yRy0jsNrFp94D
         PEPw==
X-Gm-Message-State: AB4q+uECtvHGsNm7bvgeJIWGbKKVQhjkWSGfpMEW5srwm6iMb0/kn/9Q
	3g/Hr+q9XRKyDFcSnySW50JCDVI3BNqkh2StuSmP9QUz8OzEwt59kb5V/VLQ7zEgdWauk2RLBzL
	3gEchrQfx/sL4RvrfdTAZ8OHrwfGRQTw=
X-Gm-Gg: AZFdTZcdJTf5I2IBKawxPkekDHQIdJSNm0g6uW9cNJY8LYun01q0A4qaprQEaU962Bn
	TYr0607EHSK85slVKJgOHuAi5UdYb+tBIZQNouQJhM73VsHbOL+LuzgF0SHIPKEMQM2EY3GsV1V
	tytwoWia70Dt3kUL50WQM/zdqU9F1n8CG4rg90nE8PsfgGfRRykAqRZEFxKp9ODdatP3m2crGFa
	QFBoqHnZQokY+j+xxaGDQzqwfA4NfioDRqPZaXatmUDfRLfTo8uNG44B77Iw7CRR96dx5znn+Ji
	zTUVUOyMFbBjR5/m+I+2ZPXCJi1oJDAPRqeE6MexjhTqbef6/86x0upz8CwZa+HJkfLEQU6WJwP
	0maMmtm3sh1U20+TeMT7mOCpRiRo2WtyiB+Dt2t2wyiG2hNEEkPyQGxH2DLu2b5iKaXJnd/tZwx
	VHA7xcPwQp0Q5AyBbbQ5O6ikzqq3pTkfWRDEgqqYHrxrO/tjFxFdpr3r0nXGK1EmpvOiQjvvuW
X-Received: by 2002:a05:6512:3e29:b0:5c0:465:3fb2 with SMTP id
 2adb3069b0e04-5c58088e264mr989357e87.3.1797786689411; Sun, 20 Dec 2026
 09:11:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210170758.5783-6-ahmadexp@gmail.com> <179726813932.3136.14773108924633701510@kernel.org>
In-Reply-To: <179726813932.3136.14773108924633701510@kernel.org>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sun, 20 Dec 2026 09:11:16 -0800
X-Gm-Features: Aa3M54oiMGgANA1-q5ecFHcuApHoRmela87gguXaMy92DU9BMmT4yShv6uZumus
Message-ID: <CAOQiBWPTxb34FWYQSfia8K-jSzM2e_qUikoJsd_si2b9TwNPBQ@mail.gmail.com>
Subject: Re: [PATCH net v9 5/8] ptp: ocp: recover SMA direction from both
 enable bits on bind
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, 
	vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	jiri@resnulli.us, arkadiusz.kubalewski@intel.com, milena.olech@intel.com
Content-Type: text/plain; charset="UTF-8"

> Can SMA1/SMA2 still lose the IN: None state across a rebind when both
> enable bits are set at bind time?

Yes, without the additional fix. v10 patch 11 clears both halves on
explicit disable without adding any writes at bind. The modeled tests
pass on all four pins for FB, ADVA and ADVA X1: both enables clear, the
neighbor is unchanged and the disabled state survives rebind. The
fixed-direction and ART paths are unchanged.

https://patchwork.kernel.org/project/netdevbpf/patch/20261219143319.46964-12-ahmadexp@gmail.com/

Thanks,
Ahmad
