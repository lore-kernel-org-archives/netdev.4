Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470869;
	b=z9prJZXb4/cKlYFKDuCn3zFg7Mnst/McSrMoJp+Y1z4TRJgJr0j9XUywAPTQdSJhL36u
	 +lQDHHbxJslsiIP02WF6F0JWK20xaCnr7bWvK+8edWb6zFZEb6efAQMM2o7/IDXLAutFV
	 UcJwRg1HWYvMfO1lrpAj5FVi8yx/vO08LOzTdXgF4z0ZRSF+rZ3ELlD1/nNW6vCFXF6Gv
	 fdJJmLumEpnACvdNkI0llT6HyftxSAV89nRkPPKL5Ulc4y/W/GMYGc/J795GbIWGdcCpQ
	 bmYTx8Lw5TZagtuT/pTl+IM3f4n5t3zHp39oBNznbdmArTrlOVRS6U0yXSpttJ2EBNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wG3m0H1f7Dh3O0dllbkuKVjW75gjOJCJppOy28FMMzc=;
	b=WNgr80PlgdXUyNLCPcGaYqXMCdS6vZikmUDw/hz7X5gk2mRkG1yxqgkLSZO+hQZC8iVU
	 qRxOpuykmAhjhQo/iZmvjQt861J6BAMcuLANT+WyMShdjtd+MTBrKX2RM7VZImgEW6I2m
	 AMBNm3nIDrLGJRnsMMPys1DFkOChYu39/R7GsAfn24Uljeo6tSLZTPuC47nhLkYX3uH9I
	 ythydwSgRR2WDHtPDfUouIan3xaJdvKNTJe6eKdR1UaTA026xeimQmx/EQIaGols5E7F2
	 hGZ34X7boacZQvsl0+8McJtadkBz3T+3CL8PbrvvV9fYyFJ+rCYG8hMxlBgVp9VJw9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="GL/AX6k7";
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9541606A321
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9541606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GL/AX6k7
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56025714867so4031401cf.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470868; x=1798075668; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wG3m0H1f7Dh3O0dllbkuKVjW75gjOJCJppOy28FMMzc=;
        b=GL/AX6k7XHLCMXsSnpYgOwllh8nudD886F7yBlx4CH5odl5v5oJu3DaUI5Hp284gmP
         0ysnUrvB/Pb+MrZoBDU7n68bheUAdVWJmX7Yk/7XAQSCqXqEyjF6+wmcsbqoSK5WnBsw
         6GJEpu3diE2fbKnxEkYjYCj2ov0EMgEWKPwyetu9QHnJwLlLEDT+LSOcRaiAlnOKHWKL
         YOa2SttkcxqzZ8DLd2mUstYT6zbmmEoheJ4E7dp6c9KS+SsoRFRlk13bm6e+RHarTBdF
         rgStnHy/7jNRKkYbPY4vdDdl3N39t/PjfjZ6P+SK7gTLq6QYnG27n3ZdJkmeFMWrsg4d
         qZuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470868; x=1798075668;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wG3m0H1f7Dh3O0dllbkuKVjW75gjOJCJppOy28FMMzc=;
        b=oUbzqwI72Exgq3O9n0uqikVKgPR+ygIk+o5tMA7ZC433tm7RBxA494KKiB1piuF6jB
         IoKpmFbk7qShEn3ZSToP8OC1qk4pJGJj3z7sQeehMqkGDDmQtaMlJoZW3uAN1XhgHI4N
         VZlfrNk3TQR1ip3WPZ4PSev+ZHCYsXt69W7/SQuwL2dMMJf/3Ns/iMbXG4YhcZbCzrxO
         BHKy1llZbmoNwsyyASHoqCRnd7d9kjZVP4CeW3FZT8A0JnQMHB94nYu81pDS0xyq19cT
         gRaL9MtDa6H7f6imsfOAvh4SjMmz13m/UEkIuwED6Cxwanug4Tnaoy8IXNrYvS+Vehjj
         86+Q==
X-Gm-Message-State: AB4q+uEdfSb3XDXUrFCISCyOkgJ7zvcgbcp+brbe1Y9/gT4Mh1o40cO1
	V5GmZ5IlZxZbQp7L1bpE5646rwrNa3bis9BKnQEs/gVHeHStJNU1qYmv8dkpuDdm0sS+7WWyS2f
	jnt38UHcAUA==
X-Received: from qtcg6-n1.prod.google.com ([2002:a05:622a:e9c6:10b0:560:25c7:f92])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1791:b0:55e:b02a:12ae
 with SMTP id d75a77b69052e-56050aa3994mr1341781cf.35.1797470867406; Wed, 16
 Dec 2026 17:27:47 -0800 (PST)
Date: Wed, 16 Dec 2026 20:27:46 -0500
In-Reply-To: <CADCevRabdoOGVY+Lrf23_kZf7HjYpLcrunHw7kNnj53emF4WFw@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CADCevRabdoOGVY+Lrf23_kZf7HjYpLcrunHw7kNnj53emF4WFw@mail.gmail.com>
Message-ID: <willemb.2dc6115655dc1@google.com>
Subject: Re: [PATCH net] veth: check active features in veth_gro_requested()
From: Willem de Bruijn <willemb@google.com>
To: yy d <dangyuyan0427@gmail.com>, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, aisec@cuc.edu.cn, 
	namangulati@google.com
Content-Type: text/plain; charset="utf-8"

yy d wrote:
> veth_gro_requested() currently checks dev->wanted_features & NETIF_F_GRO
> instead of dev->features & NETIF_F_GRO.
> 
> When userspace attempts to enable NETIF_F_GRO on a running veth device,
> __netdev_update_features() updates dev->wanted_features before invoking
> veth_set_features(). If veth_napi_enable() fails (e.g. under memory
> pressure with -ENOMEM), dev->features does not get NETIF_F_GRO set and
> the per-queue NAPI structures remain uninitialized, while
> dev->wanted_features still has NETIF_F_GRO set.
> 
> Subsequent paths that rely on veth_gro_requested(), such as veth_close(),
> veth_enable_xdp(), and veth_disable_range_safe(), then wrongly assume
> NAPI is active and call veth_napi_del() -> napi_disable() on
> uninitialized NAPI instances, causing a NULL pointer dereference in
> netdev_lock() / napi_disable() (or a permanent rtnl_lock deadlock if
> napi->dev was already populated).
> 
> Since commit d7db7775ea2e ("net: veth: do not manipulate GRO when using
> XDP"), XDP no longer modifies NETIF_F_GRO in dev->features. Check
> dev->features & NETIF_F_GRO in veth_gro_requested() so that it accurately
> reflects whether GRO is actually enabled on the device.
> 
> Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GAE@google.com/
> Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>

This is being addressed by

[PATCH net v2] veth: check NETIF_F_GRO in dev->features instead of wanted_features
https://lore.kernel.org/netdev/20261216174203.783953-1-namangulati@google.com/#r

pw-bot: cr
