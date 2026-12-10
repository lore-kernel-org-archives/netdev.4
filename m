Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796939174;
	b=Id9S31tL4qymoK89wYOVVO+uavz55IfK81LD0lL+9ic/SjwdMwWGdFrkt3/3QQaEb1AM
	 Tgx4umN+NkT4PR596SESK5Dzt8JcfKlnPKBcxNMqMJgm6mfRgpCQmvuys2iKTShh/QJbc
	 lQ8i8QcugPHd2wfziPD+bE4XLVXkb0lJBOgF7zBsEuyUJoIQkWOvXjSrdE6nojAtchrUp
	 pGwkO9cyXu6TCRH9iramQf8GLMCcv6e2F7Mymd4mHppwE3wIMSjDfaBQO7CDrJi8IFxqR
	 uT1ngKnTS12Byhb+QnYjt4wQmFbrSu+m7462+2ocZ6k0IQ8E/fltB+53TKGVwsg9nzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+NCQHwgIso8yckQKZIGWEid/w+e//FGljv55Yw2zZFA=;
	b=vbmH60jds/+c8W777MG8TRa8XeBE9TePVeCefdIG8n67sXU/NwlHEaRhGUYJJmTy2dhn
	 opJMC2FIoGSeL9h3nXv6fE1wcYVr5rUU97nyM1b6+ejcth6lh66M7Owe3uVobdOvUWXwa
	 fQUSaql5QCGit0hENIq+0rBQlV4GdcJLr0MiIM5SoHhrE5oVl9qLHgTNfCYpkSAv4+r5n
	 m3gUqFTLQADYYlN2OZF2/p8Ylt95SdqovYhDDtkUcQ64VtJj386zIqO/+MvqazaL9nyNn
	 88PDGll2KkyNJ8iJIoDP6jeZ554gXrZ2zj1LD+F29/Qz4uoY3U8BZ/K9M0AdW0Rj+lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QbxFYoxR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C65606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QbxFYoxR
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so1357a12.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:46:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796939172; cv=none;
        d=google.com; s=arc-20260327;
        b=GbXXTlg9gVSYZfiCWZ9v3d4Dw++qTQvlbRjjXFohagL2OI1mmBPkvZDFpTcJx3Iten
         Tv+KP4quQyUwvEQHHTs5Y/EOIgBWmAUdtJAMuvTIKHlgBDallSdpbVM8uPC6lbuhommY
         dexF+AtZDi80BRSFXKXwj662BqmF4Yo8PxyorZHZGcnqe3AS1VjWtIongjRJJZW8YGWg
         ENgx7GKOcF/qUq+FeScph+4dJcKyxm8yhNllXkmLvMkhJ2V7kbjnX/etBVfnBnhgjAGW
         qYaewL/5l1keT2yjeysmrC0ZUmnRzpDS71mMsmhNKUM6P36mAoGLvMVwfNMuWKabBnba
         Nwnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+NCQHwgIso8yckQKZIGWEid/w+e//FGljv55Yw2zZFA=;
        fh=yqVi9GUtaTcGCZz+72b9fe1kPTudDGo3FUeShjFBFjo=;
        b=IlrAzlGfL+8a4t90MQy1BbmW5tNg1HZeLuYUwG1cTbYphZ5Uyks51XMTmFPCcscjAh
         ZfvtgCR9Zl4lqhXnXNTg88WN2u+8siEG7O8RiJQfiCRhHbG3MqFrllrbNRgHY865Yi3Q
         ZaQx+heuiJgtRISuCdXpnTtZKdkj28gbzgI6L/+kxETSPxdSShJ+W4we6u/rudtdhRAD
         KJW8AHwGw25SjUHWhmI0fftopGq0SJpVnn1//lUSgf44AKFhOCAFOq6mALGP+CcGmz+l
         fRYBT9LH7ectmEBoCVw76ZkfepfcIEuHfCInSSw64DOq/k62CfqylM9AUieIqTq2b6MR
         gfsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939172; x=1797543972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+NCQHwgIso8yckQKZIGWEid/w+e//FGljv55Yw2zZFA=;
        b=QbxFYoxRqPdRDEVzx3GzG+DU5Gkhrs0Px1Y/KC79MKo0j0U8arJs9wJ90MMfBR3gIp
         Nh7ICtM/W7VJkcR4Fynt/mYNvWDasqIcJkiVztD+jlMKGXlt3powrcenfdMarFcjHL8u
         KEYnsX9QA5qcNrBw1hDHDx43/lvgp2mKaE4j4EQjmDHk2pU3FsTjLy/Wz1/BIhMignb5
         S28v8vkybELAQUo96TdJ21Da58hzplvnokuv0tBvXDNa1OdWt/U2ETjnJ8xdiYgYri4/
         4uO3LV/E3tKOjYUAR1MHaRALfdeFXrgzNTnx5+BxYUAbw7HDwl8NRc+bhLg5CbNSusGN
         eWNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939172; x=1797543972;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NCQHwgIso8yckQKZIGWEid/w+e//FGljv55Yw2zZFA=;
        b=25eDsWFxllV0V529Kr+41ppUlIwLd3//2hTJh37aakbmiWONlm5gOhAYDfeeNumzRU
         Np7UKKFmACR4k8ldI3Fc7UvK3RY4SCK8TjY20OXegcrG/Fnkk0Z7e6JylhKwJC9aN6q+
         hMcZ0/JmPixvv9H784fblM55yRukUXHVLYEL+Ouqp908QcSGfEyOEEbh+DnU1v2cmTNZ
         TmRXKEvd6/wwguTv5UdG6VA99B2vlPWXZkUlVOeA8xhOV7+QR4e8Y3BD5hvbNUbMq5lf
         4PCIkL6qmtqwXINt9k/GvwLs8LDI74FEZcmkQWnYtGmMyfGE2ShYJfIrBk0MeuKq0Cog
         QtPg==
X-Forwarded-Encrypted: i=1; AL+hErFW0BAkhn8wsLn8MUsnJYfKgrRUinsFDYdvDyjsiSWe96d7GCOn/2ZVf8x7m0Vxm74si64N1UI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMI4bIhJ8+4kD+2LsIYR3H0EGJZL1am8WniHDw6SHkpYw4Hnxn
	vpZgLf3eEEsrOE2/seqT0DnfrjnfeTvHSpHm5HH6ZTNGTHDAm7TzJ+/6wubyQXWktL/VwRI7pU0
	aQO/YBagjEkp1dgpvmqio/Vfg91xNtlGMRIftlkZs
X-Gm-Gg: AZFdTZdyTQYdgKlgqyirjtcYoQGC+cZDOLwMm0ReupnsaV+fJJ+2obg9JNpGnxNqi3S
	DpE192GgTZMHInslhYXaNl3/Z0JbccTbzAkHGCYclWFPqsn0ZhaWVyCMb3ASELofwPJ9VlsABYK
	5May4IUv6PcG9HD072zksMxpzRNZES9RKc11LWh6S53iGRA+EwRVeLeu9HQO+neoTi6DkjuY3wI
	xnvdGRCn31k7Vc8oXCK4JGmdUQeVIsQEwXgpp3zIYA2tT6xDm+/Btt5k3yswKeqZVdaNNOUAfI7
	QANTtHZ/6wneu3zg3y/bHf7l/HcRSqbxGzl7xjfNGFw64zjgD68WnSw+Hk3QEC4I39dPealDEcp
	mP+FhHfNg6+Rl4Ebywq/13XSyVwCE1jn2ZlQZKCW26a75OHOTlBXh3qmH7y/p12UPecjsx1Q4QX
	t9aID+dl6Q0P2zVb0L0qbsuIJHAX0UuBovPz3njrMX3QF41x75IU319clC4K/RrnoiQfBguwRwZ
	yCX9YNF7Kd7APcZrco=
X-Received: by 2002:aa7:d0d5:0:b0:6bc:c258:eab3 with SMTP id
 4fb4d7f45d1cf-6c013ad4c7emr73013a12.29.1796939169027; Thu, 10 Dec 2026
 13:46:09 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208205520.309882-1-dimitri.daskalakis1@gmail.com> <20261208205520.309882-2-dimitri.daskalakis1@gmail.com>
In-Reply-To: <20261208205520.309882-2-dimitri.daskalakis1@gmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:45:56 -0800
X-Gm-Features: Aa3M54p54cmKqov6-TZtIod5KGNF5c3eaYCj49oY2IhyKXPd10-cKj-MlVqBIMs
Message-ID: <CAHS8izOoCB43Kt07fxzN45r3wKBQm0=BX7D9WrVEJ_9WNFSJ=A@mail.gmail.com>
Subject: Re: [PATCH net RESEND 1/4] eth: fbnic: restart queues in place when
 fbnic_queue_stop() fails
To: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, netdev@vger.kernel.org, 
	Alexander Duyck <alexanderduyck@fb.com>, Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Dimitri Daskalakis <daskald@meta.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:55=E2=80=AFPM Dimitri Daskalakis
<dimitri.daskalakis1@gmail.com> wrote:
>
> From: Dimitri Daskalakis <daskald@meta.com>
>
> If the idle wait in fbnic_queue_stop() times out, the vector is
> restarted, which resets head/tail to 0. NAPI then re-walks stale
> completions and dereferences Tx buffers that were already freed.
>
> We could flush the rings before restarting, but that risks in-flight DMA
> and completions landing in rings if the HW truly does not stop.
>
> Instead, set the enable bits back without resetting anything, so the HW
> resumes from where it stopped.
>
> This bug was found by AI and reproduced on HW.
>
> This is not something we expect to hit in production, but we injected
> idle failures with a test patch to verify the behavior if it ever
> happened. Devmem was bound to rxq 5 under traffic, with a strict IOMMU:
>   HW is idled, but waiting for queues to idle fails:
>     before: BUG: kernel NULL pointer dereference, address: 00000000000000=
2e
>             RIP: 0010:fbnic_clean_twq0+0xa8/0x290
>     after:  bind fails with ETIMEDOUT, rxq 5 keeps receiving (5/5)
>   HW never stops (rings left enabled, and wait skipped):
>     flush:  AMD-Vi: Event logged [IO_PAGE_FAULT ... flags=3D0x0020] (4/4)
>     after:  no IOMMU faults, rxq 5 keeps receiving (10/10)
> 25/25 injected runs clean after, across Rx and Tx traffic and
> non-combined channels.
>
> Fixes: da43127a8edc ("eth: fbnic: support queue ops / zero-copy Rx")
> Reviewed-by: Simon Horman <horms@kernel.org>
> Signed-off-by: Dimitri Daskalakis <daskald@meta.com>

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
