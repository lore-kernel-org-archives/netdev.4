Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834339;
	b=1zcXeMcc9mpntSNQysVu3WLmVxQJZHdoWOC8D1FKE940Afxfltp+BCNkjJMw93O19qGL
	 jB7z7JX78Wq/pmR8cBD7HQQe3rhLq5TR+thIduMxYiBIV0QmrTarw42ukrFiirFF8swku
	 8QJGh91u+8UFn+Y97hzCIbXQYN4c7eHJpfZCH75sBPwmD+OH/LmllyJOcAk9GCU+tC2s6
	 A4M0/eI/ddtdMekEVwjQO517iqu/lQdmPWim7m3wEBCh1y2LZuMWbRXTs75oXXRjnjkoK
	 YvxQUFlZ6riDehzzkF6z4HXgOIzefM6r6vwajssEQZoVR4NVhT2gbxg5FGBPgkcHCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8bkR9SWuUyNVWWruHwLf0Rl1ncyS79qtFsk5MqR6xm4=;
	b=n9FpoQQMljx3vqRFC4815BpvTnT+UhaeQ9ZVfM6dQfxMH5ybBfFeVPt5ds4QYAdttb5K
	 wMQ9TTwcPL3KzK1d2CeZGrgoxmMqCNoqrSnn365RB+dppj8iI0eAjtqhSI0/Li3MvCRU7
	 1jk60sk4y4dYewT7+6TN9Mn25nTEBr3hQVSdWMqh+8T2Xz7TEPm4HsHaNgGtA5IWDDYBQ
	 9gtjbe3mAd+v7HHkt0Og7zY1hgW9Oxf4Sp5fMxamkV9ZbPeOCoNsGlPFgUsAkALMWGfje
	 +lXXVgc4mIBhFuARbg260yTT+Ha4XlXMJxbro6bLHVw4CQwBnYazybcu6BLI0KMSWtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="aqg/UYB1";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0021606A682
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0021606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=aqg/UYB1
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491846221ffso1174096f8f.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 08:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796834337; x=1797439137; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8bkR9SWuUyNVWWruHwLf0Rl1ncyS79qtFsk5MqR6xm4=;
        b=aqg/UYB12pfd52S7xY/lv3j8/oLsW7fJ3p0bXHagJ8R+ivn4Vz1dlSdkbFZAZeG5xe
         anmWLPID0n0aZpV6uFHyTXdYQVsYVn9EeO442QIc4bN9m3TjdolrvEN1ybP29BtHr3hA
         n2qDJ2ZBNGsS9pN9ir6dQklsNtvIlCyLnBA79WdnfVFe/Lf3RgbcrdSB0Ra6kPOLZpl2
         4bKDWPjVJSEvAPBK7gUS80i13RyJY/fFOs7vMAsiYRldoX2Oohl3LFZeqYCurkMeIkgT
         wsWamE/MOzJ08FXKFLU3CM3QQ3SjGi8Hj5l6siRB8cCct8xfKTUSL1JhBmzs50QqhDwF
         hjzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834337; x=1797439137;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bkR9SWuUyNVWWruHwLf0Rl1ncyS79qtFsk5MqR6xm4=;
        b=kcxC1JYGq3TQBKzwN2mG+NMlgeeW5U2/8sxVKUU0Mfeh4pkbzii1cPOySM6b4kSWIS
         ken/30M2YJPGssECWJAlukZjqw1tB+c25rCNsD7Z0qO1pHq5lSshcl98FC0ujcbLEEq+
         tDCcln3rXR0lSl17klkbJppKKaRkNZd7KpCZhn7UUawr11w0Auf5Z5//YI/AKt5EKUgP
         J5ygey+T3coXVoc/21P5dhTgVa8uD0JLrU8psvA41HMeSN/IdO3e1uzbqpePy9mPzwzK
         XAy/uODpVg3UDbjDuUbG/zVpzimOk6dC6uECeSfs0cBz4qhj5A0mOY9ZBJ0biXcOxJ0i
         Oluw==
X-Forwarded-Encrypted: i=1; AL+hErHqOQWCnK3UIup2XMrgc1FnHUvbN7WOlqKSCa0EjqCBWJ+uM6OJlW96zfr6YKcqIBvGJUNEEUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSYLYHCfzOEtrNJi/Fqi6H3WnJwYzrD5BNqp3ZcfYCiYKkM+pn
	PY94W67ga9GwQEz4FKXA27K6J/uZnmcZOyLJr8NKHm1sH33N03xJgSnGQgV90q1nFE4=
X-Gm-Gg: AZFdTZdkrnqn+tEmhay1+ocL1Sn6lQMvklFzrM9K7/Wl9levS4ObEUkyFKbJhp6QxHG
	unbLfLkc3GEP5lBCh+PJNixKP9cqqGOhbvcLnXakQtzgnzeIzHfbXe2l1DcjVRr4LaSmwuxbJQH
	+p0ASwlUe7QtP0SmeXHkfxp8ZQi/H3iWpRIhU+sWutJB5wMTlbXjy6qfaPJWnBwPXhWILBVLNkL
	Ahx1I5Nveg7RIbadby0Cjke9AL8In9s9JRL/rCfsOa+8DF4o+WTRDOTGadW6heAO5d/FOBOX4mn
	nK02rxkSAAH9t83zCjshhpTlJrYXCLhl/prprVhWr2YtLWi/y/UXDZuWE2IDOJKXy8nnAaFfw/B
	FRcVecQt67dfcWTuqBzyVB8YUFO3FOS/7EmnKZ/xdTcTJjAe5a5u5fc76pwVMH85HEewJWCUQt+
	3EWPAkk16YmAc/WyiHMWQLLqIzfFh8j0ghDUj+zMSYgyrjFeCf2UagSkahJdWfiO4qp3N/OcqBP
	kQfgXVLu51LhfDV1dx32g0YVRbYmfoM81MFxZt9IVTUngzE9ZvWuk5Fn3hQZ+hySxZKDJRoxW0X
	FwbxYLR0aCSoBq9FnDBtQ6FpOkKIiUx8ONCPfuNUIVpDi1W7oxf+49Oe4c3b9jMJyuhgR3tSMYt
	6cdkpW7lbijlMDB/0E17/AtAlgaZxhl7XCA6OkwJn1S3KJe3aLnJJ82xTF0WsAkIGXZ97scsxOp
	twluskvaHip2wE
X-Received: by 2002:a05:6000:2789:b0:48b:4a2:8175 with SMTP id ffacd0b85a97d-4e04c5dfb62mr4223958f8f.43.1796834336880;
        Wed, 09 Dec 2026 08:38:56 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm6434270f8f.0.2026.12.09.08.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:38:56 -0800 (PST)
Date: Wed, 9 Dec 2026 16:38:54 +0000
From: Daniel Thompson <daniel@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>,
	Jakub Raczynski <j.raczynski@samsung.com>, netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Alex Elder <elder@kernel.org>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	mohd.anwar@oss.qualcomm.com
Subject: Re: [PATCH net-next 0/8] net: stmmac: Add support for the dcbnl
 interface
Message-ID: <axmEHndFqdMIrDTk@aspen.lan>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
 <1eab8ca2-d010-4312-bcf3-b5b674e669bf@bootlin.com>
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
In-Reply-To: <1eab8ca2-d010-4312-bcf3-b5b674e669bf@bootlin.com>

On Wed, Dec 09, 2026 at 02:20:48PM +0100, Maxime Chevallier wrote:
> Hi Daniel,
>
> + Sagar and Jakub R.
>
> On 12/9/26 13:18, Daniel Thompson wrote:
> > This series provides support for the dcbnl interface. It is motivated
> > by PFC. However since the PFC interfaces are not standalone a lot of
> > additional infrastructure had to be added.
> >
> > As a result this patchset is larger than I'd like but I've arrange
> > it to introduce things gradually. In fact I think it could be partially
> > applied anywhere in the patchset and still offer some improvements
> > (especially patch #1 which is bug fix for something queued for the next
> > kernel).
> >
> > The first three patches are foundational fixes, although admitedly
> > these fixes also make it easier to add dcbnl support on top. For
> > these patches I hope the individual commit messages are sufficient
> > to justify each change even if it was not laying foundations for
> > the dcbnl code.
>
> Thanks for this work :)
>
> It seems some of it conflicts a bit with Sagar's ongoing work on
> multi-queue support :
>
> https://lore.kernel.org/r/20261124000415.4067701-1-sagar.cheluvegowda@oss.qualcomm.com
>
> Mainly it seems your series has assumptions on the 1:1 mapping between
> the queues and TCs, but it also will likely conflict a lot.
>
> Sagar, do you plan to send a new iteration soon so that Daniel can base
> his work on ? Or maybe Daniel you can pick these up ?

Thanks for the heads up. I'll take a look at this work and see if I can
see how best to align with it.

Is that Sagar's patchset likely to move this kernel cycle or the next?


> The rest looks quite good :)

Thanks.

Given this is a fairly involved patchset that I shared late this
kernel cycle then I'm "winning" if noone hates patch 4 and sashiko
doesn't tear the series to shreds! Anything else is a bonus...

Regarding "not hating patch 4", I went through quite a lot of different
and involved ways to handle layering up the settings before settling
on the current dcbnl_settings+better-helper-functions approach I am using
now.

In general I've worked on the basis that having helper functions
that read the cached state from priv and impose that state on the
hardware is a useful refactoring and will hopefully offset the added
complexity of handling another source of settings!


> > The final five patches fill out the dcbnl interface:
> >
> > 4. Is a minimal implementation of dcbnl::ieee_set/get_ets that limits
> >    support to strictly prioritized traffic only. Whilst not especially
> >    useful on its own is a minimal way to show how dcbnl ops interact
> >    with the rest of the system. On that basis #7 is the most important
> >    patch to understand how I have integrated dcbnl ops.

TL;DR - if you choose to look at any of my patches in detail, make it
patch 4. That's where the design is!

Naturally this makes the #7 typo above more annoying than usual (patch #7
became patch #4 when I synced my work with net-next and I forgot to
update this bit).


Daniel.
