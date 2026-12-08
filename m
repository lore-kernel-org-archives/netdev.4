Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732745;
	b=EQyKtvE9zhMd4o341IQCophmWqfnF+n3Vx8j8s1lFuZm/G6eaPe8Bbv37L6PnGj0Tcyd
	 1CAXLv5MJx+RfPuO7qTLnes1y0CnuYOiVqOMfYGSmDXsMfxilkHUd/j17FvaBTdigDzsl
	 YG27dnBxsHkJ+yBnNIUTmmCBytgXCVAF3PbE/Rm9KdMfwT0DrbaTOpe+N82wIzkk8BSsK
	 EQjmmj4Nii4y/cXBCEFAk4DwHFx6DEr1xZrFOwgRwnmjKakH+Q4E0+AHXCBPBkUrnZ+3t
	 LigBcIYvmOwf9vNKKx0b1YGw+ENe7tC27w/5CvZblzfEwtnrUiQyc3FY5JEl3/15OYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:X-Google-Original-Message-ID:Date:From:To:Cc:Subject:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LFkHSc160Fi+rFxfWxjY9lXJvc5zCHI7FVdx97jSVVw=;
	b=yJXw+2d7izuqBCeRTnYFKfRGOl6ldmEi6zJWpX86BaUMs1pRnsafVkwt841+ocQyiHvM
	 wPQsgU0FQRKUc/OWrDPrfrLnATxustK3A2JRhv35tHP9Sa5PiybcPbG3wHvFwlRKUaK7U
	 5n/5yS2Pp4wSd1dS6fFCMvKH0ALW7C1CdgP6TZmbLThUrHnrPhvZcSe4Mn/CIpwGGMnuI
	 OSsCVBg7AfFmwHvifJPL3BRa6vhcOEekdS0HXNFF2MP2LHZ4v8dDx9G20Nl3pI/1A99if
	 +U3TteijZ73deL4fFLNnZG/Se6iEB11aNAF/palIQgbcRzRxX/Wgko/yLZ7us3jI5Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxOIrvtS;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1385606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1385606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxOIrvtS
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so6758425e9.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 04:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796732743; x=1797337543; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LFkHSc160Fi+rFxfWxjY9lXJvc5zCHI7FVdx97jSVVw=;
        b=KxOIrvtSdtfG80ZWGWO/8UPH/ZdVAlTKL99vBgQpcSh9NcZZ2cbRvKmO4X1lGBDWCe
         XCAybZtPiovf9mNka3MeRWjgN2ctPte6Urv91cOAWxu7//MrT755JNWPKE/NZlylQCgn
         wEJg7FbZXagbWY2hwnbxxLo3WEUdJnJwY++eWcrfk/eY53/B9fXFjNw7CLf3QYOWGsnV
         EZCDyMJbeEgsttNnD2RSC0/c/kzVZAVAGTdgTHA//+qEIQbif451Bf8TKcWo5jcEKIwz
         kX8mpEI2mlbHlWN60awohhbRGATbdoBkoaNGzDcVRyPnsr/oG5quW2geZWHEtijoevJT
         IdTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732743; x=1797337543;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LFkHSc160Fi+rFxfWxjY9lXJvc5zCHI7FVdx97jSVVw=;
        b=pgKLrgJgJcUWg6r/btJsDRDUOG6IBN6idOyv8LBtg+HQBExwbzmTd1w0p8hcoy4tg3
         ehNj9nI/D4W+v3OaPCfUQJy/nyWGDJ1EslLHSlWq7afM5cUG2qelwYJr2j7hltR58bhC
         DScDbWsrIdsGPHRCr//ns8/XXg3kqzffP7xIgXPRbtnO22loekPMtDDo5jNhvjivndyv
         EKK95GBVppY/G4N8LzhdVj3bhXM2c/lpdODdNjNqTErVo3GOUizOIabf9tksgfzWicMc
         Sr9FulywDidpFOuOkfw70//bTDAjP6CMG4b3le+0cOiPFmfMOrD/1nfcO1sT/qBN+/fv
         dtSw==
X-Forwarded-Encrypted: i=1; AL+hErFhT3SzO8cX/GbNyursKMWF2HcoFqG3XosFg6+YpxhSekcR/Zj8Au7KKZg5wXrJIMGaFHrGN/M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MYpDkouvM7EvBz8WMhwn1kqUYtIoMITJGvD/8YInURXroC+Da
	f1PgGmpYczCmflrZ2UKBYno4Zed2/Pv8UkirClUmDw9ldDRHU2l8a6FX
X-Gm-Gg: AZFdTZe1JhU2BDBHIPtAJryWMzW9KmhgbZY1Hmjbgdu55r9phWpYidTICm1+H+MkJF9
	I+EpXqru67Z7xFE9EK5n2Dcc5vjyLC8xxC7GQXC7wXWgC4nWor3cQv/7SRKtnXrEs2qNKHdV74o
	wqB9/HdF24UQ8qyB3U725O89qCCDDm0thgkIW64T7eW5GJQXh8wJeP2yw3Ncd7Bi3qLmF7dTRAa
	7uEH2roc5RC6TviFdjmS52ZyiEB83qxEYgoaTE7hvT1jP1j+4vxAuaGmMOL4S5GnRgls9FLI88L
	HwJggN0dLX7+SJX4O9Sqb/gRdJ4R2WAQVVaQvxS3OWLXwp6xlvX5qNQcPCaMxdP2lf3B76zJEMd
	3fFN3M0M1bVIclmGYenvWbBuTUPCTonOcXEwLT3M+sRTPAUUXX4mumukj1iv2yPLx8xKtNajEUl
	moF5vDsiMqNs+tXG8PMU0yAbHf0mk+AchguYzU6FrvpICX0vul9XS1P5msqUgsNrjNh7+OMpWbl
	eYiXZ0byDhky6q2z8/Rddgawj/jocq4MON8IJj8xIQgcoHmLggDC84/haXOHZQT++sy0Ag6xMxU
	EaZUZB9yNJ2glYJlf/a36vP0an3AhroJgNQfbOFqW0xjpMWjd65K8U5YG7WR6j2qrAfH3iVZPwi
	rL3A4awPAU8Mfj2A=
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bbeb8b07ddmr259648525e9.18.1796732742661;
        Tue, 08 Dec 2026 04:25:42 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e52900sm47594105e9.4.2026.12.08.04.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:25:42 -0800 (PST)
Message-ID: <6b17f746.a2c876c7.11bc6a.c9da@mx.google.com>
X-Google-Original-Message-ID: <axf3RD82eeSjEo5k@Ansuel-XPS.>
Date: Tue, 8 Dec 2026 13:25:40 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: phylink: prevent PCS polling from restarting
 during stop
References: <20261208121657.154180-1-ansuelsmth@gmail.com>
 <179673251217.3307.18114484767665239074@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179673251217.3307.18114484767665239074@kernel.org>

On Tue, Dec 08, 2026 at 12:21:52PM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 

This comes from code analysis while touching this code for PCS. The
scenario is almost impossible as in the same time frame you would have a
MAC/PCS doing the link reply and phylink_stop but it's still valuable to
address as we can retrigger a timer while it's expected to be terminated...
and that is no bueno.

-- 
	Ansuel
