Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022594;
	b=UiUfn9zQaJGa63oTNm9ZO6mW/WM/YmYTjsHecfeX4SDPSRof5SPycVAJPUguSBnHVDUz
	 Iz0Niy/DrMihANJr9J/+WxVPoeziwa0/AXHUku0eZS40l7FmFhb/QyxIeUzxJ7w3jMSWt
	 NsbdeHuCUxRbf6bQOJ1VlbQ4mUlOeUZFQ5f5WzbOWJ6s5DMvYUm5fH9u1l3jttiAKeioT
	 CN8zF5B/7wKMxPGu2KpXUM47Yk3ZtiDPNoF8qtV/N9QaE87BCdf9IX693A1aigh4iwuaf
	 rJYbJFfllRd/n7Uu59NYwOJmnld7u6jVV7o9urk3DxEov07qZWKEjmkrAJuw35sBwBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=v+jiCOgkiWoPu3RhPufzUZhhO/0QHtsrZ8+imIyHaxQ=;
	b=ova4LYYdjiB05Fx2YjiE8QLpO6zsApoX5TQsNXpQNWCNlutdxX/po2pN2Dc3hyKkp9ua
	 V1svBkcRbi1KUs/JPeSvO6ptxdbb21FKoKTmTQRX8CZhAMZMdoUkuEFJM2I1h8syfECHK
	 l+U9I8YlCx4+UKZhNMmxgI7jxa7+ejp3VX6zUBu3l1QDOzbcSQ/JqVYWod1HPDIhy6qcD
	 xrYyiNt8ccj4M9U/f2ZtNxWhzhcdy853T+nT21+TZ1dYbnmOoCUrvfnOJFTzrdpGZ9yZV
	 4ychwwgKoVMsdekG4tG8kV38juZLzXOBNGSWeDfu0GKmlQqZvAPgnQ6qJSIrwpbIa3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QS/audHb";
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348E4606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 20:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 348E4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QS/audHb
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949dc497896so170975585a.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797022592; x=1797627392; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+jiCOgkiWoPu3RhPufzUZhhO/0QHtsrZ8+imIyHaxQ=;
        b=QS/audHbFnVhFbhBwrV+PyB+FbuuMvWuCoUJ6boTvtcFVlm2PmpMuKyQZ6p8vtUhgA
         MkP9HTzToyC9y1Ui0JclzAsEtdXldGQaElrQyp2eI97rEPcBN31IiEnWLQY+/GgQwNpp
         C4v3C1CcgCpcYYlXReDfro9rd35Yw97ni6COycX3LwkLuG39Ic9hUIITg9x+G2IEWXPJ
         /SD3urBUZtAgyfU88+6xGlnaqF6j4jNvSVwcNvbF5ngT9lLcIZqwM8aNWN4R9I7sQWjd
         rp5a6itI20NQUwlaPW1bCm12AxgHFrmSAJJqoEEFRDQ3CZHafrRB/9krilz7G5ABGghb
         OGdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022592; x=1797627392;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+jiCOgkiWoPu3RhPufzUZhhO/0QHtsrZ8+imIyHaxQ=;
        b=kEJUrDrNM/oKc2trYiKWqXJLWZII/qj8+RjDuSBGXZ0c1oTTa69/hNGuZ8X1JQpRRP
         X/KqPLGVk7Ksxi3kwQOlpHhn/Ykg6eU5NIZRstVtV/A4w6iUXipLKgvW7gktOwExJPVr
         GXqBKYb5Vs/7f3MudEV5wRCfEbxfvaHWMt2EP5VHO/W5Ec7TOMtBBMDmJZAPUGh9ep0m
         RmEe9w3vh8Y22vUaFS/hpyKUNS99aaRhI84yqF4FL5YA+Iz5D8UaFzRRGHX1dsD/VgNC
         EEyGDZRdnI9824AbBPZjAKWTV5GhLlo69QdprCE1LmTuei5F9seAD3RdBhdj7AIbRuZ5
         UPqg==
X-Gm-Message-State: APuU4Z9PCM2mcQ+v1LC/LWznfKyn9tEuqz/nLr+s0prosWIAvcMr3Q9X
	KHPeLE0BVROfAJM11EZW/68SzEr44J+XcmwXWvcueZ/TPsqVhBX+KWPmofkUcckyqiUjSp1fOHh
	FaCQJL/Mjlw==
X-Received: from qkca25-n2.prod.google.com ([2002:a05:620a:a799:20b0:94a:d091:a227])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:470f:b0:93f:2236:a61
 with SMTP id af79cd13be357-94ae6f0bcdbmr604277285a.61.1797022591916; Fri, 11
 Dec 2026 12:56:31 -0800 (PST)
Date: Fri, 11 Dec 2026 15:56:30 -0500
In-Reply-To: <20261203000152.2083717-1-subash.a.kasiviswanathan@oss.qualcomm.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203000152.2083717-1-subash.a.kasiviswanathan@oss.qualcomm.com>
Message-ID: <willemb.39dbee4ed86b6@google.com>
Subject: Re: [PATCH net v6 0/5] net: qualcomm: rmnet: Update MTU handling
 during format changes
From: Willem de Bruijn <willemb@google.com>
To: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>, 
	sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, horms@kernel.org, 
	Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"

Subash Abhinov Kasiviswanathan wrote:
> This patch series addresses the code review comments raised by Sashiko
> as part of the rmnet coalescing series. Changes were tested on QEMU only
> and not on real hardware.
> 
> rmnet derives the MTU of its devices from the real device MTU minus the
> headroom needed by the egress data format. Several problems exist in how
> this is handled when the data format is set or changed, which can leave
> a rmnet device with an MTU larger than the real device can carry, fail
> creation of the first device, or leave a failed request half applied.
> 
> Patch 1 accounts for the V5 egress checksum header in the headroom, so
> devices using V5 checksum offload no longer get an MTU that is too
> large.
> Patch 2 applies IFLA_RMNET_FLAGS before sizing the first device in
> rmnet newlink, so the MTU matches the data format which is actually
> used.
> Patch 3 fixes the unsigned underflow when the real device MTU is below
> the headroom and clamps the computed MTU to RMNET_MAX_PACKET_SIZE so
> that a jumbo real device no longer makes the creation of the first
> device fail.
> Patch 4 computes the new data format locally and publishes the format
> and any mux id change only after the MTUs have been updated, so the
> data path never sees a format whose headers do not fit the MTUs. rmnet
> newlink now also resizes existing devices and the real error is returned
> instead of -1.
> Patch 5 resizes endpoints with dev_set_mtu() so that MTU notifiers and
> link notifications run and restore the MTUs of the endpoints already
> resized when a later one fails. Notifiers can veto the shrink so the
> request can fail and the restore is best effort.
> 
> v6: Address the comments from Simon Horman about the minimum mtu
> calculation in Patch 3 and coding style update in
> rmnet_vnd_update_dev_mtu in Patch 5. Also reword the commit text in
> Patch 5 to explicitly call out the impact of restoring MTU.
> v5: Split v4 into multiple patches for easier review as mentioned by
> Jakub Kicinski.
> https://lore.kernel.org/all/20261117060737.2764327-1-subash.a.kasiviswanathan@oss.qualcomm.com/
> v4: https://lore.kernel.org/all/20261108075727.2031331-1-subash.a.kasiviswanathan@oss.qualcomm.com/
> v3: https://lore.kernel.org/all/20261009084351.317632-2-subash.a.kasiviswanathan@oss.qualcomm.com/
> v2: https://lore.kernel.org/all/20261008005543.2630828-2-subash.a.kasiviswanathan@oss.qualcomm.com/
> 
> Assisted-by: LLM
> 
> Subash Abhinov Kasiviswanathan (5):
>   net: qualcomm: rmnet: Account for V5 checksum header in headroom
>   net: qualcomm: rmnet: Size the first device from the requested data
>     format
>   net: qualcomm: rmnet: Fix MTU underflow and clamp to the maximum
>     packet size
>   net: qualcomm: rmnet: Publish data format and mux_id only after the
>     MTU update
>   net: qualcomm: rmnet: Resize endpoints with dev_set_mtu() and restore
>     on failure
> 
>  .../ethernet/qualcomm/rmnet/rmnet_config.c    |  77 ++++++++-----
>  .../ethernet/qualcomm/rmnet/rmnet_config.h    |   1 +
>  .../net/ethernet/qualcomm/rmnet/rmnet_vnd.c   | 108 +++++++++++++-----
>  .../net/ethernet/qualcomm/rmnet/rmnet_vnd.h   |   4 +-
>  4 files changed, 132 insertions(+), 58 deletions(-)
> 
> -- 
> 2.34.1
> 

The code changes across all five patches look solid. Past -rc4 (v7.4-rc5)
with net-next open, these fixes for 5-to-6-year-old non-crash MTU bugs
are a better fit for net-next, but hit a conflict with commit 4f89bcfa1e16
at rmnet_config.c:171.

Please rebase and repost as [PATCH net-next v7]

pw-bot: cr
