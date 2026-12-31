Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731881;
	b=4tzGJOzgs0l0l+sEYWouluy7SNRkCtILPplrJnGT7lF0g0k0Qb80AMA1VAzT5TT5gIM5
	 UxcyOzT84I9659cpo1k8j0OdQZo6M2zTjYWaniu4jwiGFgQfiq/UwLHjAepZ8T7VDJkCq
	 nQH2YCXoMsqyCmg1VxZ5ITdaZXm9Y6sRiRdcsKWHC1h9fsjq+FGEwxhhO6sAYUvdpXsLN
	 nrn5y/9H/T/rK/cXxclJ7grCxTAJU//5wnuojz2X9OpR74tdv1Jmp/vE0m9vtYMxSjVs6
	 8AD/5m6b/FBM01UP8ofiw61efQsJQ9+uibsT7zJX+LaDjWdtlrWnlLs4TGVfx806kqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=nr7cEWnImOngvvsdRYaUzRLlos+ezKk8mgA7y65k5SQ=;
	b=5TmIi2G6Q+furbvD6Hzy7ItQ3GN7fIK1yPDI6uhnqqF5KQ4TB2zi64DbSSrpCzV1f6Ft
	 EazJl/XUqr4nH/pIMdblO249yUd2am9Y4m3Is5mWDpM7stxmhWJa4wheLyuxhmkW2bzH5
	 MYvsummYvDSGKfQY4/SrIgfrwpsqrrl5wiZn90MUrz0nITJCCDcz0JHQMTdno6co09TsD
	 seZ6UmrBQsi47ZtONcWvNVUBN3WPcSbAy8+H1vMpC6xOvGBHxbTzZCWxowELutK4LW3+n
	 qlo0+pZmjAYxt8C93eo+vmStdnCxFNV87gt9SuospHdxbh/Xz8/O0w4Eeb7Tpt0PVGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NQGyBeUs;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D16E606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 15:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D16E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NQGyBeUs
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9547fb7cacbso1595419485a.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798731880; x=1799336680; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nr7cEWnImOngvvsdRYaUzRLlos+ezKk8mgA7y65k5SQ=;
        b=NQGyBeUsoauQojZwqac+RtYjpQkrqUORoHA/yncZjzpZeVvx8+y5jm2aRgTnfjZutg
         sB85EkJ31ZyKE9piTJjFaFUOoqTi07wX/CAPbxgMnpCDcL+Ux/mmfNBgMh4nZH1lEa1R
         kAeYYk+lLwsaOxfA/ZwddLWvmc4lEsfcE3ELY5BSBPgTTNpuvjYlDNJvTdqf2dCdDEgK
         BCtlMd5aL4Yp6bLZOZJb4qLAxoHyGFUXMikmzLZA38MHwHcpg7YrAeVTygAXae/4ygLB
         d8Z/99HtmV4KKUlOU8BXkv9QyS7um4WP06REw/+vmVntt4GX/RsWg6aYMpY/vCKh+QVi
         NTug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798731880; x=1799336680;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nr7cEWnImOngvvsdRYaUzRLlos+ezKk8mgA7y65k5SQ=;
        b=vFGXw+FgBP3zxWbUm6wbqO6uQVJddXCBwRsn/TZXkU9CD56HNe5uTLwmdX74F8ZR/L
         EPT1Q7LzTxVZAxL520UUhfStMhKGS5oq40UFrjrI4WsG26SCSuKY1p/9bUkvwzECUfNJ
         tpInDMaahBVSHZUl16/v4zgAupr9RKQF+coZVnWcam64syop15ph5/wIEAA8849+qu/a
         QIVVE8/PFR8tGKop4ThcYmuhbPr/NM+QAxO0vCwtt8mfR0oj4iRb8kHt2+Qfd17qs4sL
         ct/l0cgJaKIjdRVm2HC3/ywGmvNUaP0VdjXgdTsChZ34T5Gut7gE/4mW11iubYB6QWuO
         dDzQ==
X-Forwarded-Encrypted: i=1; AL+hErEdSuPWLfmZwH8J+Nz1pH2SfZ+/wVKDilxV+9k2sBR+aFx3Ac/J3/4Pe9vR3HirrxeRTS55Cr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbC2piLKvM3epBpR7TfcL0ivTjBe7uyXgGXrM3D2LvHPDgxbOS
	KSxiV/CYCqq0F3KEJGNC2CnGjvmvG7Hi6dgNEbtmsmUx98wcpMGyFepoTzbvU7g0Fpv0i2LaAcL
	as2pkbKIdIw==
X-Received: from qvhm1.prod.google.com ([2002:ad4:5dc1:0:b0:926:87df:1f6e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4010:b0:964:3004:97a5
 with SMTP id af79cd13be357-964300498ebmr2449320885a.60.1798731880009; Thu, 31
 Dec 2026 07:44:40 -0800 (PST)
Date: Thu, 31 Dec 2026 10:44:39 -0500
In-Reply-To: <20261229164035.659440-1-willemb@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229164035.659440-1-willemb@google.com>
Message-ID: <willemb.1d2ffe373f199@google.com>
Subject: Re: [PATCH net 0/3] packet: fix device lookup, header validation, and
 VLAN TCI handling
From: Willem de Bruijn <willemb@google.com>
To: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="utf-8"

Willem de Bruijn wrote:
> Fix three af_packet bugs around device lookup, TX header length
> validation, and VLAN TCI extraction:
> 
> 1. Hold a device reference across blocking calls in
>    packet_sendmsg_spkt() instead of re-looking up the device by name,
>    avoiding skb layout mismatches if the name moves to another device.
> 
> 2. Validate TX header length against the snapshotted hard_header_len
>    rather than re-reading dev->hard_header_len via
>    dev_validate_header(), preventing races with concurrent header length
>    updates.
> 
> 3. Replace the dev->min_header_len == dev->hard_header_len heuristic in
>    vlan_get_tci() with an explicit ARPHRD_ETHER / ARPHRD_LOOPBACK check
>    at ETH_HLEN, and return bool so callers only set TP_STATUS VLAN valid
>    flags on success.
> 
> These issues were discovered in the process of removing
> dev_validate_header() and min_header_len in [1], and are prerequisites
> to a v3 of that series targeting net-next.
> 
> [1] https://lore.kernel.org/netdev/20261129163327.893403-1-willemb@google.com/
> 
> Willem de Bruijn (3):
>   packet: hold device reference in packet_sendmsg_spkt()
>   packet: validate TX header length against snapshotted hard_header_len
>   packet: fix VLAN TCI extraction on SOCK_DGRAM
> 
>  net/packet/af_packet.c | 150 ++++++++++++++++++-----------------------
>  1 file changed, 67 insertions(+), 83 deletions(-)
> 
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog
> 

The Sashiko findings are real. I will respin

pw-bot: cr

