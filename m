Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048636;
	b=InX0nmM1wdwNnNWCBEiJmr9OXvDbTy9PSbAHyGDdoh+Kl3TysTkh5G4IAps0d6iHTXGl
	 62/g7IQqKnBX5c30h7i4Y/0lr9UZ3wUKWxXytTt9iH5ZXgXwsnG7yGfv+DGaUaU5OB/xN
	 1W3ypiwb51w1zCJwHlyXG/XZdj7y1ftbV7OWlBUy5d4WZX4aCANmTa1AAFiTqfp8H2YTZ
	 wQyXWq1skMS5QFDea1fpIj1S+Qd9XZ3BY6FPjRhpKSYQPYjaP17NtKM8bpXdN8cRkulqs
	 fKBhG/v7JHU5lkpq99Q5/XC00nkfl8e/7AExgJ1tDup+P80a7Bgjz+5qxP+bdcDMKHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wMwUl89TQPImpUklH7BDEWtVAJhWussssJfi61/iu4Q=;
	b=cf9Iq83LgRQtRb8fhPzwx5ADm8mQI0/rbYdLCw8qZd6USnaX7OQq0DaXzr/eMmXCbsgd
	 taTP1+Agh6Ud9T16Is72iVWqDQuzuh52XgkMJnGo+mKB3ELpaiBNz/xBIelXdvGeMYMRi
	 bCbxl8fhn7wOT56hF4fgyJSCjWw2w/xcYsTu+44FIjovytZIzfGZr2tVWuJ6iunZeaibH
	 TM6biin3d1N6EmT/HhFGtDTs4fLCwBc2/Q0p9+YpAkfzibiDzXxDYrmRwYG99hL9yTSEk
	 9ynQEakWhIowtmOeF6bqxu64QGH13/nd7ZiSM8y8Tk6anSLaUN7RkOalIP142xDxc3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Eoxt5DGB;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B905A606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 17:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B905A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Eoxt5DGB
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1326528b3a.0
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 09:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1798048635; x=1798653435; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wMwUl89TQPImpUklH7BDEWtVAJhWussssJfi61/iu4Q=;
        b=Eoxt5DGBQYdYKwgnm/RZePa3UTd0IHJeszhvmizNgq/AYQyXMplJMc4MMCwrlZMHWo
         9q770P4H3yMy3vxQ0LQkFaYM/tBj0tICSRhEUckk61AdBmvp0pyDAbHegwCKvTOxovZl
         4lcAsgsvN3ErFnwXhVt6L4DWzrbFkIjtGUnqwjUpE7uTsZ+xt6t65mrFWyjgjjlrEOpx
         1vMgqrsHRWudFeIY0tJ72ah6DiXU1pfzZAyNqqJZw/6q5sXTo2ZnYgiBgm+rgmuB82BO
         Yj6jNR7p8HN5eUiRoP80frOvvkwyD1dUIiPJihQLUZdSuQAtgvCFzIlRwKUxP/XtnRAZ
         h7bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048635; x=1798653435;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wMwUl89TQPImpUklH7BDEWtVAJhWussssJfi61/iu4Q=;
        b=ec4lIV5Y11D9JHwFBVmymP0trnUH3HfhOobuenFbrxbl7rkFzGeMBUrOOj0ACO1TMb
         xQCA7CHSINBoV/z4nXGR5fccDtbGC1xY0KPvPK7s4yjruTJM7YcdMGC0lnTMynuauwxQ
         ff0tKXAyMnAwBTUqnAUxz4f5yf41AIs4y68jKh8Jpoec4YJ+baHVbl6Cj5JtscGUQAsa
         cB06MocH/77KOXIcPe5OXc/5meoQM3fBftwAEDW8KugkIMFeik8vPmfDsyuk4/QlquDO
         hUOVJJ3cC81avjrOQclDW4EajcHmF+uY2+5Msp8ICrESc57odhcEFEuGWOKQsutA2L+w
         nQdw==
X-Forwarded-Encrypted: i=1; AL+hErFWvx25wXjRjVUgd0JT5qj2Ddmkl3iLzTOuFabN5iZyTMYGTGRCwSmch1c1Cav39slD/tGvdes=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKl0VsSCJDjwpc1RW1+bVjwDR6P6g3NU8vJ3e7PxCwUQeT0wFe
	GmMKGMqnM4F/y8sFn5cCmBcmZVAMGpqilRVuNWXVt3GMaBPxJv22MfbRqCTNFOFhWPU=
X-Gm-Gg: AZFdTZcR88k0Rk9YQxWKWYIsIhN1sHgFD4pdSL+4JvAjn0rfsVu/IyL9aCRQ0kM9uEt
	EZmGpMmhekxjpSHpdJyyBQbIDMk6JKK6ju/UMywsCGy7qwhDcsQxjR7xyyiV/VAM9LXD09Ud5H4
	J2t/PnPOc2KKime08QcsWXC29KAXE4aBA6p7wnmNe7h4PFFptAMBoDr4o2Z9PS5NPOuAMKbMQzw
	PoxjEE6y9TjJya3LkSwNcVCuzCFEzs8DwAfnGYGkL/VwVV+QUpdKl3c+LN435kkX40pS6q5Gfu2
	h9M/rVkKTQ5lTi9GBN/iZ796JiHqagyzlQ2mg+tAc6tT1zyzYpTSkFDtaLIeBpOV8hMMZVa5xmg
	XdiMRtBktTw92Y2neKFNU8qCBLAui9gRok8XgIkl374t3YPS5WJikKC5AZ9rQvLAqaa+NVjBt6y
	/9hNkBesZo//w2biCHWquaP5b1VxfuBw4BxX9FK2+OyUTYw5s5wsZGAQtjemfDSykQzGWBxfser
	B/aDbsnJvNnrJqt6C7mBO/dXTx1Ein/i81nddZtd01HWMcf9UpQj7n15c39C2F9HbGhEesNNkpj
	H0sNx4vj0OKQBZgN0Gm9/8Q+TdeXfjtNKYmPKEXe72UpS9iIMib7S2PkmsfIoGml
X-Received: by 2002:a05:6a00:2e98:b0:8f2:2b85:27fb with SMTP id d2e1a72fcca58-8f274e38fa8mr6158784b3a.51.1798048635029;
        Wed, 23 Dec 2026 09:57:15 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:4a::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24625346fsm11536143b3a.27.2026.12.23.09.57.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:57:14 -0800 (PST)
Date: Wed, 23 Dec 2026 09:57:13 -0800
From: Joe Damato <joe@dama.to>
To: Jakub Kicinski <kuba@kernel.org>
Cc: davem@davemloft.net, netdev@vger.kernel.org, edumazet@google.com,
	pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
	willemb@google.com, wang.zhan@smartx.com, ogerlitz@mellanox.com,
	idos@mellanox.com
Subject: Re: [PATCH net 2/4] net-sysfs: check netif_device_present() in
 tx_maxrate_store()
Message-ID: <aywLeWxY3j6GCBEz@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
	netdev@vger.kernel.org, edumazet@google.com, pabeni@redhat.com,
	andrew+netdev@lunn.ch, horms@kernel.org, willemb@google.com,
	wang.zhan@smartx.com, ogerlitz@mellanox.com, idos@mellanox.com
References: <20261222163753.84577-1-kuba@kernel.org>
 <20261222163753.84577-3-kuba@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222163753.84577-3-kuba@kernel.org>

On Tue, Dec 22, 2026 at 08:37:51AM -0800, Jakub Kicinski wrote:
> Switching the mlx5 eswitch mode re-inits the registered uplink netdev.
> The netdev is detached while the driver frees and re-allocates its
> private state, but rtnl is not held the entire time, so writes to
> tx_maxrate can call into the half-initialized device.
> 
> mlx5e_set_tx_maxrate() accesses priv->txq2sq[] and priv->tx_rates[],
> which mlx5e_priv_cleanup() frees and then clears:
> 
>   BUG: KASAN: slab-use-after-free in mlx5e_set_tx_maxrate+0x94/0x210
>   Read of size 8 at addr ff110002ab2dc000 by task sh/152749
>   Call Trace:
>    mlx5e_set_tx_maxrate+0x94/0x210
>    tx_maxrate_store+0x2cf/0x430
>    kernfs_fop_write_iter+0x2ed/0x480
>    vfs_write+0x4dc/0x9d0
>    ksys_write+0x108/0x1e0
>    do_syscall_64+0xf9/0x470
>   [...]
>   Freed by task 152631:
>    kfree+0x1d6/0x5f0
>    mlx5e_priv_cleanup+0x222/0x490
>    mlx5e_netdev_change_profile+0x130/0x3f0
>    mlx5e_vport_rep_load+0x95a/0xd70
>    mlx5_esw_offloads_rep_load+0x1dc/0x460
>    esw_offloads_enable+0x993/0x1330
>    mlx5_eswitch_enable_locked+0x8ce/0x12f0
>    esw_offloads_start+0xc3/0x560
> 
> and a little later, once priv got cleared:
> 
>   Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP DEBUG_PAGEALLOC KASAN
>   KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>   RIP: 0010:mlx5e_set_tx_maxrate+0x17e/0x210
>   Call Trace:
>    tx_maxrate_store+0x2cf/0x430
>    kernfs_fop_write_iter+0x2ed/0x480
>    vfs_write+0x4dc/0x9d0
>    ksys_write+0x108/0x1e0
>    do_syscall_64+0xf9/0x470
> 
> Discovered by searching for instances of missing netif_device_present()
> checks, not hit in production. Triggered and tested on CX7 HW, with
> this change writes to tx_maxrate fail with -ENODEV during the profile
> change.
> 
> Unclear where the Fixes tag should point, AI says mlx4 had the same
> problem until v4.7, if allocating new rings failed during ethtool ring
> or channel reconfiguration.
> 
> Fixes: c10e4fc6c456 ("net/mlx4_en: Add tx queue maxrate support")
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> ---
> CC: willemb@google.com
> CC: wang.zhan@smartx.com
> CC: ogerlitz@mellanox.com
> CC: idos@mellanox.com
> ---
>  net/core/net-sysfs.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

Reviewed-by: Joe Damato <joe@dama.to>
