Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960710;
	b=j+Sql2eNGbNmxt5FZGssv+rR2LDSwbRk6kU/TMQFy5DEBz0qXafsYkgf6aALYSc51T3n
	 0YZI4Jkuos9fDIY+5ffmiDkPMiVOWG+O6cqH3ixaMJQFLUX+Qa4JE7it9+P61myt2cTJ2
	 9VStEJIqeKdadKmLxduDLpTpedorFqoh1lpbLUL0Ev3IscP5AC+ORSFpZ5h369MxkFShP
	 4POxEoxREUqK1va0QPr8Kq87/MLthAteiBfSVCTWMfLoapvwnCTxz6qFeeRJqCwmSYUld
	 y2u+HM/AInKV43aMvaUg/kJciAQOhPvu8ai3t/mDIAiRmmsDhD2w3Av+yzHugdPCWzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Nm22OUk9zSK5bi9Z+TZlZpzn+4OfVmTK6qUwgLRzjO8=;
	b=zBGw/2l4mxnNLFvdVqT3SjBDsuvaLlyzWOaBKd+RbHGweybOx+SQIzunHGHswmnx7XvW
	 TMgu3ZXw76d+ZxeleOsPEWFdlJ/bddq5S3uOKkEEYoxLDmcs35ss3kCL98Rzis5hJvMOn
	 kHxm19TDmUuXzQPZDXAJLbBTQHQ4egesArE1dLSdDmLq3f8xKB27ESzHtu0DgG1bwe64P
	 P8+T7uzI5oO4roV1Roin4fAR2PO+KbQClctwxCAfilwoASUYyquxCg99WzWtUx5gnxbAS
	 C5d8P3I/menKARtxosDqCDp0ZZTwG0sCodTkdYcYN7dvf/EFjtLrs8AtbmPJuwAmuYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Qt1Mt00;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A36606A325
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 13:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A36606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Qt1Mt00
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db23d8892so10012831d50.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 05:58:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960709; cv=none;
        d=google.com; s=arc-20260327;
        b=VuQJ8sSM6s1jXie36/Zv7RtQEWLQ3cFor2YS32hoXmn0qu92m2ytVIXMncZo/ujAF2
         ZrdqZrzkRe9AcxR8+tMeuLeU/eJI9mSHtTd30sapDANbx1pc2sXG1CfCtFxC0cKXEsu0
         SVgStJkBcGUq05hZZtecTV2Byhvs6jQ9L86hxmMck3jZmdmNvB4IuoxXVvMnCpnycqDj
         RmSlZLkL29OFKRgX+wnFk+wae2WkgXqI/P3rgKHKpOHpeSVuMw6hzoOmuYzBOyJBADQF
         StV5bq2zGozt1sh1YIE63qqpj68AzlB/gunyr7eDYT+7OSxsLhYb7j/KZn2l+23J39Ec
         sDjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Nm22OUk9zSK5bi9Z+TZlZpzn+4OfVmTK6qUwgLRzjO8=;
        fh=HO87hVAjSFJtpAq2uNwjYfUhKzZHbLqZDcS6lhAXsgo=;
        b=jnovyWl+edAQDziKDCKHNRQPVSKbhUuIQ2gXGBcXYF0mPJ0+vLV6gZb++vaYo+9cAl
         CVuHLlhcRZp4XYMmklP2omxGM7XH+LdfiKml9sSjSrrF36PDSKuhQIgCn8D4/vWtC2WY
         hqX2oTRrQIqRldwgCp66EErFmWwkbEhQo+qHIGexwtyu8GYMPDS8GHFRHJ3t63q4QY2g
         A07N+Cqk2XGtZvyp9oMTCf9RFJsxA/oS3tX/QLDq3LTFXt/5jQNJRO1/EMPP/9SQ5U5s
         wJiSwaQvkzGQZTFZie11B2PUnND5wok8rNzCFh4/bKBXjAz32ws+7yby/dXr3Qdk0MsQ
         rBGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960709; x=1796565509; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nm22OUk9zSK5bi9Z+TZlZpzn+4OfVmTK6qUwgLRzjO8=;
        b=0Qt1Mt00jJnZzvmIVjDAYA9WMLxRReI6Y8XL37bhT+xTJhuctgZ/uuwzxXrn0STqyO
         l82BOI2Voa96mFHnFOfK/9eRoG3EPi4CIjrrolCLrq/MKpUQC5b3ws8CqAzNJ2uGEdOM
         x0S8IvSi6FrXhEkqoyh1g3oqdg01tzItmNCCaDa93zU2xC46cPp4CD2kVdF0eX2dKh0G
         CPKJXgPiSfrapXjcGDaqNncPlvEebT1TMtrd6kQ62i4FzO6TML8ItqKbU0axQ9j2oKz5
         f3bH6GkRRwtxknj8Hi9hp5UMw7oMaChS+3K8aVnlUJIYbhMHguk55sjie87dM+oOG9uH
         UcRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960709; x=1796565509;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Nm22OUk9zSK5bi9Z+TZlZpzn+4OfVmTK6qUwgLRzjO8=;
        b=TxBgm2h6IUt85rwGd0KR8aO7T51tTK17eOQn74FQtPy7NHJ09scs38NvIgQGiNm5Z/
         IrV4YvlmDc3/EhlILCRwjcwCqW7slreMnLlmZC8aPqpXV0fkKMuH4bcVhgus1sCXljnR
         zMQ+sdHcHG/0bpfUBfGIWteYWxOOOQqYqIj2y7igJbc0x1DQiCR9KXS8Dz5HmmZxK54x
         PneXau1lIvpp9H8K3j1CzF/OhcgIZU5mJzEn2qdsrZ4KQosr+Io4A2mWyoR8nIszr36t
         lqs+R6zJLmb8EHkyNIgINj7D+e5IWLM9QKwNDA8Yibrr8gjTdszWfrAyZqhBEZ1FenKs
         /+Yw==
X-Gm-Message-State: APuU4Z8YJe831cBJzHaAJk1B0e7TKXlPcxxzxxhF7h9RxtHRXHdjt+zv
	lbC3HSZFs+Et2uuYOTNvlB7VcvGIVF31RCk1KHVfrl0Szy0InuobE5NaDv1z3x9UHPKFOtRHW4V
	2YctHVGmyjSVCoiZeXmnLv/hROafkKA==
X-Gm-Gg: AZFdTZeoauS84eJMsvJbIm31DaTMbyFTlk9bx8nBuet4bV8pSONfgFSlGNGfJU8Q1sX
	eKH6NqsKAi1uHGPuMbFB65YHzKIQ5SESwY5wSpYWO91XOTpODPmilnrDS4a/i7swqbhALgoyiDJ
	xezMN/J2q/DPLpEUwReZm4lIUghyyS3Qr/tIN3EdB3xtvdfdj4NyPn1Y3eDjvHx+Jh9Oi768VmJ
	94qlcsdU18gLsTMPkVGYlEDrPEyV3wB5juLjdg9VhPynib5HtTdLGbJHGWzFKbP4JX7Lp3+00Fl
	JGOjXKSX2Jsr2FfXpwdaQHnJ8RPv+MOmnvxdxa2FiK/OOGiXDN3VizcLrzVnyf8oNKT1jd4JaKn
	mvLYI1Auj06hc1dKqMDkCZnRF4Ilx0+CKCw==
X-Received: by 2002:a05:690e:128c:b0:67d:d80e:bc7 with SMTP id
 956f58d0204a3-67df42b4ad9mr14686633d50.2.1795960709530; Sun, 29 Nov 2026
 05:58:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129134257.2722047-1-montrealtango@gmail.com> <179596010374.3305.6692821856668760770@kernel.org>
In-Reply-To: <179596010374.3305.6692821856668760770@kernel.org>
From: Vlad Banea <montrealtango@gmail.com>
Date: Sun, 29 Nov 2026 08:58:17 -0500
X-Gm-Features: Aa3M54qICTvWtjYQJ49-glerdFQrOk5_RPPWAN70pfHErsth4CGP8wgyZzzoXhQ
Message-ID: <CAODTFJTMpixr10N4Pudq8h2SV3QxeeRJaJNV3Ua9kHNOTG7bCA@mail.gmail.com>
Subject: Re: [PATCH net v2] r8169: recheck the TX descriptor after a
 vector-map interrupt
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, hkallweit1@gmail.com, javen_xu@realsil.com.cn, 
	nic_swsd@realtek.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The issue was hit during development: while enabling RSS on the
RTL8125B with the vector-map interrupt model, bursty TCP traffic
triggered NETDEV WATCHDOG TX timeouts. Debugging showed rtl_tx()
stopping at a descriptor that still looked owned right after the TX
interrupt.

Tested on two RTL8125B (XID 641, firmware rtl8125b-2_0.0.2 07/13/20)
connected back to back, in an x86_64 KVM guest with VFIO passthrough.
Upstream uses the vector-map interrupt model only on the RTL8127A, which
I don't have, so the test kernel also had the RTL8125B RSS series from
the RFC to enable it on these chips. Without the fix, a burst test hit
19 TX timeouts in 31 bursts; with this version (ISR_VEC_MAP_REG read),
none, and sustained traffic ran at 2.36 Gbit/s with no retransmits.

Javen Xu confirmed that the RTL8127A is affected as well.

Vlad
