Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796889426;
	b=jDimI23GczWmilRMU+VruZH7AZQ7dfu4HAadHaviUsDknQy6i3V2/ela8vnkQaNBK2vn
	 f1WrxwGO9AQt94H96j/Gvy9StoR67yvtgwo1UoKwhPQFabbZYtpzNG11K48sdQO1YugNC
	 CuiJgDLUvrAG4s8WjekMA0MlZs9vYgNbANgBK4qQ49wzIfd8Lp2VlzqvAdOEmUvc+GmAk
	 eyK9U3VvHn8hJ3zNtrXomtMM1T7ioitg8DJZNanZjehuaLQvSUPv6NuMDETMppCP3N6O2
	 uVjSs47YurqEnO135lgivE93ZmfrexTfC9uZE/m6mksqnp7wI4AwhiFWdX/FstJ0kLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:Cc:Content-Type;
	bh=hJjQcpj2tWVQUTbvJbkjHZX8QStAT1gNuVNTrFfoAgI=;
	b=koIas91VNExsLzYqx8NPZvmUnAX7ys2JPReR5idzSEjswLgp6UZ2iKeY889Z2HnvnPMZ
	 TIy/Hdn1cvFgc17fIli+wmg2p7PJXze/Si3AYQIUlL7mdcDgp4kyH2aVQVR9Pw8eRKSYI
	 WjQ5Sw3JdJ03Oxl1KnqOEkIWrAC9rmV/bJ/lpZLsY1vNdRG1AcHwoz1tRae4ATi8Jopd8
	 IfmSsyXwa4zEdmWesu6amqD/bX+8c/27PO1FHVY4TF/Q7MQEfDYpemy+G0uAWYVFfpF8z
	 8b5ILnRlGdJ1M+LqBVZR9B4lirIvk5W6L5FHcvVlX14nfHqaV6zZt7bkJDMVWh+FoFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=OLYqK4Ay;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0448A606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0448A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=OLYqK4Ay
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5f67966adso2979107b3.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 23:57:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796889425; cv=none;
        d=google.com; s=arc-20260327;
        b=RpIT9SE/k0plOVjCtegwzxWnhX7/rcT2vnb2b9efw/VI4SBZt4NJu77OmkV3rYykkF
         p+Jqqxd0mfxkL962EK/ggiOOgptFhMMqaAzIYS3BEedroRpvlV2G0FzLMRqiAib+CH7d
         hUMVpK/gwMrN/f921tu1Gb0Suz39JNJsNqhL/a1EczfbABFzOuLQdOw29nN3JFXmtShY
         6LvNfu0D4YmSJdJj57DelidIUa6fxQu6UORmJNhCq5vh1bD4ylZkc3xLrNxX+O8eFNKk
         0nDfXfnq+qrQ5oI5WqKP8T22REpXyz3mpMd4CnAA9bR9Bi2N48y0wAuhkZRRJMsxR4SL
         MNRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:subject:message-id:date:from:references:in-reply-to:mime-version
         :dkim-signature;
        bh=hJjQcpj2tWVQUTbvJbkjHZX8QStAT1gNuVNTrFfoAgI=;
        fh=bdMgtKi2kmrSV7QkrMtSOjEfF+65QKW/rYyGC0TFt9k=;
        b=Xr9fmzueOE3I35bu4V3vEBnSHThiA+vrsws7GMukt4mShwdMEn3LxaNnbmKGtfCSDT
         Aa4jI9lp2mZPOgSfMsxzpKgbaWlFPPVZy8oqH0kjL4zWd97RAhTrmAAuKTjarKae4jqt
         p5d+eU2vthjuIKCKLoRD4kSIvvTS0xEdCF9E+BCI8llsa5fjFFn2gs6x1VMEwmNHdunJ
         O69hr90Gu83nRzNWNcEUX2F5OjSGmBYUBc1nbHhPaja8cVtgFtByNgpS7je4U4xMsasG
         cFOji2FUCxS6esrM7MKugeW+U5PDd5TyULYhnHTjS+VVlK4EbUTA3CWeorfXqo2KVZME
         1oiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796889425; x=1797494225; darn=vger.kernel.org;
        h=content-type:cc:subject:message-id:date:from:references:in-reply-to
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJjQcpj2tWVQUTbvJbkjHZX8QStAT1gNuVNTrFfoAgI=;
        b=OLYqK4Ayk6pI+hv6UCamWum7zeAUm2Pbm+uyKPMAMCwSR3O98hlw3hQJPpgg8PEUBn
         ydercef762RC6ZuZ4Gq11LJdAoxI107HyDBlU3kiKY3/6Q06/KORJPHYdI/MSkDLAsnX
         6ZEKGXR5OGq7LHNnxHi9PyX1qlrxpc90q98aQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889425; x=1797494225;
        h=content-type:cc:subject:message-id:date:from:references:in-reply-to
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJjQcpj2tWVQUTbvJbkjHZX8QStAT1gNuVNTrFfoAgI=;
        b=NEknPMt0a7V3AWjpvgExSOLNSO9mnQ+CgsCTRNwYJrfgCllArsjetNA74bsLxHsCzV
         iN7M2oFnHQ6PJMuT0bQQNPghogBqwPlXEJZyu6antOGmAA7pWAdISpbSgXbJPNpScW2s
         m9QGzA6FM7BfBDmy3ja20RXGoNIOXHFOl+A2zjm+5CIfSqolwJvw5lQ20l5CRlrG7nJE
         Sw4UEFNiQZnrOJ6bTv/10eGzpYd6MLw923zWOJq/msxI0rGkM5JPlLqzIWi+hEHCKDCY
         bHhaTH0rTG4THfqvdvR7t5QA92BMsc7WKfrhGUshrcwpnNu61Z7DBcahy8LXFLQUL02y
         WJsw==
X-Gm-Message-State: APuU4Z/a/fxbPJhqYoyUnAtYgaaxKbbvd3Fa1EB/NlFPiajFtGNM58QE
	aFgUhgswcsOGry4AMsFQTGsSfNoDqXlZC4fCjRame1FJxlTgHIHCyaBGv0uLWzNOG669QwHQg7s
	cZYTsNk0huYKYVpn55EjMj2/L8ydqdy/+E661LaBvNt7j7m2xHEEOL4I=
X-Gm-Gg: AZFdTZdADUDXd3knGkj950FktL2MdATAGheVSHD/YqkA7zprUmFjfn1Jd0mYk5DsQ0g
	Owk/tcKmkjwrq25Gxr0a78N7tacWssC630fzDnf4+nevzgKhouqx47UHkNxnybtJd5HhTY9jK6/
	MlwwBwkob1GETzNrxvEHLDSIOkh9PbCFclgLGRYBPV1N/JjxBXpDv41gmgivk0nj0FnKoH6vdp8
	fgA/zeHkhTDLjaQQNIlwITtPJ9wyCDZc9fpdm/gCVyb13p55FQBJp+Y1sTwq5BaxYx4t3TsLdgf
	Gb5zRb+NKOfE6KwkIdiNp7CVYWd+3J21pMiwnwS09rxhbeizFgPKuW7LAIa75pHSY01iZQls+Ny
	qACYNaxeslPnmjyp9e3oC9tKLEUfv7XDVEib2BKG9PHl7i6U3IhzJzvcueyXcv6fKf5b16o/NH8
	WDyhuz7I4TbCiVL0eFrb8weQ5OBkKWFm78UYE81XsELX9TZVbXk5toKI/SK+pDta0T3cyo9SvK7
	iftDMDM2ozv2u92v6ytVxNY6AYXiVbkVDSg
X-Received: by 2002:a05:690c:698b:b0:8b3:2a74:e0c9 with SMTP id
 00721157ae682-8b735b8a047mt26452117b3.63.1796889424864; Wed, 09 Dec 2026
 23:57:04 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 23:57:04 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 23:56:49 -0800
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
 Wed, 9 Dec 2026 23:56:29 -0800
In-Reply-To: <20261209042134.70225e5685275bb0c6ecef59@uniroma2.it>
References: <20261205-ipv6-srh-vrf2-v1-1-422e7756101c@certik.com> <20261209042134.70225e5685275bb0c6ecef59@uniroma2.it>
From: Dickson Wu <dickson.wu@certik.com>
Date: Wed, 9 Dec 2026 23:57:04 -0800
X-Gm-Features: Aa3M54rjvtseQmrKHJdsShud4_1WclXvBzzBQyAGuNfFkf41rbeBeeYnPF1FsEg
Message-ID: <CAFaZ9eozmBFGRKhhJPKFx=tFTSnQiUNVNwQiJE8hfF71Ss+Lrw@mail.gmail.com>
Subject: Re: [PATCH net] ipv6: avoid recursive routing header processing for
 VRF-local routes
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, david.lebrun@uclouvain.be, 
	alex.aring@gmail.com, Gabriel Goller <g.goller@proxmox.com>, 
	Stefano Salsano <stefano.salsano@uniroma2.it>, Andrea Mayer <andrea@common-net.org>, 
	Andrea Mayer <andrea.mayer@uniroma2.it>
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 03:21:34 +0000, Andrea Mayer wrote:
> thanks for the patch. I could reproduce the recursion here, and with
> the patch applied I no longer see it in my tests.

Thanks for reproducing it and testing the patch!

> I think it would be worth considering a fix for the recursion that
> keeps the current LOCAL_IN behavior in a VRF. If the change is wanted,
> it might be better as a separate patch, maybe for net-next, rather
> than as a side effect of the fix, since it is visible to user space.
> What do you think?

Agreed. v2 keeps dst_input() for VRF-local segments, so LOCAL_IN still
sees each one, and bounds the nested re-entry instead:
https://lore.kernel.org/r/20261209-ipv6-srh-vrf-v2b-v2-1-c3d7de0a71a5@certik.com

> P.S. My RPL series [1] changes the same Hop Limit block of
> ipv6_rpl_srh_rcv(). It conflicts with your patch there.

v2 no longer touches that block. The note below the --- in v2 says
where the new call goes if your series lands first.

Best,
Dickson
