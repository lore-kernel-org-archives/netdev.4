Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796939809;
	b=5rVIpCXT0La/cZmTKv4zdz/gnpsXFedDYeW4bzI2qFs3+Ot1Yj7INc/MNerV5+2hrun4
	 EOgwXXM1xS8h420/Ob8OHBXNgszoc6edD4kw+XqyJGCm150Kq3VbRoQlLkgcVAVz1IRdJ
	 16OX+kF4FpZglLae0tmfPL/PGDIJn9D86OiTD0Jud/YzKSroOaGnw+BZyQweiYjYgV+zX
	 faEex62Xx5yVIHy1IwdY2mjbn//6uFkuN4WkELbr2uEDF4RIbAvl7vnS2bN0On61y0xMb
	 5yihsS8BB5V+pS72fm8FYl60lG+jKO2ZB0Bfz+v0KQlHRnwRUerMqhqmgvY6f7/EAug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wxcQYtw1YVYKidjDFq+idCiK1DF4uOtWGhGapuFPCB4=;
	b=XFRADPxXgv3ZgFcgEtix8QZXd+oDSfy666PCoC0KJ859JSvWt6YwzRJOCGUjlsnRV33w
	 Hkbhwfjt8epbqOBtb64H0JkJXLt681meCsJCPCONpzm19O7qqnda6LOqwQwS2ldlzSlUl
	 Zke+ClVVgmO3c6jNzj5rBPOjCep3ikmjXirqnPG8CFW9p3A6DGzSPwiaGb7Sz+Ur06S76
	 8P46ofl6Sod09B6FoPd+605yBzPrSUJto+3X3donu0phe2jc1ZVmBKTHpdddTIBYFmpaj
	 LXf+mkrSkm5c+pShZrFIyYadkBBxnaxsDHzNMuHMLrL6UFj78Kxpxw9Z1q95Pxfzf1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K5MssUle;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157CC606A325
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 157CC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K5MssUle
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so4177a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796939807; cv=none;
        d=google.com; s=arc-20260327;
        b=k5KZJGUVc/pMjd0dK62+hfWUv+P/2STIm7SGdIFDWPhsm0aKwH6wE4YYFMro56khwn
         6G8UWd5+GE5bPrLUzkfW8+dULY3z14M6jKVToIrHNYYTkehrH743yAb+bn37zpSaRLEk
         rvaQ7jIaYGhetJvYkekmCVzgNit539mNLxR390uquY15j0me9M1H4r9FlNtZDngHyLz1
         VIQtS7OMBh1uAYMp97ei/DDqtw5Z6hUgMnCj3UPu5qadh0zFxNNT0JpAfYAkdgimb4th
         TgIX3M+WMf4IIiVYUwoVgDIg9j5I9ieoJEIKGATiiySryFSm0VbOc74+kTRttdQbiC0H
         HRwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wxcQYtw1YVYKidjDFq+idCiK1DF4uOtWGhGapuFPCB4=;
        fh=VyaJZNp/DSLbjfo9xUXATkHTQJk7TRlHkjgRZE6rzQ0=;
        b=Ysj/PQptP8l0u2Yh0TaNpy4qgWtVZ3hMxABb+U4/9jTaCLIw6AwvmM6DANEPxWNGQ9
         fsvtw0FGS8++RAemkMcsEgZFZH0geYh7PCJ9NpR4ivQCWDGuk13A9pYrRarNc48LYWGU
         mw8fNXc0VaaXh06xM3pPsxCBUj25il3/BhzZD1z8eHGPBq0w4JxmkXGW3xIuGtXW7nOW
         kN3x6RQtQoGXvOYcoE6o0qiyMDMnFBrI9U/oCqAdIrfVm5aJEWc0ArcA4aS524IA6VJf
         AfNfBefnJMG8UTP2arPfOCK04IDHHEcjccOBbBR08eokMkzXvJbs29Z9qAQrFjsuUuRr
         mvTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939807; x=1797544607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wxcQYtw1YVYKidjDFq+idCiK1DF4uOtWGhGapuFPCB4=;
        b=K5MssUleKcsLwI+VAkG4csRw0vQ6M2mgcNcgce+CUWuDYOByQn3eq22CJmacmvFEhy
         0PI3wTEj+LqAc0szdGB75q8uLrqmTVsjQCIS7t9R9TRZak5r1Wjf/bFiJ2A4VE2sXVg8
         vnOAD0eCRez2PKRJKVA2VU3N5+B8KSjy5JDZzw6lnQycBg5IkaFcPRp1cmjApceGlpvb
         x0pFe81EwAUx+eTgi9ePuYNcdyUWvBc0v6WAjlIPFu9iG/+BltAsFT66O7q6fpvjQ4Q0
         qANEUCMIdCrZtaYG2ByHPd/GwSfxTfH/3riWaaBiPNl2Ln6hfVA/5ARSOBpRZi/lR9v1
         X5HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939807; x=1797544607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wxcQYtw1YVYKidjDFq+idCiK1DF4uOtWGhGapuFPCB4=;
        b=MdWMsIU77r9ysES2fSi9IAq1mWL+L1ZEZeTxlfH052o2YLWMayYR3RW6s+Ylsux+a2
         1blsxgojLq74OAPB3dUQuTG6YlyoQ4pTkTzfjstUqp6otTOuqElWCBp94r2TjbwnFAA5
         VWCKuvCYtTb3e2ggBnTHXAhKmYE023oRWyA6uicXWDvYhtjIjh6ZHNat7V7yIOT48WiI
         fvtQgaf7U04sqb/F3RKscZGQMKy6Iaq10K2pn9v4TQe3FpDTdDQq9c0neljtM1Pssztp
         wlYJdzjiV8eetSDRYpNeWwoFUY+YYpoijOz3nXXgyuOLUTTvIGnWsKGiRQZyDvEjoieU
         va2Q==
X-Forwarded-Encrypted: i=1; AL+hErFCJ8aivyBvHduDMIfvOxnFgc2AkPR3lthSQZGt+plcVhISI5M3LHEyw0UiaKrHHkuVWl7oYC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhkm2vRbhZzmR+ehu+ADnOhaPX04/+7c0YBOg7RKDrCpothGK3
	keCiNP7GaqxgG8mgvzByOOg1Vpm1WS8Ji+2gnncKGjo2nsbR5pAso6aJZNKnpQ9fOAFJFs5woFg
	TN2O08/E/mnXO/c5SmBTUFU07w2p7YLTwmJXGz6wL
X-Gm-Gg: AZFdTZfgAzP0xtB2c1t68BVPbpsHYX8JBQvFFVaQPxl3dVKIkxPt/OEh3Aontm+MIpi
	mI20qDtouwqJJq7yLQ3FVWuLGv5aSoiQ5Umejl5CkH3hq49TY5Pgl2Y251NWrqHely8OqEq+vI4
	kW0NxRCOuz7cIyr+3+7FcGIpA7uUd0QIxtDCjioiT8mCJdtbLzAUGPP9+6N/2jQPvES3ax/gFEo
	K0Uya/UEJF9vvgXsAm+Y/2tpHbyVfFKpwqzIIOZknxJVZOo6cWpsWIB/phhUtwZ7soixi3Na4m4
	lKsRFaoy6aNCFrN/1BmZBKvCt73CtXHwBL2QKr5Ugw1Q7Oq84s6CvVo2GQq9hN/Kxj9M6oDqT6T
	ty1+HPJ0/92sqg6Urvu+QQ3yv/LLPgDEJtVJmqdd2bE6pAoFHcF4ljGH43g6eRxvbKSVBYZW1HN
	TvUMJHin/7uvw9bc3Yeo2WzU6z1c6KL5XxLeZYnbzG7AQFx9jQVwiscBjW3TI9gaNXVecAow==
X-Received: by 2002:aa7:ca59:0:b0:6ba:12d7:69a8 with SMTP id
 4fb4d7f45d1cf-6c17601cd17mr13038a12.1.1796939807047; Thu, 10 Dec 2026
 13:56:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206003057.947812-1-kuniyu@google.com>
In-Reply-To: <20261206003057.947812-1-kuniyu@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:56:35 -0800
X-Gm-Features: Aa3M54phXi6qd5sK0yXMyRDrWzjTCzp02hmbARTUhdUEysgfg2EduswGKkqYuNY
Message-ID: <CAHS8izOW0_6a7eHzKmTDumCOWPcDg4=_rRRM1rE4qFxGQU7s9g@mail.gmail.com>
Subject: Re: [PATCH v1 net] tcp: Initialise sk->sk_user_frags with XA_FLAGS_LOCK_BH.
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:31=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google.com=
> wrote:
>
> tcp_xa_pool_refill() calls __xa_alloc() with GFP_KERNEL under
> xa_lock_bh(&sk->sk_user_frags), and the same applies to
> __xa_cmpxchg() in tcp_xa_pool_commit_locked().
>
> When __xa_alloc() or __xa_cmpxchg() reaches __xas_nomem(),
> gfpflags_allow_blocking() returns true.
>
> Then, the lock is released with xas_unlock_type(), and memory is
> allocated with kmem_cache_alloc_lru(), which may sleep.
>
> However, sk->sk_user_frags is not initialised with XA_FLAGS_LOCK_BH,
> so xas_unlock_type() does not enable BH, resulting in the splat
> below. [0]
>
> Let's initialise sk->sk_user_frags with XA_FLAGS_LOCK_BH.
>
> [0]:
> BUG: sleeping function called from invalid context at include/linux/sched=
/mm.h:322
> in_atomic(): 1, irqs_disabled(): 0, non_block: 0, pid: 9368, name: ncdevm=
em
> preempt_count: 200, expected: 0
> CPU: 194 UID: 0 PID: 9368 Comm: ncdevmem Tainted: G S                  7.=
4.0-rc5-00307-ge9d78fc6741a #1 PREEMPTLAZY
> Tainted: [S]=3DCPU_OUT_OF_SPEC
> Hardware name: Google, BIOS 0.20260724.3-6 09/11/2026
> Call Trace:
>  <TASK>
>  dump_stack_lvl (lib/dump_stack.c:120)
>  __might_resched (kernel/sched/core.c:9250)
>  kmem_cache_alloc_lru_noprof (include/linux/sched/mm.h:322 mm/slub.c:4673=
 mm/slub.c:5011 mm/slub.c:5066)
>  __xas_nomem (lib/xarray.c:341)
>  __xa_alloc (lib/xarray.c:2013)
>  tcp_recvmsg_locked (net/ipv4/tcp.c:2496)
>  tcp_recvmsg (net/ipv4/tcp.c:2957)
>  sock_recvmsg (net/socket.c:1154)
>  ____sys_recvmsg (net/socket.c:2933)
>  ___sys_recvmsg (net/socket.c:2978)
>  __x64_sys_recvmsg (net/socket.c:3011)
>  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.=
c:89)
>  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> RIP: 0033:0x473802
> Code: 18 41 8b 93 08 03 00 00 59 5e 48 83 f8 fc 75 1a 83 e2 39 83 fa 08 7=
5 12 e8 1b ff ff ff 0f 1f 00 49 89 ca 48 8b 44 24 20 0f 05 <48> 83 c4 18 c3=
 66 0f 1f 84 00 00 00 00 00 48 83 ec 10 ff 74 24 18
> RSP: 002b:00007ffe52c85930 EFLAGS: 00000202 ORIG_RAX: 000000000000002f
> RAX: ffffffffffffffda RBX: 0000000000000000 RCX: 0000000000473802
> RDX: 0000000002000000 RSI: 00007ffe52c85a50 RDI: 0000000000000008
> RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000000
> R13: 00007f6f13cde010 R14: 0000000000000007 R15: 00000000004d9480
>  </TASK>
>
> Fixes: 8f0b3cc9a4c1 ("tcp: RX path for devmem TCP")
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>

Reviewed-by: Mina Almasry <almasrymina@google.com>

--=20
Thanks,
Mina
