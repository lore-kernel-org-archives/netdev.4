Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797423435;
	b=y4t0L5y7m8cgaAej1hKQi33IPL9J9eAQGD9fcaVvL3pfphEC2YsT2ISc4u3afl4+BAL2
	 KSIbcPNWRLn9Q/xHd4KLT0YsR8dOhykqw4jpd1wOWWmhw3gJhBJk5ekLNVIFgw631DmOr
	 UwJIkQSdx8c3iVkQBUnrqh+IuxQuL3QiN+lcbUHaoEGcJMs3BEgoNdzKvpAeGBSK5c74V
	 Kc1X+PAYPei9ZgzUyxVQGxtI5UCCmZjcu8/IsfmVrDK0nmpbq2L74LUBVP5whPOahg2rT
	 5LDV4MW8Uto0cLxgDpmGT1HxePVmOygwyBxC5T861RO8tR4sNioWLCjwxumvDyT3v0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ltdpqpqCwGSDALxx0DX8NeCt5+dewBEsvf1a/KhYYqU=;
	b=3JQYYeZlOiM64UKDDwYLCbjDcqKFYa/3RYxxNHxk5kzNxyKKQ7vUL/Xjqk5e4dQhXY54
	 YeU7+FTOwbzmOK7o2Znuz9ABPjMt6a4GGgnxixGfPPMYZ7JTR64nzaNFcIDwawFzt7lDm
	 9to2YC4aFPXRBf2FFU3+ZSL1q2eCMvGDoEgv1soTZIhvwk9ycpkWrM8/GRRAhf33hqqNP
	 LEPUkYS0eHkquL5SAOsNQ2S1rMNP5dILztYgmeof7+9If314rKKZng519kAmOXufjndfa
	 p0vHkZe7rMCWDHNETR6HmS1pKU9eF1h1SsqVdIUjkZN7Th/IZc3gRaUqtqFwAXS2fPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kDMiRK3/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878BF606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDMiRK3/
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4f5baa543baso1201222fac.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:17:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797423434; cv=none;
        d=google.com; s=arc-20260327;
        b=q3sLLAZnciOSV0s64tTX51jSPhx9/krycnWso1FSW25144xngizH78VQGs5thYSEE8
         1cE0ZeZXUiHfCbH0Lihz9nAm6qTin/zQv1DGTKe1vC6Wtmxq2RJm+r4dMKVGXGZ3dYEJ
         h/C2PMecLzZSSZ5D7drFf9VDH4WS279nkx6WoyxQ/lnxvVbHmJY30qqq7KFHI7TmS2KQ
         y4reD0d3t4nnqwTnIXR8+lPfiCw7Hjq+PQTk/Qii48KMmOquaIk8BY5r3w89o6JheUvn
         Rc/xVw5/nmKilD2TLDZoItYbrzo3fxXHmJt2t6g+6N9ZVEWCwzh6eDWkcxmU6Mg32yxl
         gBlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ltdpqpqCwGSDALxx0DX8NeCt5+dewBEsvf1a/KhYYqU=;
        fh=PQYtpwXzY1hAhMl7wbJYNMkJxbRNJtlSQzv78AzW4Qs=;
        b=HQMOhbUmZDvgbsC6Q6KbiInoxicPCqWHRxpem/3o5Rfaa8qN5aGDw5vjxH1pkD/nN/
         AEX4HErUBu1HxSYSMtWbKCWSK0aYT51HD8YttmhqZeH3ECweRlZNeeSrTkWXeHMunGNv
         ny3sBeeDlaofU2uSmANcTuBf8YqaXczreHDRm6CpjCBPVZcNOSSkgafbTJ9/iP8lj+xx
         yl8LA+vmUxIZJzBxdP7uPRXa2HLoQfq+ChesdhoS5PiQkUECmJEuCicVyTpm+eDQ9Ksj
         qvc9KZlIOmQc4pcbZwX7UnXNTuwo/G2QmcGzPaGonKBDXiH+doFjT5xk/36nuS45GjZl
         MfgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423434; x=1798028234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ltdpqpqCwGSDALxx0DX8NeCt5+dewBEsvf1a/KhYYqU=;
        b=kDMiRK3/QH6FsyrRzMgjxYkryrS5CARhRAH74BL5u2NTKDnnSX77FbUkheBBYp6/xw
         l9uQKOiP9YA9Cotpt2I3FXi0DH0i9U4KVSehzmVvSuXTPm2ScMK9ci8gZkc3sxqUM1uG
         ZVG1ijLq7IJJRq26AJC1e+rqWt7xhmmqHf1nBU/b8I26iuJOXfZDD76LFpFEEN0d9nNm
         HsE2T9VfD8jfjUug0xnlkro9dmDIuWPo9N4ulV3f2Iqo9btgI2t1XF0vymo8wh5w5Yqw
         QY/09TQm8lNfGLU1M31kkE3R/V2oAh7OJjobQu2Tj/If4EQRDTPVq2BC54lalm3GzfTQ
         uNVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423434; x=1798028234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ltdpqpqCwGSDALxx0DX8NeCt5+dewBEsvf1a/KhYYqU=;
        b=HP2GMORqRsnZlTKRQJF5TIuwUNaqKIpIqeEWixg6zVL68vUTcJQyNqeD9pTsBiUu9g
         kSRCX6s0guLZelarr+DONk1BdhoqdpswCQwjl+SdPJ0DAD0cqmJWyG2i6O6A0MXVzVxh
         ZW25+NxSzNjWdu7Px5R1s1l9I0t+P41/WdaTVK/qoJwxZjkaxpbFQLMGEelH5d1RFqer
         XsJY9Pe4MYjZheQWdAOXDDgB2Ug4ovTAYpO+nICoRBTChCP/rUWrufs9jCjfXKzWUZYp
         9jLTJ3/2BWqnCmCkWhNOuwiDVeTCnbKxLXFNPErx+YwoeJpSZOx8hLFTjJy3xPSDxE+R
         tV1A==
X-Forwarded-Encrypted: i=1; AL+hErGj6ZXMxvfkllnw58G0nbcpvhVM/0MKULQA4vejTCSgBeqU3wkwclX6duXXsUbrWLQwa2Ba294=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpTPTVgcvqBdRnSnBRYxZ/Ru82I99pMBd1UfHeW8A/8iolSeiW
	SS+2GjmXv/gOfPPEahFYn2ZT+nsMamzJ9lzJSArfrpRxbI03VIXMUqmv+/pa+3jQQfuuRSorGWJ
	/EhA+TO/tm64DGwp4rAyysvvCh7Y0oqM=
X-Gm-Gg: AZFdTZfrWGapUW679UPxqONa8cf+lDEp15pCctU2NAX6rWa9UvUPL9ASxslKE/BAAF7
	OdmxLPEeehszUJLisgU4H4OzOhLSaJDPb4eFqPF4xKfKxNbIOHBoLYJk3en2NrvT6w7Kz6GbMfL
	1MQuHsZ/+gmGttJ0v34M9B6bujdCCAbA+bcEi8+6UKuBjPTVWnAcjsuSToNf0lkFi7wRZk+vnVE
	RuIE+GFBQ5l18BnresqvzuQ4AsJFadnOoJxO24DVTrbZ9FA1SLbQ2pR5CzKU+pvNuYZYzq0d/p6
	uUo5yaT0qG5YMu6DcjW/Iky52DXfQH1mHNQaXdzZ/NsL2/gR4r1+up7CrR5m/4qJbFLVw7FUI9M
	5ewY97TVTnot9yOKWENPvj7IyUbg4A1ll5zfhCruJ2sp8XOhaHi5VkkVDaX7U+no8Ki/z9IsaVa
	HNAF8sBGZEK9K0hhjggt18uDuhjCqwQcpCh8UkPUB3IL2yv5CFP6hMSWXvt1ZZJ4SIiM1YX7Sw
X-Received: by 2002:a05:6870:263:b0:4bd:2ba9:81d1 with SMTP id
 586e51a60fabf-508c4eae97emr2655252fac.39.1797423434332; Wed, 16 Dec 2026
 04:17:14 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210234743.71506-1-kerneljasonxing@gmail.com> <willemb.30e07402be92c@google.com>
In-Reply-To: <willemb.30e07402be92c@google.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 16 Dec 2026 20:16:36 +0800
X-Gm-Features: Aa3M54pNOxLF4NJqu08klx2RZuF03TLGCSHnmVyNw_XOijjYybkIqj1ZbrmcIb0
Message-ID: <CAL+tcoCVe=5rdsrwmDdk5Ssr9WmLSfJfZDyt_n18cKtY1mBFqQ@mail.gmail.com>
Subject: Re: [PATCH net-next v2 0/8] xsk: reorganize struct xsk_buff_pool
To: Willem de Bruijn <willemb@google.com>
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, sdf@fomichev.me, 
	bjorn@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:48=E2=80=AFAM Willem de Bruijn <willemb@google.c=
om> wrote:
>
> Jason Xing wrote:
> > struct xsk_buff_pool is shared by the application thread calling
> > sendmsg()/recvmsg() and the NAPI thread doing the Tx completion and Rx
> > processing, but its members are laid out in the order they were added.
> > As a result, read-mostly geometry fields that every packet needs sit
> > on the same cache line as fields that the other CPU writes.
> >
> > The worst case is cq_prod_lock. In copy mode the skb destructor on the
> > NAPI CPU takes it for every completed packet, while the sending CPU
> > reads unaligned, tx_sw_csum, tx_metadata_len and addrs from the same
> > 64 bytes in xp_raw_get_data() and __xsk_generic_xmit().
> >
> > perf c2c on net-next shows this line as the hottest shared line of
> > the whole xdpsock txonly -S run:
> >
> >   cache line            : xsk_buff_pool bytes 256-319
> >   local HITM            : 2476 (15.9% of all local HITM)
> >   loads (sending CPU)   : +0x27 unaligned     69.2%
> >                           +0x28 tx_sw_csum    28.0%
> >                           +0x24 tx_metadata_len, +0x25 cached_need_wake=
up,
> >                           +0x30 addrs, +0x08 chunk_size   <3%
> >   stores (NAPI CPU)     : +0x38 cq_prod_lock, _raw_spin_lock_irqsave 99=
.99%
> >
> > With the application thread on the other NUMA node the same line shows
> > 1394 remote HITM at roughly 380 cycles each.
> >
> > After the series the pool no longer appears in the perf c2c HITM table
> > in either mode: the cq_prod_lock line is only touched by the NAPI CPU
> > and the read-mostly lines are only read.
> >
> > This series is derived from the previous work[1] that was discovered
> > when implementing batch xmit. The whole idea was originally from tcp[2]
> > which is beneficial for different workloads.
> >
> > [1]: https://lore.kernel.org/all/20260415082654.21026-13-kerneljasonxin=
g@gmail.com/
> > [2]: commit d5fed5addb2b ("tcp: reorganize tcp_sock fast path variables=
")
> >
> > Benchmark
> > ---------
> >
> >   Host      : 2 x Xeon Gold 6330 (Ice Lake), 2 NUMA nodes
> >   NIC       : ConnectX-6 (mlx5), 100G, rx/tx ring 4096, queue 0
> >   Workload  : xdpsock -i $IF -t {-S|-z} -s 64 -q 0, 5 s per round,
> >               10 rounds, mean pps over the 10 rounds
> >
> >   copy mode (-S), application on cpu2 (remote NUMA node 0)
> >     before : 1189320 pps
> >     after  : 1265621 pps
> >     delta  : +6.4%
> >
> >   copy mode (-S), application on cpu30 (same NUMA node as NAPI)
> >     before : 2263538 pps
> >     after  : 2289144 pps
> >     delta  : +1.1%
> >
> >   zero-copy (-z), application on cpu2 (remote NUMA node 0)
> >     before : 16.82 M pps
> >     after  : 17.50 M pps
> >     delta  : +4.0%
> >
> >   zero-copy (-z), application on cpu30 (same NUMA node as NAPI)
> >     before : 19.99 M pps
> >     after  : 20.38 M pps
> >     delta  : +2.0%
> >
> > ---
> > V2
> > Link: https://lore.kernel.org/all/20261209090933.58563-1-kerneljasonxin=
g@gmail.com/
> > 1. correct the minor description in patch 2
> > 2. add acked-by tag from Magnus and reviewed-by tag from Bj=C3=B6rn
> >
> > Jason Xing (8):
> >   xsk: drop unused control buffer fill helpers
> >   xsk: group control path only members of xsk_buff_pool together
> >   xsk: group the read-mostly members shared by Tx and Rx in
> >     xsk_buff_pool
> >   xsk: group the Tx read-mostly members of xsk_buff_pool
> >   xsk: group the Rx read-mostly members of xsk_buff_pool
> >   xsk: group the members of xsk_buff_pool written by the zero-copy NAPI
> >     threads
> >   xsk: put cq_prod_lock of xsk_buff_pool on its own cacheline
> >   xsk: group the Rx read-write members of xsk_buff_pool
> >
> >  include/net/xdp_sock_drv.h  | 17 ---------
> >  include/net/xsk_buff_pool.h | 70 +++++++++++++++++++++++--------------
> >  net/xdp/xsk.c               | 50 ++++++++++++++++++++++++++
> >  net/xdp/xsk_buff_pool.c     | 12 -------
> >  4 files changed, 94 insertions(+), 55 deletions(-)
> >
> > --
> > 2.43.7
> >
>
> This now conflicts with pending/net changes in net/xdp/xsk_buff_pool.c
> and does not apply cleanly. Please rebase onto current net-next as v3.
>
> pw-bot: cr

Right, and there remain two patches staying in the net branch which
conflicts with the current series.

I'm not sure if I should solve all of them and send them out now, or
wait for those two patches to be merged into the net-next branch.
Either way, V3 is ready now.

Thanks,
Jason
