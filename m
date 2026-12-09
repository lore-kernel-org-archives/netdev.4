Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820690;
	b=b/DzPCDTd/Nuc9YPSuImRCj7zjMYozQTCsRJ24c/noHFw9Gec9jo10xNHBvzfyNZWmjH
	 k8irHdKpLvvYMter/yeHHTa+dVe12mCxeZXiuv0mo6nZrmaVIkgOR23v5RbWXsrNTOh5y
	 I9ts8BXreGbbUOAKXshXEBtY5G1aafsu4OVQDiAHBT/iX69uavKhONRQ8CIpDz95cR/UW
	 pbKTAKJns8+YIWeBcxxmw8w/QsQvf4yaFg1WiqYocG9UmqqN7qkURSejEoJ4AQ9GzJtST
	 v4RfXkjP9zHAg67VP50CquSEFSNSXPtL3m0ooi24oBcV/DwVUtnMPeeYAh1nScWMVwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XeSjDr5JmvorQcOb/JQJ3LL1DZ3/hodGe6m4xq8f6sA=;
	b=SPrsaHomw2QKa4oeBl5Wwtg3gyShdnaaVhoTrJghE//KO5ngLsV4b9iE6759bkdGyqTy
	 lV44b4CkfXUczNJL5egrNiwXnXSypqSaTpRaI2Os8q16ggpPXz7Y2prh+vcpp/kWX8Q5a
	 tfzTwoTe7UMgVLzFC1RAaTRakkr8hH7bxvHiwP6qMu4N7kKFvUrdpzc0YLhGgTdd8ZnR1
	 4nDrTZuPePj5LU3WejF4F/VjK213mBywBk9eFK0M6YrtHmpGhoMTFb+bFvu9qm8Pdf3pa
	 x0PX/CYX4A5m0qig7LHNVtGrAF00HA+XddaURmT7seISPte9K57qwZO70gDQe8sLb3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YN4Dz7BH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9CF606A687
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9CF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YN4Dz7BH
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso623473e87.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:51:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820688; cv=none;
        d=google.com; s=arc-20260327;
        b=A5UhVmpQNq4uglMi5KMQHc2NscaHzcIPyd19zFWSh2vMcxsG2oSJbHBHqQIezDsOKo
         0V2fhlhF6mRp8zCWUItsVPmwqVGwT8/8WlPWS0FIEp94q1UCBBG5SUTmokQIeV5RXjxK
         lE6kCIiBqfxELu4BfGMtMCir+MFtK81IyymDA0HAl6Xn+g7LygSRERZkzo9DiWZCjsdg
         17q+N6oz6ntWYH3IestfDLzEjndgfO4nOBhjxwAH1ffR3Yn57+Oc2gQCanjeeF2tDbeu
         206TImAFYpqCPicS+fzDVIvQfMGhFh+CWlTlOiIpJq0oyBUh8gC+5kJqIWDIipGcSwZA
         WVlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XeSjDr5JmvorQcOb/JQJ3LL1DZ3/hodGe6m4xq8f6sA=;
        fh=bojt9Hyz/1UgvXmpvdRCzkdT98VuszRHH0YBoirsjy0=;
        b=CUF/ki9Ax/RUKg+qPyCRJJabFMfiQvJTEfRolOJMNWb/jkhxzZ/dox3ekkhS3aYSbY
         dT2w6/OpQBpAJ64vBrGVm1gCVZOwepjazCSbwsEQLM+udh5Ou8AYTYOFQ/nNfyPUSTFj
         j1yBR38KeElY4XX6P/g+lM3Rnve6YMXHqaA8mHrQpQfdM2Zoc1JbPz8Insgc+FVsHwPB
         MTsVhQyGpp04pNmiHsx/X8YTdF5XCKMEzB2lsBVBZCtwAjswu53Pjhv6HGuPdwqF6E7y
         eg5CvCN3AGVPm0Is3L9t0gB91yRWpHutH0ceqtZr35QlTTcEY6CV1YTqrdD+a1k7rHnm
         nPvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820688; x=1797425488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XeSjDr5JmvorQcOb/JQJ3LL1DZ3/hodGe6m4xq8f6sA=;
        b=YN4Dz7BHG/jjHykFZqUBhGuX3e+kZW0MT1u5qNhTVtxbE1lZL60FhnG9aB1c4UUQGJ
         h19tTO+HzjzC0JNjliGe7tGoMZ3ypzc/mxO5pPolD8hsp588b6rUi+i4CLVa0ioDYb7O
         89O+2aa8DMKWrh+dR0iOiYsQlZbF5KApjbA/XahR6VciDlbNlpW0gN9o8IUrwxu7wfJT
         IycY4EDj8M/k2Kswg0/aGN4Q+mEgZhP74VZx9u8LfogII0AJyEny8vLmVoub58h67b/T
         x41jKUAUkRfJDppUGlg20WOxZ2sHDsX+guhhD63bvMaZVlZlOCG570ch7Pd8irTxgObN
         wVAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820688; x=1797425488;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XeSjDr5JmvorQcOb/JQJ3LL1DZ3/hodGe6m4xq8f6sA=;
        b=ewYo8HCShbafSQ75+4Qpk0k0EU/vVoDX7eS6eubIqYp5UtlmbyvVCiWaf3Esp607te
         C3AuKdtFPb0j3TjUm9jA7eNGeJ3pvDa0XfnNCfD34R3n6hW56I1vP04DY0Bsq5iY4o5D
         zjJ5cvTej876J/SWIQfJoZJkc+fQ066n1bU3J6nuwskjJguL3Q+aTyUhRu4lQpqlhNgS
         qi5DfKidth222O62GDzw08S9TkqgglF0ur3MjaeyGT6+wj8uvhvakOxPSpewzsJz3SR2
         qATyvOMJVoMYSCi5M01Huej+6CaNwg2rVDFpuG3NSGoPhKxN6K/HM+iYZfHFZ1q2ZL0Y
         N1uQ==
X-Forwarded-Encrypted: i=1; AL+hErEHi9Y14c32H1c/2eJTRbaQnlKNJmoiCdj5WKVuqgf1YKwFCmDhZSUss2pEV+pOFXPzF3mH1Gk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBMd5ydvjkbeXekw/5YBwqr7Gi7OnK+uShS7d+1sCf5wCWUfwy
	MZ38bVMhfxnsXqG46ex/EShN4Of9C64Xj8xNbRISrrntxVt2Cxo3cStsghfSJReSdMX3KlJDnJi
	ItlF1khFcBEmp7V4zhcNCg34GYKCH2SdAA7Go
X-Gm-Gg: AZFdTZdXp7G0GrYrRAdJpav8HRXpFX7d+0DpFPUzheZ3r34+TiRwhk7oX2q8lmWTWKO
	5egqtQpUzt/g1CboLvKT2GDUd9xyuIX4c99OYKoZXKAksG0nauTzdqbF+7sE0cX5wB5Ap9GN/Ps
	WPAx76ft4hZPQg1CL2DwRr9RzS6mM002+Df+1gvDXPj5QHT7bvMVXf2hfClbU/z2RCuAp0umGj7
	nBLwJLGIo4l2dajtLhyTIG902D8YfzkoZEu2t6pnOtMCY1b2ZRpenNGSGep5zqxGrmphMRUITen
	1DZV9a2BZ9mO868dcseBnkBl7bLEgdrH0rq6npiGnnrXZDGtsOwvqt3BYf0boq4FSUGzQaJTsvS
	i0KjxxFeFzn5FzsF/hvv5CEYtzUyyq0NxbYFSTltjvnmAlJIqVfj2QNIGnAF8F/QFmBGqJvjkRU
	LrPst/o3APk/qULLVYM3gKscth8a3biKoaqhWAxEh6hetENawL654=
X-Received: by 2002:a05:6512:110e:b0:5c3:a38e:cb12 with SMTP id
 2adb3069b0e04-5c3b4b31b38mr700890e87.21.1796820688048; Wed, 09 Dec 2026
 04:51:28 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209090933.58563-1-kerneljasonxing@gmail.com> <CAJ8uoz1iSK5EWRr5+0d-bm2nB+ZwLz2yJmw8eiiq92ryw-ts8Q@mail.gmail.com>
In-Reply-To: <CAJ8uoz1iSK5EWRr5+0d-bm2nB+ZwLz2yJmw8eiiq92ryw-ts8Q@mail.gmail.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 9 Dec 2026 20:50:49 +0800
X-Gm-Features: Aa3M54p3pRyUsMs7-OW60OQPAxdqmzW1xb3Fs7qn-LFkfDUkZsyQZ4Har_l0oU8
Message-ID: <CAL+tcoAdCpjvqAyQ0OuX07kCAoN-5L5oE95F4o2XqVzW2LSu4Q@mail.gmail.com>
Subject: Re: [PATCH net-next 0/8] xsk: reorganize struct xsk_buff_pool
To: Magnus Karlsson <magnus.karlsson@gmail.com>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, bjorn@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:42=E2=80=AFPM Magnus Karlsson
<magnus.karlsson@gmail.com> wrote:
>
> On Wed, 9 Dec 2026 at 10:09, Jason Xing <kerneljasonxing@gmail.com> wrote=
:
> >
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
>
> Thanks for working on this Jason. Yes, this separation might have been
> correct at some point, but it sure is not today. So good that you
> clean it up.
>
> One question though: what would the performance be if you used
> __cacheline_group_begin_aligned() everywhere? If it does not matter,
> then it is better to keep it like you suggested and save some memory.

After your suggestion, I benchmarked the series along with the
modification and noticed no performance gain. So I'm going to keep
this :)

Thanks,
Jason

>
> For the series:
>
> Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
>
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
> >
