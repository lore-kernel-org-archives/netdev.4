Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796157521;
	b=a0ppDO6c9lMI8MLkGHzUTCLz1IarYZXQZ3Io3zu7igEtgXX1U87UFfGEzG0KLwmnGytJ
	 gXws1pL0X+yxi1V1TmpP0GuLQlbyB7IrYKtrZ2A+hJshvqtUDhVj3zBv+ebK55jjzH/+J
	 vVpXW9689FlNQzJnfJ7kE4yJ+785sipC2UW/MITjy+Zo+3qKcoetHUf99zIf98xzNcu8b
	 kyNAUqoqoIydg/PNnvwwUbucLIopsLk34TaWHYPIo/ZeLOoOUc3b6VQCTdnqb/euXpCy0
	 2dW/Jtjfta4SaXnliAZMXfbSa4jMWpZ5e+E+ByivF1zWhlTvjos4gjqkvLL1w4hc7Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=WbUX8/3ymy+wlIonT7WMHD2feMczOzS7IuhGzVq99qY=;
	b=OQ6i7Tfvwky2OHWpJ8Y4vdG+jFNFcgW+/WwjEdpeGPAPnrJh4qJYAYyRoagjDllY+Glo
	 6VHr0JOj/ddfhXW1KVqzKilpAvGOmrId0KudsZ0iym4YUpvJypZK2DJ7G/0Pf2YSG3m+0
	 +gKnnLdPQSiKC0+b86WIlxvSNrMhf1FozcN6zzhM5Vclv0R+Mkv1guEKR37F7TXJkPE4P
	 4H1Y/MgWwi5eigTuwEdUXGbdeSEwfkOFYIkmdW/fOppYeycRTfj8ZNvN3HfxQSAAi7ySR
	 0hM7lXEqB65Ai50XgJly9j4Ljd5BI+kgB58X6A/vOm2bXJMnPlpu7p4BUlBZ2BzKByg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=ZeOlfQHf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC15606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 20:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=ZeOlfQHf
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e04eda5aso91855077b3.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 12:38:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796157520; cv=none;
        d=google.com; s=arc-20260327;
        b=eCS7gQaKJcWmQETXvWmitQ4gZ+pPF8DwRMl3WiixhOT9ixH19UxHj/QjayFa+gn+5v
         AidjDYUW522UdeLN1CniRIXXYmL4IQNoF3VHHTXdngp/Saz2wYs39REI6kFWHekHCHXm
         kcuqLT+YrRXuo8OJ3/yZfqS79bQT5VYyD39PaLOEWtRt+XKiTDNLBSuw1LcufTlWNB+D
         vShKq8TXwBZtVC3G6Y2d+8R56Gk7AJcJBNUXZbOXjWBy0TBXvt2Hfl6v4U9cSYOxg5WL
         pwRDmvIHCdYNQemZNP7Eb6gkJghx+6J+veUxINwpxozPHbx3A74N7TdTJbqszmBnutgw
         lC6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=WbUX8/3ymy+wlIonT7WMHD2feMczOzS7IuhGzVq99qY=;
        fh=iItBB4lZBy7FFCtkWc3RLorAa4gszHOfO/+/bJNI4rI=;
        b=BWIb+Y3nuwZyiO/LRrrrLlHEWaZljVm6CcBHOmzxx5kq+Dbo+iMEJBaX2sUqbik8zn
         ACEbeDDmbfCOkN31E2vnbFfj/uifARfIS99jdmGZ1DBspUiURAzSGtrDvctm+EELVoKS
         3EAwaYGdx2GHU5pJ2S599zyw4ig6GBVjqvY4/fDtVcD1N6vmgWt4WfEEdIrvsBiBvZo8
         zJ5TP0g1hFN0f+pDbJKjSsUR1uiaymv975KQhbQzqLnOF4qHL53I6ROyhkmCixJYpU1+
         2ccn4Kqg4POsxi5a6HdiYRh5HZSETXTJBbBt+8KNyL1IZ1qf1iDDkFJADok+teU3w1V0
         vK5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796157520; x=1796762320; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WbUX8/3ymy+wlIonT7WMHD2feMczOzS7IuhGzVq99qY=;
        b=ZeOlfQHfVx/HleHrIow+t4CckQ9QgTgnv8MkMiiAyPSrf//tQjIfZIHqu/7Z5+Az0b
         mEnPYiUl1pzcE2Ell8dmC7bIL3AOHtsMRkcDYS7qoJczsmxiAbuAlfAMaR+mqIRhAAgv
         D33M2w0fPNUBSRrUbDALIQhjfBDCeidSoaqPY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157520; x=1796762320;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WbUX8/3ymy+wlIonT7WMHD2feMczOzS7IuhGzVq99qY=;
        b=tJ/dXM4trJzBp8dg+N05/Y3TpImMNBE1ibv2G2rLtPVtmivuRrkZFDT7t9dtQ3g7Jz
         bEtYnLuYjN/GuT1RyK1BLa9HMoBdRx1pJHV29fYgVg87BfvSQoe7JFqxZNzAzoitn/CL
         olMzrN7s5lt8yUcjOlfG7dwMyhk7DAWyAANGZV664mZ8xjcfrQTLjPyGLuaucfhPFF50
         VFeP2LV2KVl6qFhUjltjepsA6p40j4sw4HyecrnSN9o8+QakGgTnHxtCN1RJiPSmpCJA
         zkXb+0dzUzUm209VRf1vouCyjmuhUQlKxrQCNT2mA73MCEkpeE7xQkORYuwaUpIPKT/z
         CA5g==
X-Gm-Message-State: APuU4Z/b1rI9ITp+cmpLXjgLnjFGHg3IUOk0gfTqFXa2RhtvHd6f3a4e
	/M+mRctNTgFQscGvtmgLCXPy5hk3sk5vNaZsKNwUApxYafdIVgtNn4L/1KG2YbuJq2SsLUHqngd
	qcqgLMg8uZw3gC6Q4lx0LzCgrdbY6mPEj7BkvKa0LsA==
X-Gm-Gg: AZFdTZcVX1ePL7x77X3AD01uq4meP210uxFWSaa2wQm+TCjSEuW8if3pAbAWg2Yls/C
	a6NXYq80w4sLVYpoYct6m+fnpBhMSqLVIDbAvGEhk0Q0kpdxPMHwiMt98gHATHrTBhOF0q2FimW
	5efndpqdlM8A1CaCXw67ELECBJfwu9f+FABQM9TnftpL53/JLvD5lihJMEmdy9YACu36Bl7lTqk
	UnnqoD71ZSCxlw/tuf17HMDwKzxEfKKZWtq0+i9kYX1/Y1M3+IkBi4LkZsybFbiEb6xXPdafc7I
	ac2/EnHXRd8Jt1xTwYoA2doE+OKIggWXPoF7RqCmlEFvKwl/g2YJ/2ZdZormwP0HRJyhavAwX3Q
	JyI0GqUgqvotn1QjgGjDx15elEeUqiGOvbNYZH8TdJEMH8HAwNK9O7ItCCzQnU37o4E93f0bdZy
	EgtArMid10o2OoP/v+FM3RV38KGflDhmIV4XAl7GrpbXbp2BTx4MaBmnQE6AfLcQBn9/GZaW7e6
	t9ZNMKQCFwTjMLOdqQCavyT6sdlFBJjVmAoILw=
X-Received: by 2002:a05:690e:4845:b0:67d:b8a9:2574 with SMTP id
 956f58d0204a3-67df43f5f55mr12849557d50.20.1796157519819; Tue, 01 Dec 2026
 12:38:39 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 20:38:39 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <aw1icK1OSpeezog9@krikkit>
References: <20261127-ktls-recwait-v1-1-81155599e61e@certik.com> <aw1icK1OSpeezog9@krikkit>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 1 Dec 2026 20:38:39 +0000
X-Gm-Features: Aa3M54pTiDUOpaYh9pK5HChfyT3QpmQkrnnudlsiK7NJb-CuE3PU9jEKxTE8GLI
Message-ID: <CAFaZ9eqqODf-9zyB7wkUGyp7_dhPUMX6G-Z7mR=oUOdcfWzD8g@mail.gmail.com>
Subject: Re: [PATCH net] tls: avoid recursion in tls_rx_rec_wait()
To: Sabrina Dubroca <sd@queasysnail.net>
Cc: netdev@vger.kernel.org, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Kicinski <kuba@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 11:48:00 +0000, Sabrina Dubroca wrote:
> I don't think you need to bother security@kernel.org since you sent
> this publicly. Dropped the cc.

Sorry, v2 still had security@kernel.org on Cc. My mistake, I'll leave
it off from here on.

v2 reorders the declarations and reworks the compiler explanation:
https://lore.kernel.org/netdev/20261201-ktls-recwait-v2-1-12d374acc0ae@certik.com/

Thanks,
Dickson


On Mon, 30 Nov 2026 12:48:00 +0100, Sabrina Dubroca <sd@queasysnail.net> wrote:
> I don't think you need to bother security@kernel.org since you sent
> this publicly. Dropped the cc.
>
> 2026-11-27, 14:01:16 +0000, Dickson Wu via B4 Relay wrote:
> > From: Dickson Wu <dickson.wu@certik.com>
> >
> > When a ready record disappears from the TCP receive queue while the
> > socket lock is released, tls_strp_msg_load() returns false and
> > tls_rx_rec_wait() retries by calling itself.
> >
> > The self-call was expected to become a loop, but the wait entry is
> > address-taken and live across the call, so the compiler keeps a real
>
> I'm not clear on what "address-taken" means and why it makes a
> difference to the compiler in deciding tail call vs real call.
> (not sure yet if it's worth adding to the commit message)
>
> > call. GCC 13.3 and Clang 18.1 both do this on x86_64 defconfig and on a
>
> In https://lore.kernel.org/netdev/20250812062825.391c030c@kernel.org/
> Jakub said "both clang and gcc get it right", I wonder what
> changed. Or is it just old versions being a bit dumb?
>
> > distro config, with and without KASAN, costing 128 to 288 bytes of
> > stack per retry. A local user can keep draining the queue with
> > TCP_ZEROCOPY_RECEIVE while a reader waits and overflow the kernel
>
> Or we should disallow this for all ULPs? I think they're all going to
> get confused by their data being stolen.
>
>
> [...]
> > diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> > index 226e0f176fdc..363aae36ac69 100644
> > --- a/net/tls/tls_sw.c
> > +++ b/net/tls/tls_sw.c
> > @@ -1104,9 +1104,11 @@ tls_rx_rec_wait(struct sock *sk, bool nonblock, bool released, bool has_copied)
> >  	struct tls_context *tls_ctx = tls_get_ctx(sk);
> >  	struct tls_sw_context_rx *ctx = tls_sw_ctx_rx(tls_ctx);
> >  	DEFINE_WAIT_FUNC(wait, woken_wake_function);
> > -	int ret = 0;
> > +	int ret;
> >  	long timeo;
>
> nit: reverse xmas tree
> https://docs.kernel.org/process/maintainer-netdev.html
>
> >
> > +retry:
> > +	ret = 0;
> >  	/* a rekey is pending, let userspace deal with it */
> >  	if (unlikely(ctx->key_update_pending))
> >  		return -EKEYEXPIRED;
>
> --
> Sabrina
