Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797305608;
	b=yzGllBVxLobhscP1vmjzqwOY6d5CI2K8WEZ77NghceX+3cw2jzC+pA3Yz9/VEOCiDTTR
	 UcVTPdcVmhk0LJKSrqAMEc5yk4zXdo05pW6KoayVBc67iEbQ4HuIwK5AQ9Rlom15J601t
	 Nxif6hEmPl8NXdVrsBjencXe9r9ebGl5Ru+LokNA4XL1Kpv3LG0tQ8DrwFroPFLfpjaia
	 iG4eC5J9nCESQIzoiNMq1MoJCSmkIl0ftFmVOLiP2MOfnkFCgOXYh0Ht0/yLoeu6z3Zf9
	 Sv8nvyAS6kuXWYO42nKsvtnD5MMvU7KKxTJ55lD9pVO/o6Vat5FFxWAERyFrjmx5Ubg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=2ZOsoz+JpS0osQQ5MAJ/QftPOkreTEsm/RUpEhYTK4U=;
	b=q6aLbhHYg7Ho6l188JF6ZlABxPEVdPQ7l1OkIs7Mbh1UR5iJX67Ij4FsgOvJyT498tuC
	 VSzU3ZQyKmdQB+4UsIX9X5A9GgC3tL1EqKCPLBDJXCHWgiQw9S8Fl3xrvkObRWZU8EOXH
	 mRXt4vYUcCGvDDAb756okMr8l+9iIGkxPXD3yveBfqi2hpsFu1Tg7Sfo85ubGsTaaLjcY
	 pLGkwcLiRPO1pOja6Qx7YNG4kmqEV06ZQrmtxvgyos8m3Ct4AF6tjfCLGyPD7J9QBY+Zl
	 bZ22AIAT9T34Jeok8pTdPqhCkLiXgX9YPr8APiEQNT2aau2OaN9BFkr422VLRiBCh4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=Js6o9FHl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1ADE606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1ADE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=Js6o9FHl
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso3131977b3.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 19:33:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797305607; cv=none;
        d=google.com; s=arc-20260327;
        b=WogIvD5D/w/YEcJ7sE9mV+Uy8xCjQtvIRarwj7CwvI8xALEx1xa1+y3zwxUDYQFjfk
         ZKyzykXdFHMY5VBYSuL+T0dW+X0FhG7XFqsIF6FEUODs6ESRrceM1TPR4YGsNFTtmtiN
         3gq4O2b9m4TH0/fOVIomWGFGt1uHP+vepeo3cn6nQvKNaDUggOUVBtvEtC/1jgo0lgxa
         bXXe8yIz8UMnIKYME/p0jqyY6CnWt03rA0OSXxC0lJMDbkCjbejOC34l9nBtJP89LRz5
         GV3S53tvZ/2UhZ9MUwRh/TXt0kb0fOprakCkdsN8Ju2AtE9s3dewFw8rrppBrZxuebVv
         Xr9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=2ZOsoz+JpS0osQQ5MAJ/QftPOkreTEsm/RUpEhYTK4U=;
        fh=pb2yFavkvCdN70tId4DgQvybBGxHgbVu+FqW4jOCOv0=;
        b=D6GXdo78RYR/AeqtYHU605QymLBbwHwVxVpKRG8oyKyw2HXNHqJTvdHTCn3iJsm/to
         JCsmDam7zLqcAfLZTxz5o0h4pha+lJG3alQCRamkJjVtCwF6oQ9aq0vX4u2RbiNrKn/v
         D+UT8oxFhEXeo8vICMDrXLZNTY5AdOZtugDVIcSEXWTZrhAsYjcFQxEL1ptNuT1+yuoj
         glUL2XUqAreSJn8ced+3Bko6pd/9TLzw0fPCVOLXcAWJWrCuTOhetAZxWw1qvMWuWMOJ
         dp4dh1VFuBXackn+0DmSbtp7Ip5FTnifHLeKKcox0gcYD9K7c4PFpycjap3kBr4SPM7+
         O4aQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797305607; x=1797910407; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2ZOsoz+JpS0osQQ5MAJ/QftPOkreTEsm/RUpEhYTK4U=;
        b=Js6o9FHl2P/IXFeXHyygrc9u+wq6foEhaqZ4EzM6gK/6Jam528u7Q6/4MPwB4aB6ro
         IRhGOG/6A9vgqd6GzIBt/ysTRFYlKuk3+9G3RjOoyhxiW++VC8x50SjA1pRQuqKtXUSF
         b0jxlYAx5OuslsF4itw9ZRuleKF9GF2jh2lzE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305607; x=1797910407;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2ZOsoz+JpS0osQQ5MAJ/QftPOkreTEsm/RUpEhYTK4U=;
        b=1WvemNJeHy1E8fCMdqAzKb7+F5YAunqoofzSUotlOug9dj5c3KXMMy3eO0EqE7qEew
         f4S2Yr2DyNA8+Nquo6TQL70QiQIS8rW4StKFjtMEW9hPDRrT5JDWcrhW6E8Uw9p1XXln
         DtJALGitJdd7SgwVwzlRroN3G2pTfgnnLvt0EzXu6BcmjtZhqxtzk3JR/GGo3ldIl3I0
         NGxTI6yrsi6bq1OvD0lOkYRBVm4f9fSMPl/sXerhGw1ajFI+bBJW/d2BtaHWWPM9FscR
         cis8U03m3yFKLuyQtR6KrjR7PtSmt7B9kQsc/c0rVED55iHZwf68bCZt/1IA8tN0jnCT
         ZxZw==
X-Forwarded-Encrypted: i=1; AL+hErHQhJGquh3JHgR7xtBQLlZqrjHIe8Ay9Hx0B8yEAJyPBjzo/3gySLxn2JD1vK+kn6vkKzZcG+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8tUUgePPbhokCSPseXb3qsPO7I81RNdGTh2hPD1n1O5jKNfBm
	aPl8e6ceWYwL1JhGFfQGY3m5s/rB5XRew1xTclBGfjIwTaeAp++4uXJu2QqstoBsXPKkmry3bYQ
	lB4lkDOfjFkU+xaU3ZVkpN6to+P6rrac0IaLItNRsmw==
X-Gm-Gg: AZFdTZdg0cyfv+8TLdRLzuFq7nD6u4LePCkkoaMoaQtah+bHtRtzpRlFD3jMq7alJrp
	H+5Co0UEGk8f5hBi1ho5udW9LvhpwYAGyQmy3HNFvdIvh/1y5SA2la291Nq36lb1vuBQgf139MT
	/LmPyEebwbhHsHQtNS32Rn5140w5vyXWvTXB0xIz78P7IGPKeKaCobQmAqx4dr3+jH9imT6fhA4
	D/zTNwtvo8gfZC+3Gm4ypUOxD487/UVTKFm9iFeNm49Oh5laG31HXhXaYLGZQRbgM15UIo0Xwug
	7n451D1Jj70U/ouRrxeIrADZuts23NuhITn3PnpNQNH6MrUJraymxykMCsosmR0WdEMZU7HFKGr
	WOt48Z4NICwq+ojQngDAvpXesBpUBiA1GEz7nFcpohSJT2rxIHAHwKqqrPzXNsamwJ4UBkciNBP
	zGusQUtrtmIsrD/rikVnRUgRGcTu9xWakCICiVDd1XiGXBXNngBtTqgM0RcOBG6cEcBSbrlDsKC
	RVaUHkNWQ4hKmSGGzCN7jn+N1rX4LBH8Rmo
X-Received: by 2002:a05:690c:103:b0:8b5:6a83:5e09 with SMTP id
 00721157ae682-8b7a5503ff0mr5061697b3.51.1797305606873; Mon, 14 Dec 2026
 19:33:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 19:33:26 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 19:33:19 -0800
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
 Mon, 14 Dec 2026 19:32:54 -0800
In-Reply-To: <CAAVpQUCOxsSQNjsBVkK9LfeyRavNPSVvAdGv2DfTHoi_c1bxtw@mail.gmail.com>
References: <20261211-tls-rxlist-rmem-v5-1-eae844a31dff@certik.com>
 <c430ccf4-f8e5-4994-a49d-4536b8b5384c@kernel.org> <CAAVpQUCOxsSQNjsBVkK9LfeyRavNPSVvAdGv2DfTHoi_c1bxtw@mail.gmail.com>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 14 Dec 2026 19:33:26 -0800
X-Gm-Features: Aa3M54p9jKfGi3iJf8vR6cDihy2xmmu842z6DOQswATf-Ogoq99expKwfSoz_5w
Message-ID: <CAFaZ9eotTtL=eKRdohsWT7HMjjcUaOzf-FKth1R3QHtB5SbC2g@mail.gmail.com>
Subject: Re: [PATCH net v5] tls: charge decrypted records held on rx_list to
 the socket
To: kuniyu@google.com
Cc: Matthieu Baerts <matttbe@kernel.org>, netdev@vger.kernel.org, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Sabrina Dubroca <sd@queasysnail.net>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, Vakul Garg <vakul.garg@nxp.com>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 11:47, Kuniyuki Iwashima wrote:
> On Mon, Dec 14, 2026 at 1:54 AM Matthieu Baerts wrote:
> > It looks like the new peek_window_update test is a borderline timing
> > check: 250ms wait hit exactly the 250ms limit.
> >
> > Can you fix that please?

Thanks Matt. v6 waits for a fresh zero-window probe reply and then
polls up to 500 ms for an open window or new ACKed data. It passed
50/50 normal and 50/50 CPU-contended runs on a debug UML kernel:

https://lore.kernel.org/r/20261215-tls-peek-rmem-v6-1-7fa5151a02c1@certik.com

> Also please do not CC security@ for a public patch.

Sorry about that, v6 drops it.

Thanks,
Dickson
