Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617538;
	b=4IVzZMLumGcOf90TaUpfHbDrIc7rbL4sR6102O0XqdNcv4ukiWzVk35Ihc3DQDRkqitW
	 HwTGi+XD3sGvLIsL3th5Hmuw++A6uqGial6wIavEm3mXRvEE7Inbzw7+uJDTnjnKQb+JJ
	 2J/pIW5wGkkkDyTCKsCfempVlIGCuQYiM1Ez3x3BxACba2AmFZ7hhTBC4oYlBCX2A/AKA
	 vziCLc9pV6D3NYxW84epMs9a0ESRcvUgbeWnukXyho1CuHMlu3zpDwvV224xybLkOowgm
	 OuxJTQoUsO7SIOgImA2SAdt2vWo8IJNuZLQKylktc8Ytwx8t+ZsrkLJ9ZJqzq+El/rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
	b=khfA1QCOgN/Xu4uud1BZs0HNqGRkrlzKGNkQWXktR6uBYF193t222CyHsd4/zxBCJhBK
	 l1TOKyNRI+q4F1LY17pDhAvYbXRUXaofARc5oXPr6Z8Puymd/+J+YLWVpwGLpz+l33gRf
	 hCL5XZIGMPdzjgRJk27zb0T+HYOA2qSu6yWENXHbD0+a5j7Q/LmAjbUKuHHof16r+CYxx
	 2dNNnkSCm878pW5V8uadGP6eX+/ckqwJLtaZKf+uLK3+xikAHIQV5JcV/nobtLHDLWu0c
	 s2rzMTO5ug/j7Qav846SpScdMGSn46utTzXPeFvErI4borQOEcYnBE31pUa+rJxYDWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXvA6bPc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85072606A69D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 04:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85072606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXvA6bPc
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d60183f9so3442999c88.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 20:25:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617537; cv=none;
        d=google.com; s=arc-20260327;
        b=LpSV3Lu7rsUUNm4mInn3g04dNA0KcIoxcHYJPnp458Z54Ct/NFU4NjTpNyEUMVTQW6
         f3MNrvQ6DqlseJb+lXpvXlyzy2lKS22PjLEdjUonW5kmOPfDEyYR+z4Iw3KoWGDxChLM
         YTPcEVzkWIwB7tXrtgAGUdahla+j9qyvIQ9q/7Mn34Tyz37rCKm7LIMiab1CNctzcZVi
         QX8DGLwlHBd/Y0DHG+5SUaFT94HKU3c+hlvrZi8jO3iiS6M0Zif1dMMBCeeAEq4Az86R
         Hb28uL+WMbb9pWwZEp9E+14/8cJ8WzGcADVEwf87zZB0kKY8CxJ/pvWqfbPLm7pIB3rK
         y25Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
        fh=0f0IjjG8mjrd7JE0D1oXCOXN3OdTiotzIL2OZ27KGZk=;
        b=JviWY/loO881G29c34adteNJFXUgjdva4+ZO7b0jadg+gq93/ozfqPB4bGGn0kfBZf
         wc44bE/vDSsKk92c9AFdaJYzRRB38S8a4isYsLPQHT/IScBkdL+zgb1Agw0Y4Kc1XVRI
         7n34ZrYwwwDsVzTvVZPAFM4JikEs54X1O0tfrk+26cAjRld0efLCVNh0juTZX/tnV6hc
         X4mH/1SplrCx+VHDVTrFeKO0a8MYUerOzXVAdVblzGN4bgam3pIy71PhG/wkWdyra4cF
         /LzTf69zX2kxpUAbWfpXADgYVIRZ281JxIbOENs7U2v59XMdbK3UY3DUrPLWfoeBTUHQ
         oDFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796617537; x=1797222337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
        b=RXvA6bPceZsB7bpP6iJCncRcnOP0+dBF3Z4gxRfaEHqAnwmaPxBVvrokndHITQpI9Z
         VnkG2cAWxZcekZl5Bk3IJZ183fKz4B0fQMgAnEEzXYuwR7Nn477gfvdtb9Aq6bHEz361
         RxLSxeDYapU2VR1SXV+EqLuVa4tobkN07m5aO3KUFbzalw7v2bjvHrckjIX8XBh1LTsE
         rem45pnBSVEM7NM6fkgz76SgK2ICSAwxi+vsCrKgNBtYzo3yzxDZ7S+qfbDVETWSp2SG
         B+TcgOpB6TIpAZ9fB6bCGASq59JQctSMZXjkX+s1FbD+4FnI9JVLl0I/CFYnLdoU1YDd
         Yy+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617537; x=1797222337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
        b=dxY3P5AmDWdJmsb9jg88ZIZ0eN9mls96XEdxwxxBhb6SP5r0guRS2QteOkRKP7+ocf
         1gsumOckm5M4My7p7ubqDB/TIV/FiwJSxDlwSK0iEyca3pWCbFVs72qVvNeYEXF3eaEu
         //m5T4uyuOLvQKCRQdtb8yGKHsCQMa1oKdvOEwi18t1p7WCqW35LDu5+595VtDdFApey
         efEA1gzNMG2Ag52IPED3FeUCl2EY4sc/7yfJ7KxC82MFa5EoBrLOEJgY+Wn0+BFZcvNf
         bBHEGHBgMPHI2JHR86Oq/Mx6FOOwN0K/9VsNdtcKlJaacYV/IrXjalgIs5pHfdIV8wK9
         4BIA==
X-Forwarded-Encrypted: i=1; AL+hErGlGLsR+J6iUFS0AY+pxp1/vZevrSJRbk/0Jmh3xDYjMStD7gbk7gVe1KOLWYpZy3I/BzIFAHU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/i7hRkgXEu6yk3asy+8sJuTPhq6gavYPN7C9aZM/9QccShbljO
	qjHVcV0ltxmolO2fGfA1DHzmiiQlc16iTtrQDJOmubLcTYcG0QC7qMs/FCIDK5QzQdeIKgMtHbE
	VKCN+2NRoVWOvWCWaDWoq7caDAr484DZJOeY+Wgbn
X-Gm-Gg: AZFdTZf1r3Bq0Z2Cw43kb7saYygLukU3tNqYoWRRB4ESmSfcGisQ8rmdmqbKl5WXFlg
	EHaHE1yCX2I+OvIQCf+v2/UK4icxEdEVh0LoRFX9jSH987fgkp22A4InsRcCUSb1gAkgcXoB3xV
	UeFBympHU9F+3+N4FMo6oapkBRUf3whUiw/VbrRXpLjLGWkIvjE5SPxX8UKTlqiaeZEvn3lqSsk
	QJ+2wVcTMWSz7tPTmRb7hVIB23YLVcxm8aFNhK2xCZxgtLzh2osS1TQ5Q7gFX86CL+ucdzicO6M
	nkNd05F/oaVgMhKvUjgSqQ4SZ+4sxTHj579EdR+nhJfnJUWpAb7y5M12B0uIvPw9BHdg3AjejBu
	/Tfwu6gNjVPjxcW9IUQXHHvOPAd7h3tqCcHVDLZY1iHj+xue4aBd6E24F1yvEJHckKYJhNTSmCv
	iWvfPPTCGM93aZVvOnfU/afsikJWd4vRNJ3ckjzkxSTF6+nRHY
X-Received: by 2002:a05:7023:e4b:10b0:1b5:25e:958d with SMTP id
 a92af1059eb24-1b5d705e2d9mr9337064c88.5.1796617535851; Sun, 06 Dec 2026
 20:25:35 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205172057.53933-2-bestswngs@gmail.com>
In-Reply-To: <20261205172057.53933-2-bestswngs@gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Sun, 6 Dec 2026 20:25:23 -0800
X-Gm-Features: Aa3M54olAiuvu5Kn4DQQ57avolOIU92zW0RlAhHlijRv2hG1ZW6E9JtPlnPdLY0
Message-ID: <CAAVpQUDV5kNyQbcQk2RsOeR5h8xJiQMo0yEdU-2cvXpoaKxcsQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: init sk_refcnt, sk_state, sk_bpf_storage on clone
To: Weiming Shi <bestswngs@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Xin Long <lucien.xin@gmail.com>, netdev@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-sctp@vger.kernel.org, bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, 
	Xiang Mei <xmei5@asu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 9:21=E2=80=AFAM Weiming Shi <bestswngs@gmail.com> wr=
ote:
>
> sk_clone() allocates newsk via sk_prot_alloc() without __GFP_ZERO. With
> init_on_alloc off, sk_refcnt, sk_state, and sk_bpf_storage are
> uninitialized in security_sk_alloc(). sock_copy() skips sk_refcnt and
> calls security_sk_clone() while newsk is still half-initialized and
> newsk->sk_bpf_storage still points to the parent's storage. Early BPF
> hooks can call bpf_sk_storage_get() on newsk. It shifts by sk_state in
> sk_fullsock(), dereferences sk_bpf_storage, and calls
> refcount_inc_not_zero(&newsk->sk_refcnt). Uninitialized sk_refcnt can
> cause early free after sk_clone() sets it to 2, or refcount saturation
> and underflow in sock_put():
>
>   refcount_t: underflow; use-after-free.
>   kernel BUG at lib/refcount.c:37!
>   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:refcount_warn_saturate (lib/refcount.c:37)
>   Call Trace:
>    <IRQ>
>    bpf_sk_storage_get_tracing (net/core/bpf_sk_storage.c:261)
>    bpf_prog_f686ef25e9cfe862_skst_fe+0x83/0xd3
>    bpf_trampoline_6442635922+0x4c/0xb4
>    sk_filter_charge (net/core/filter.c:1255)
>    sk_clone (net/core/sock.c:2594)
>    inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
>    tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
>    tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
>    tcp_check_req (net/ipv4/tcp_minisocks.c:934)
>    tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2173)
>   Kernel panic - not syncing: Fatal exception
>
> Initialize sk_refcnt, sk_state, and sk_bpf_storage in sk_prot_alloc()
> when __GFP_ZERO is not set. Remove the conditional refcount_set() in
> bpf_sk_storage_clone().  Move security_sk_clone() out of sock_copy() to
> after the clone is initialized and before it is exposed: before
> security_inet_csk_clone() in inet_csk_clone_lock() and
> mptcp_sk_clone_init(), and before sctp_sock_migrate() in
> sctp_clone_sock().
>
> Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM progra=
ms")
> Reported-by: <co+c4bff1ab7d214997@bugs.sh>
> Assisted-by: LLM

This tag is obsolete.


> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
> v2:
>   - Move security_sk_clone() out of sock_copy() into inet_csk_clone_lock(=
),
>     mptcp_sk_clone_init(), and sctp_clone_sock() (Kuniyuki Iwashima). Pla=
ce
>     it before sctp_sock_migrate() in sctp_clone_sock(), since migration
>     already exposes and unlocks newsk via assoc->base.sk.
>   - Document the caller requirement in sk_clone().
> v1: https://lore.kernel.org/netdev/20261202185641.4035600-2-bestswngs@gma=
il.com/
>
>  include/net/bpf_sk_storage.h    |  7 +++++++
>  net/core/bpf_sk_storage.c       |  7 -------
>  net/core/sock.c                 | 12 ++++++++----
>  net/ipv4/inet_connection_sock.c |  1 +
>  net/mptcp/protocol.c            |  1 +
>  net/sctp/socket.c               |  2 ++
>  6 files changed, 19 insertions(+), 11 deletions(-)
>
> diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.h
> index 2926f1f00d65..6435c319ef11 100644
> --- a/include/net/bpf_sk_storage.h
> +++ b/include/net/bpf_sk_storage.h
> @@ -29,6 +29,10 @@ struct sk_buff;
>  struct nlattr;
>
>  #ifdef CONFIG_BPF_SYSCALL
> +static inline void bpf_sk_storage_init(struct sock *sk)
> +{
> +       RCU_INIT_POINTER(sk->sk_bpf_storage, NULL);
> +}
>  int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
>  struct bpf_sk_storage_diag *
>  bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
> @@ -38,6 +42,9 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_diag =
*diag,
>                             int stg_array_type,
>                             unsigned int *res_diag_size);
>  #else
> +static inline void bpf_sk_storage_init(struct sock *sk)
> +{
> +}
>  static inline int bpf_sk_storage_clone(const struct sock *sk,
>                                        struct sock *newsk)
>  {
> diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
> index 1c59300af05c..02203b89e16e 100644
> --- a/net/core/bpf_sk_storage.c
> +++ b/net/core/bpf_sk_storage.c
> @@ -164,13 +164,6 @@ int bpf_sk_storage_clone(const struct sock *sk, stru=
ct sock *newsk)
>         if (!sk_storage || hlist_empty(&sk_storage->list))
>                 goto out;
>
> -       /*
> -        * The maps lead to newsk as soon as an element is linked, but
> -        * sk_clone() sets sk_refcnt only later.  Until then it holds wha=
tever
> -        * the slab object held before: no reference can be had yet.
> -        */
> -       refcount_set(&newsk->sk_refcnt, 0);
> -
>         hlist_for_each_entry_rcu(selem, &sk_storage->list, snode) {
>                 struct bpf_local_storage_elem *copy_selem;
>                 struct bpf_local_storage_map *smap;

Why are these churn still needed ?


> diff --git a/net/core/sock.c b/net/core/sock.c
> index 5675053625e6..a4c0075aa4c4 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c
> @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const struc=
t sock *osk)
>
>  #ifdef CONFIG_SECURITY_NETWORK
>         nsk->sk_security =3D sptr;
> -       security_sk_clone(osk, nsk);
>  #endif
>  }
>
> @@ -2283,6 +2282,11 @@ static struct sock *sk_prot_alloc(struct proto *pr=
ot, gfp_t priority,
>                 sk =3D kmalloc(prot->obj_size, priority);
>
>         if (sk !=3D NULL) {
> +               if (!(priority & __GFP_ZERO)) {
> +                       refcount_set(&sk->sk_refcnt, 0);
> +                       WRITE_ONCE(sk->sk_state, 0);
> +                       bpf_sk_storage_init(sk);
> +               }

Same.


>                 if (security_sk_alloc(sk, family, priority))
>                         goto out_free;
>
> @@ -2507,6 +2511,8 @@ static void sk_init_common(struct sock *sk)
>   *
>   * If @lock is true, the clone is locked by bh_lock_sock(), and
>   * caller must unlock socket even in error path by bh_unlock_sock().
> + * Caller must call security_sk_clone() once the clone is initialized
> + * and before exposing it to concurrent readers.
>   */

No need to add doc.

---
pw-bot: cr
