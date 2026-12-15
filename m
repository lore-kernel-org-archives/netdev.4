Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358335;
	b=tGE/N4S9UaHpt290fgnwApwIEq1SiRJ0nq80XN52j7fxs8+xYz9mqjpUdQjvdC/GVmzd
	 yGPVRz3RyADynHmlbSEjBJsU3AEAAolV9VEZlu+0IoCE0dabDqSHixCYQeb12BKPuryIm
	 FPxPgYcsnd0kUqxqALpK8wsjL1ZZx/dGADyqtaEezqV2SKuy/+FRCK5GPYfg+C7FJxFzF
	 KGHUxlo/qsNr8370uKwmwDlpPTWA8uZHE8FLBPdOQJIGbCYQZeCVoj4XIJkVnp9pMbSnu
	 hjg90sM01EdA2oE4FDC0GPrAzM1W38nhTjaJCL0k+sVuhNBGPKgzhtfVIqGXbFVfDsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gvyce8BNIIk/qTen279LHNsmh99VZ5UClVvdnWAqeUI=;
	b=WhnhdQh/IQd0+3Pz3h4lqW6EdBCXGDWG85vLs+p6DHfaiI7eHYe5z2TQ/OtwFLnqAKIi
	 57fEVXvq+5IV2tyNa4ynRdxo34hmpK4otpF4nTqOUI5y/kcL3kYOY4vaYB9HJWdqllMaR
	 YQAaggOSEGc5oTc87y+2J0zzAttH5HtFd1fJhS/Wx6Rx+26colCmSVIhjox5rEhjpW0RD
	 vbyy3LnAG4zUnoYrl5D2FXVLri+bU20PqyhDOMO0GcN3OmJ+81EAmhbLw2H7g+eNESAbk
	 saZDZTNBzpErgAWEZqimN7gtEL4HooDPbCZ/LG6GolMS+w4M7XBA8QKO+weabPEhmYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b="a001/8Vx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0EE606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=a001/8Vx
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f03983bc4cso382169e0c.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 10:12:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358333; cv=none;
        d=google.com; s=arc-20260327;
        b=LJZV4kwyDjPL8ZEjMDnvcBgJB7EVy1IzaTIddP+IK19mWfUsnAGy80NBa4qvMAWL+6
         e0kGxYNcJpYBRHm/oubrumTxEE4c45x58lHb0ZL9Q30tGZmVMi0VmFAx/6kLm6fChSlQ
         fvz0iPcssbo1z8q7k9ViMiyAaCjT4qQv0Ke82lRKMQZCyLV27XXwm4V/tRUq1ZoSFPnp
         FmOcKyRo1f7Zwe9s6IVBEYNaTtgYBASi8V5h8ozKO6sB9o8lQCoZNRDuE5xjCH2FDk32
         Cc+ylsM6/8af3U1JDbPravjKKqgwBzgq9kAfMrkgdKRWmmpuVKr5eAQExmizkXmv7nNz
         69eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gvyce8BNIIk/qTen279LHNsmh99VZ5UClVvdnWAqeUI=;
        fh=w8A7i+fLV6zlTBSb7OFSqDfXg6XiwgyX2B2GEC+R39o=;
        b=rerGqUKs/EG3mH/0xjt7JZzgN82YVIu45g4Squgkuw+gSn8IDy4u9z7vG9DiM2xpzg
         l7mhcaATZ1RWSIY3+kDZeZO8tQ3Hrp+OYsi9jbLgmWKZNibIdrVvgYzHVAYPyJO582FY
         eYdoXXmUBG9xUYjOQP++x8KTq2B5of5OREflj/Vnp+aoKKNKgPQrMwYiBGc8gTRRHAbE
         qEbxFF+EehGBxX3qhh2jQ3CYXOPcB/BA/LLn+N3oXkEU7h9tLktWrROOGE4ZUCYFBoQA
         ZMLnnpLA7dEWPxmyEIsDYgrzT61BKuK8OgHBKcZ6eHDt0DvoByGNnw43jvbVtjmtg7CH
         KmRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797358333; x=1797963133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gvyce8BNIIk/qTen279LHNsmh99VZ5UClVvdnWAqeUI=;
        b=a001/8Vx0JhCz6O/xxhM4DJVDeUq8tLCq8wF6KCE1kucqmhh/66gRwdJXwYlmSj5Ul
         tgLtvbT0P7K40O8wGgrp3SAMdfBHDWwmBsz29svlWQ3bKLHGI7dnU5wczrMyk6np3vfN
         45ZUCXl3Q8It+OESkSzbWlVXaEJfUJ+D4lE2aZblZYtHUtJg4Zch3LbKajM2/hDwhzx9
         vm3d1lyUhCdhWOHNv/8thc4HbGGaZ61TDIcMpqXH2kwmlixV48fJQlEH6Ft0pQtUG9ft
         oPm1o9N2rdZMTdfJSyXtO7isl5g1+M3GN9Zm9tTiGdAkAI734XK3AzXnE8hORYDzhje2
         zsjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358333; x=1797963133;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gvyce8BNIIk/qTen279LHNsmh99VZ5UClVvdnWAqeUI=;
        b=st2MaZcdfUubV01wkjakl6vrwAPqwehjLHhTZH+7cWX+i1aRXsFOkZgRtmfcjTYw/P
         iHdQEHLeKab2CmHyC8OIDdcCV+aGGZiwJwgefLhvulB/zi780GmO8pD2GiftieouQjCU
         mxEJyoYQVpxFQQk3UPdL0NeZypMdyn+ROobGev6ngbSW6dq7QdbzzytN0Z4sRiJyBcq7
         XNSJhteRAjecp1fmvrO+eN8h733vgu+llA08JyzR5nES9Y2djT3YWZUGW5VpdBUkgxX6
         RxjGs98ECnCgdERZuTiyInYI0kaQXdmHlj8+7trKmVsWwrPTmtGkT6yFUJ3Up7JA9lbE
         TDQw==
X-Forwarded-Encrypted: i=1; AL+hErFp+zqJVn2GWh+eWIPEZVkIuJ6bSTLfZY+rrZNW04LIqLZAcYlBBOnHJwnItpTQqYGRkiow6yE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzNmEb0sS/CQYuKLPKFBzbhdVzI6qzqlU9gaRKnpHeJHeQwbYa
	CJKwhQz6bxXZUe45aSaAh51yRF9i5YstTr1oMz/g1PQ+HvHrz0FbOj/RFTQrKR9gW9BwV7bJHYV
	06rcExwutz1SKBt4QA/QcRbvtXvW9snUeFvsoX5oI0Q==
X-Gm-Gg: AZFdTZeQBP8Md2Ts1+2268YGhigkUBqeODITtfAfvFwGE06INabsFPvzKpPk3KQnF1a
	bWkBVwlSHUaEs1fi0i3t3rNAsVP9UdS3+K37AVIoagGgCzctyitFBZl9y4QEObMm+2GsDF++oo4
	Ja7vwwwEWhGNmPvfq1346DdqpAEH+BIwx8IYnQ3xORibOiPgjZZEjSBJNHakD4jrvWpf1fFRFhh
	vIxqEqVKwGmL0nAd4yOC4+7gC0/Px/HLEWcNMscum+qSeGUL6AQEfB22ii5CwCSkaygPzzR5Mwv
	wJxjv0C3NZm9Z5Yzk1WSNMi3XBRnXaacCxof3No5MB1NeQfHaVsZcVpXcLyB+nOscM0VBjhB0mn
	D3U/PDEIqwcTMOAA20Xm2W2LG5tJ75JadjBlRF2sRRQPHNX2+IueAv0mO8cp+I8icIex4qt8+bs
	lNoKJKmSqTf4Ortzkn8jvSMFBCaFPAJMYKZyuA8GCuoephFkOybL7W/ZZrz+GuNYUcwVtnu+HgM
	oyGxkTFkwLaJ8wPxOxDfU+S+plT2Wn1DmsoZTjNgwlPaCSagrFBLl/wp55V7J+senQ=
X-Received: by 2002:a05:6122:338c:b0:5f0:4b0b:d822 with SMTP id
 71dfb90a1353d-5f1ab57323bmr396992e0c.4.1797358333016; Tue, 15 Dec 2026
 10:12:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210091312.2494124-1-tariqt@nvidia.com> <179730360765.3819725.17417643639662401715.git-patchwork-notify@kernel.org>
In-Reply-To: <179730360765.3819725.17417643639662401715.git-patchwork-notify@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Tue, 15 Dec 2026 10:12:02 -0800
X-Gm-Features: Aa3M54p8G0SxsrddO_SB44oOv64kE-EKdUYA-24NI82UlGcItens3FAreFOIScY
Message-ID: <CAKaoeS3Wze-U7p-6GOS_0Q7_ZMYvXbbg3Xk=NiY5D=o09xRk=g@mail.gmail.com>
Subject: Re: [PATCH net V2] net/mlx5e: Drain old TX SQs before activating new channels
To: patchwork-bot+netdevbpf@kernel.org
Cc: Tariq Toukan <tariqt@nvidia.com>, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, netdev@vger.kernel.org, 
	pabeni@redhat.com, willemb@google.com, cjubran@nvidia.com, cratiu@nvidia.com, 
	dtatulea@nvidia.com, gal@nvidia.com, jacob.e.keller@intel.com, 
	leon@kernel.org, linux-rdma@vger.kernel.org, lirongqing@baidu.com, 
	mbloch@nvidia.com, richardcochran@gmail.com, saeedm@nvidia.com, 
	horms@kernel.org, vadim.fedorenko@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:00=E2=80=AFPM <patchwork-bot+netdevbpf@kernel.org=
> wrote:
>
> Hello:
>
> This patch was applied to netdev/net-next.git (main)
> by Willem de Bruijn <willemb@google.com>:
>
> On Thu, 10 Dec 2026 11:13:12 +0200 you wrote:
> > On devices with tis_tir_td_order, the old channels are closed only
> > after the new ones are activated. A flow's WQEs still pending on an old
> > SQ can then execute after its newer ones on a new SQ, reordering its
> > packets and corrupting kTLS TX records.
> >
> > Drain the old TX SQs before activating the new channels. On timeout,
> > close the old channels first, as before the deferred closure.
> >
> > [...]
>
> Here is the summary with links:
>   - [net,V2] net/mlx5e: Drain old TX SQs before activating new channels
>     https://git.kernel.org/netdev/net-next/c/26db42b8baeb
>
> You are awesome, thank you!
> --
> Deet-doot-dot, I am a bot.
> https://korg.docs.kernel.org/patchwork/pwbot.html
>
>

Hi Tariq,

Thanks for V2, and for covering the PTP SQs.

It seems only this patch was applied, but TLS 1.3 TX rekey also needs
the remaining patches from the V1 RFC [1]:

  1/7 net/mlx5e: kTLS, Hold a dropped skb until its posted WQEs complete
  2/7 net/mlx5e: kTLS, Resync TX fully after its WQEs were lost
  3/7 net/mlx5e: kTLS, Post TX context params only for skbs that use them
  5/7 net: tls: keep the TX queue of a device-offloaded socket stable
  6/7 net/mlx5e: kTLS, Keep the TX queue of an offloaded socket stable
  7/7 net/mlx5e: kTLS, Keep a TX connection on one SQ at a time

Do you plan to send V2 of these? For 7/7, the selection-time ownership
fix from my reply to it is still needed.

Thanks,
Rishikesh

[1] https://lore.kernel.org/netdev/20261109114734.2087878-1-tariqt@nvidia.c=
om/
