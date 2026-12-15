Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369689;
	b=R49YRfJzPPZM17WWU3x2mKS7+r3b8mEmAA6RZYtegP3zy507k6xxriuuXYTPb1x3gNqj
	 pK+nFvrVT7yR3sGNG5LwEBfp6Xk0Cp9c1oJqYiJqAe0ovhI2oyzlxBLxlH4WsjX0pfiSV
	 AIRfGsUFHyRVrStKXv3jsJqIiQQeQCwygARbTVhfaJyJPW5dIqVZ5R2tqp4B2AB2qNgG2
	 OUOHa6LQMxn+HNXvbMlzjZLUTOdeW8xmSsLDOSCTxtCy7ll7cvekEGXg346pbSPzxpvML
	 IeQkmeaRF/x+k4F7582SNHIGd3SyYqvWPt+9bc6Xl6zpGLtqM3zXNt3lvPkavJNWWPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
	b=DXjvlkAJheJ417Me+qRO1i70TtVMVagwPjepzTzMPDE084I/KEpxrEVxdWYUUsD9A6x8
	 g60WqOKaGQzfO3LfF0Xkz72ocJZJvYsm5ZYzSVNyJp4oyns+LiOenfpUJ4K5CNHzOQHhn
	 sQc6kdhuKCRGbRwFdynXOBvDu0mYmT4BELSYHkzPxrmmcPajl2weP4pz14o8JNKQnDzB6
	 ds8oTLFA280/OQewr2qkQQiIcoa3Z2EBkxiXb88yCVm3cgkTzhrl3yVAUVUAWmDDv0AkU
	 kMHeC1Gb/fC5Q90UtOtcC9XL0Cxm8qqgVTeuze6FfuM9PHJUWLG/w+VOe4o59+14Nqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=evGbWYfg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA18606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 21:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=evGbWYfg
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so11271307b3.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 13:21:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797369688; cv=none;
        d=google.com; s=arc-20260327;
        b=c3+WkQCUebQdiFy0iHD8iZOCIqEHKtdSP6+ObE4pFJpF7Cynjfhq2XCSMwqjJIN/+L
         r5ODBG0N+d8tgh+bKrQoIzpQ02blb9HGuiLDoEC0sk9wMDGKQS5WYxi15mKxtwuWDakP
         SJi6WOH+8hMEeb8e3/a9JIrKoZfWnO/o+KaFG4w4QLkQIlljAcsfPJaakdDmq03wKchq
         d1lZLfJ5iaP1i1DVFMH3kUDTrd9jQPiuC7KanXlXphNYizAJ7NQ5wDupYk213i01YcuN
         CAhnaB/8qn07YXm1RC9xA7MDK/ppX8GzVXK1PvLG2BSOg5S8zrYeuOA6tU4ZEJGJim+U
         BFmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
        fh=NsY6Hv7B40xZSJ/Bh48oEkfbGx64Z7vmp7bflDPLmE8=;
        b=WQqYd4yvl6qiZrjE6JoyAAAkQl3r9wRLO0JBNEf+sYaC7YEvrRXnROhsg2JO3ty2Hh
         rP32kOUyGaMKXKRBHG1llP0Msk9xcXpuTT64gSUJ1m8E2lcceRTL3t1NqkrCT3vyUICb
         ke1sxKk8tcSteMU84anotZgaM28u1Q0CW4Evz+EpztaTep3UPqKf+ETNRmeLfeMx44SC
         Vz6LeE6lLq5IIRl1v1KtP6ZTmYeowNnnzWMisJvEphj0VgzNjOLBUB1JD9awpl58E0/N
         xTnjuPl67gy2EXnlI6xLcrYB/FSH+dQ3OtBbB+PutC1ttoDuzpBvEGu36E5RDSpxeaJ8
         Bg5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797369688; x=1797974488; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
        b=evGbWYfg9hbi5jkwizaK/GBZOewWmG4fl+TpHD7Dhvh4bwzaw4lfo4S37oGS1Op5kQ
         drVuFLUGmu8g6u4ts/vgjsy2eCVD7JrbhAZkkz1YmCjE+TkLpvLjkz66E0IugobKhEr6
         IasPT86OWHPwPf95VswHr1R6Ew+Vju9WPm2yM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369688; x=1797974488;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nz/5edDGhAXPejN+Nr7AvpN+o+WDviJ4r7JSqBGlrxs=;
        b=v+EbNYobo1JeXXlNHfzWwEpDxnORMddjSl0ZiE0dvwDAdNcFMRDzvoX0JnAc70U6Kq
         ZQT2cv3Em60qTzC56DcHjoznCk3Xjgvcc9cXRNldwAj17M5t5zwcYCwkmiD1CCJfU2wH
         X1M2vYlm3zK+PiaIHfH10YSHW5DzMoI4F5sEsrU/eIeRIWKTowTOsDLEPX+LGA3J7Yls
         0uxsqI64Afqe27cfMIHieVjcUNnPSDWdwrL268t7E8NFZTLsNym1Onyro1KSWOZwS6xN
         rV5iYbbKhKCVdHCPCxUw0jt2kIiuJNH7U3sQxr995zv94XrGkobpMD8P4wtQf60zqhko
         PPMQ==
X-Gm-Message-State: AB4q+uFHh787R+0o8vT/CHMWAaTg9BGCHSPQ0J3+gJ4Q4WEbxgcBHbzL
	nWRDnI7VUVb+p0NzX2p7o8DdCan4IGHNABMeuLVORlkEVdFZsmN195Edoy1rKGNQ/iGbNiHnKEX
	+v6netWWIoPs/iaWoycj4uQZmTZsknSUqn6nmzqujAA==
X-Gm-Gg: AZFdTZcnnrt7xywXyJKt4lMDJuHCc6MOingEZIxmaSJba/QCH4vnEUS247qgFkEQKIw
	S+nAJpsJnO7D4ZrPiYTx3fhSdRXhjP0H82iZOEKQSH0o2fVxwMagJmzaMLMmZSVheAGci1Lsb46
	xxo4VV6N6rhSMIq6pmPNLr6a5kLlrE3IYVk6HN6k1dLUIGaSXGnjpe7/9o2wG1psw6BdiGF1fD8
	yFgE1bQpQYunZue+5fYuJ+KqeeL1TvVKSCYF1ppL7nVK2/pcY/SMoJkvk4zPlS6Udl8OnkI4nYQ
	95Z0ZmnFkKG2pJ/FvWRtDOdHfmwTZsA8yWsQFKUf/Sh+NZ6EGrcgs1qnFbr5ULjjVlMhULtWowO
	mH3oZa1vSRs9GZ4dXROOd3dTGqGRBdp7X2qx/Vh792dyM9IgAI62CiauUQnFJNfuYUmsTpfMEQx
	kWj1oDqBwwPVD7sNsCnSParA/Q+sxbm1XY8EGrrITHkmXdjPnVGkq2gbD9WEsBzNjiFbyJeInef
	4vxd9WgOm3txvrQxk+L7nOIu9YmmlHZSBvGtrRrDwy3rhAd/q+8cknxRg==
X-Received: by 2002:a05:690e:4085:b0:67d:c638:4a0e with SMTP id
 956f58d0204a3-680a3e3212emr183354d50.2.1797369688497; Tue, 15 Dec 2026
 13:21:28 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 13:21:28 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 15 Dec 2026 13:21:21 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 15 Dec 2026 13:20:58 -0800
In-Reply-To: <179735520752.3136.7988930761694782830@kernel.org>
References: <20261211-ipv6-rthdr-bound-v4-1-fe0e0d233aff@certik.com> <179735520752.3136.7988930761694782830@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 15 Dec 2026 13:21:28 -0800
X-Gm-Features: Aa3M54o9pCF81QovAcrrfQQPRFpxxcwPFTKObgAk_3waYxDVWaLnIzckvnjsTKI
Message-ID: <CAFaZ9eresdPmsQR9GvQ8s1_-HwjAq1E-0x2jhZx3rhcoWu_PiQ@mail.gmail.com>
Subject: Re: [PATCH net v4] ipv6: bound routing header recursion
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, david.lebrun@uclouvain.be, 
	alex.aring@gmail.com, andrea.mayer@uniroma2.it, rostedt@goodmis.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 17:20:07 +0000, Sashiko AI review wrote:
> - [Medium] ipv6_rthdr_dst_input() in net/ipv6/exthdrs.c uses the shared
>   transmit recursion counter as an input-side budget.

Agreed on all three. v5 keeps a task-local routing header depth instead
of raising the transmit counter, checks the combined depth in
lwtunnel_input() too, and rewords the drop reason:

https://lore.kernel.org/r/20261215-ipv6-rthdr-bound-v5-1-aeec68f8d318@certik.com

pw-bot: cr

Best,
Dickson
