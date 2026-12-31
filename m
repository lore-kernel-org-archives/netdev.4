Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798679495;
	b=CR+rajSrC66QyjfhTFuapktpNjvh6tg4CL/3dlC5p6d1BoTtaRvKiYMe5dK9szS8K+vm
	 WzuxyTykVYyUi4p+zzn8T9xb24NC1tRotx0Y5e3IQL+zdPer1OPLReiP1p5D+VeUyrJj3
	 e/69bwRGLN9XwHgWUSvuNSLMLbDgiHz9WVb0g/fqFE+ArKFZf7hbqFD4FBfvOcUD2vq+P
	 s3zprZqqTL33Jv0F9ZJVfaBV5Pvu0TU2x1qjMYU/gfndHQCmZYeyF0ftv8gIa1X8E0Mst
	 GsZob6tZoT4LZDOCReZyPFXm3Rd2bUwr52Y59Ij4rO8xv63Ixv7zjv4rPvIQKGQSw1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
	b=N0ZgP2eHktS+4C87+sLbhoCQrjP97Hpyb8t8vOX6KRH3zkOej3aY7tEUj50sLhGUzdDE
	 MVRKVGuE2QdQO6Rs63LHqtR+Zpe813OonWZPmp+uzYGU/wCq0Ez5k7ZbmJJqD6qkfyHK4
	 LKUuR4C98izydy+dYzyqyQ48TEnHOnoWZJU3d+MrTC+e2uwaVOprWGl4OsMjb8c5bCANS
	 VkWzjXcEjW3oFZmPbYD5uSp9nuzOP5rmPjkPZvpLc2IesWP+INsES96bc4ImpKuHKjZQJ
	 yK5FUFgUohvwqg4ScRtGdT2LTl7HsWe8qwajoQy+Wv8AFSe0BkNBl+tJkr2fEo9g3Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcEhbvbQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720C5606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 01:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcEhbvbQ
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so8293922b3a.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:11:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798679495; cv=none;
        d=google.com; s=arc-20260327;
        b=ieFdXOoXVi0MIrf2hU/iOtBWpwe6VerE49dMCVzoJd6BGAELPHVY+xJIulzXvg2cy/
         2Xa4kWNTRis1SwC+rPyM2Y514pyEVjVCpfR0SEAJbJoN/d56mv4CA30qly9CgmIkfR6I
         R1nfRjipzfITdArYKzlVTRfbkbfLoY088aZ0Mq4M+2Uuq6tO77Lw58C0bb49uadb1gLn
         LQ26x+s6iGjVjpL9MlSfpeppiur+Y7WnxePfHfmvU+bsNBt6a7KgjgedEbL1RRuBO4h2
         4MUSpFchRzDhSoCVoyH842/MFD2BBQBBnHmTIdHih158YT2O6jCdVE8FGqIK36cf5vHc
         khHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
        fh=BjDZLsvI5OjB8fQVOnUtibr5yvjcHeo7BJsWnZYq5Z4=;
        b=PtpbZBq+rO502hb2f7Y4F4ErjZGmoVtMPA/n1VpJUI/0063Fg8piOcEclV0qEtopxP
         fx7HACtYScF2Pgw8geoCELEOCOZIs1yWpnAcXmbGS35mG79S9xWVtHdiil3dUwAzg657
         7ec1YcjqkpPUfVSYJGtHHV6bACRpVFjvOgzgJYEMC/djIkZPGdUF85i4UdH6vGfir7bI
         yT+0ZbvUjwgj62ca4e9EB/bFKB5A5N3p67ch8ddkePBi6LHK9c7/DZe6cThyL1qQ4Z6S
         hDDVmnmZjwOrd8/ZktZloP0iiI47wwQ6W5SJevLkjlRdKvyKs0jY+fHR96Y9iWU6eLh5
         2djg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798679495; x=1799284295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
        b=FcEhbvbQ5NPMpsNwELSqKw/pqIytInuPfI/P6OKKy4Jq7pNpfMGNN9r7DXBRaFpUFJ
         osyYq0yr8otIOJrxn1w7Jbi0tf0GpblzVy9lJ3JwUgOlcwr+8y5wUaKm48O65Cd/vp7A
         H3+vUyKkphT8rYe+8lM5/3I16CzDWRLgCY3Zb9ep8AZPanXcnGVmcHEbGe21IHJhY5kw
         TRS4AunhDsk3WKBE++y8xMRKLez85uWPMSVPMAHsuDL3dmlUxu+9aK/Dbr2JvF6N7JpS
         BMG9IzFd7rzSrp9jI8QWZ18uw8i5a5cutGH+7lWGkJ+yKAYwoXqYTCzmdCnSoxAGArKI
         R6IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798679495; x=1799284295;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
        b=GBQNGgoc6WgYllypnhSZlJLaFfMwYntj/6xirWx2MCrQjmpg0T2HZpjh4943Dkqehv
         QHb1i+UWojbz3be94+Yf04CVkpBhYBdKwnB7Mn9KkcjdUHJ1vltEwKwit5cUq7kWw+qL
         LKCICk8wFlMof1g4WZiQ1HWX2TNpTpCQauPTUnohAmX3oaBvVeY3iAlvyo/sC5FPVx2s
         OudHkU9W0p5TLCdPGhyxdCkgYvm0J1oX3KySxMHHrsz+pH9VbMbr9NQx7uGUvD2esAOh
         tX2OzZN/3tKB/6+KNglM9GGNp8QlhqxL50VEf6f2k5VdHdyedX/0s2cMPT1KvsYn+KDI
         vltQ==
X-Forwarded-Encrypted: i=1; AL+hErGjVygTc6y+fNt3YaUxZzjZkZbJ3shxiMjza3vk+N+sK6jsky9IsT17k+R79rMFhBN6MdW2YeM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH9IGL0yirnkRah3n2VKxfQaCqIhd09j52vlsNI2vZ/lRH8RsG
	RmSzjMYKVVdm0d2MlPScPLUwJgEGKKvgR79NmwtgI4vzxMPgf2I7Sr5KQnxfuPOiaLGJmbb0eLi
	28lJXetsPlWjT7/bOVvVzDBoIcz0Vx7o=
X-Gm-Gg: AZFdTZd12yWqpbiSiC/EMgOd8G0DSH84xwxo8F16UeNc2FVa8mBTetUtydXQlZZRiFc
	wq6H6alzqtNFad6haRR534RgEIWw9GM5tzIEbCC+vnc2gHFkqRLX9RBpJatM78AsHb4foos2Lpz
	82aN5AYUQ0hJ+V5VvxuzA2e+vbcCPCFEHJGdwU6F+osrzzYzCuUThGBaFhBJEIX/JkhHlEsvssr
	bkAKKm93h3ct8bMuosmI2PCBelOZorAdFwnT8YCCFUSRwt32DBLh2lItnEZA25QfHon8JC/rypf
	n1N/kDk540f9RCO3oTAQEhmuyOlBoxCbXQS7K/AZwoRbdEVa/afhpFwSW8x5pYygoHl02vBsqWp
	w5o0sE/LBSc9Pn0RH88Zr1TVbjTLHSbHjqpxGx3xxMItrJuyBvZ2BEcd/xyZjmrV3GgRp3RZKWH
	QYsBYrShhLMqK8iHXKSv3Q+OkQHBx7SzM9fKVIu1TiqrJ/mWTNB7lanQ==
X-Received: by 2002:a05:6a00:4f93:b0:879:2178:b312 with SMTP id
 d2e1a72fcca58-8f274dca539mr21648798b3a.21.1798679494706; Wed, 30 Dec 2026
 17:11:34 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226235438.466890-1-austin.linux@gmail.com>
In-Reply-To: <20261226235438.466890-1-austin.linux@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 30 Dec 2026 20:11:22 -0500
X-Gm-Features: Aa3M54rmzAxIN9OFmO7dXmTlPycObtzFfySabwBZzPo6lqbM-onFvN2FV0xP4sg
Message-ID: <CADvbK_cojusAiNF8j4os4OySWirK7FF85MR95F_JmbCyQp-nMQ@mail.gmail.com>
Subject: Re: [PATCH net] sctp: take the RCU read lock in sctp_bind_addr_state()
To: Austin Schuh <austin.linux@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 6:54=E2=80=AFPM Austin Schuh <austin.linux@gmail.co=
m> wrote:
>
> With CONFIG_PROVE_RCU_LIST, an ABORT that arrives while the application
> is using the socket can trigger this warning:
>
>   WARNING: suspicious RCU usage
>   net/sctp/bind_addr.c:419 RCU-list traversed in non-reader section!!
>   1 lock held:
>    #0: (sk_lock-AF_INET){+.+.}-{0:0}, at: sctp_setsockopt
>   Call Trace:
>    sctp_bind_addr_state
>    sctp_sf_do_9_1_abort
>    sctp_do_sm
>    sctp_assoc_bh_rcv
>    sctp_backlog_rcv
>    __release_sock
>    release_sock
>    sctp_setsockopt
>
> sctp_bind_addr_state() used to take the RCU read lock itself.  That was
> removed because its callers were thought to always hold it, as the
> packet receive path does.  But if the application owns the socket when a
> packet arrives, the packet goes on the socket backlog.  release_sock()
> processes it later, without the RCU read lock.
>
> We found no way for this to cause more than the warning.  The backlog
> runs with the socket lock held, and addresses are only removed from an
> association's list under that lock.
>
> Take the RCU read lock in sctp_bind_addr_state() again, as
> sctp_bind_addr_match() and sctp_bind_addr_conflict() do.
>
> Found by the tests of our userspace SCTP message bridge application, on
> a kernel with lockdep.  A small program that aborts associations while
> other threads call setsockopt() on them triggers the warning on net/main
> in every 20-second run, and in none with this patch.
>
> Fixes: 3cab2afb149c ("sctp: remove rcu_read_lock from sctp_bind_addr_stat=
e")
> Signed-off-by: Austin Schuh <austin.linux@gmail.com>
> ---
> The fix and this message were written by an LLM coding agent (Claude)
> working with me.  I reviewed them before posting.
>
> Tested on net/main in a virtme-ng VM with KASAN, lockdep and kmemleak:
> the reproducer above, sctp_ifwdtsn.sh, sctp_vrf.sh, lksctp-tools
> func_tests (v4 and v6) and the bridge's own tests pass without reports.
>
>  net/sctp/bind_addr.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>
> diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
> index 31737f144c7f..0b20dac2df1e 100644
> --- a/net/sctp/bind_addr.c
> +++ b/net/sctp/bind_addr.c
> @@ -411,19 +411,24 @@ int sctp_bind_addr_state(const struct sctp_bind_add=
r *bp,
>  {
>         struct sctp_sockaddr_entry *laddr;
>         struct sctp_af *af;
> +       int state =3D -1;
>
>         af =3D sctp_get_af_specific(addr->sa.sa_family);
>         if (unlikely(!af))
> -               return -1;
> +               return state;
>
> +       rcu_read_lock();
>         list_for_each_entry_rcu(laddr, &bp->address_list, list) {
>                 if (!laddr->valid)
>                         continue;
> -               if (af->cmp_addr(&laddr->a, addr))
> -                       return laddr->state;
> +               if (af->cmp_addr(&laddr->a, addr)) {
> +                       state =3D laddr->state;
> +                       break;
> +               }
>         }
> +       rcu_read_unlock();
>
> -       return -1;
> +       return state;
>  }
>
>  /* Find the first address in the bind address list that is not present i=
n
>
> base-commit: d1073e098336e9e00a8621ca7b39ea029e87bc31
> --
> 2.47.3
>

This is actually a revert of the commit in the 'Fixes' tag, which assumed
sctp_backlog_rcv() is called with rcu_read_lock() incorrectly.

Acked-by: Xin Long <lucien.xin@gmail.com>
