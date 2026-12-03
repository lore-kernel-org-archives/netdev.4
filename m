Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796318371;
	b=jeO7AFsj7wcqzVWOBVtcYlhmMYxP/axhBinMW2z851Fr8K8XI8lfBsxv0nW6iySqziiY
	 dPb25X4A1lqIkA12c+ROs683EyN/ti185uqcAnPj8uiFuwIrEON7J7MEJo/N5+7tifohD
	 yQXm7R8vTzbkvBlPL6uj4o6f3tSyKHKY1wYEdPC0v73DcsT06FQs00JUuIjSabkWq/BH+
	 VdgsKw1y9QEggBuww0gQ1MBCjejpKfWsic34Encjvq0hz5tEqyndqqRp4c7/KVd9HmLQ5
	 02X8YhBer6ilZNUbAqEz7aUGIvNAbxrPn/EXOvgdcgi61Sy6S1P7XdoqmExx37UH9/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ul5Pc4h41eekfATqJhX0akNvXAWluhKWQIi+rG0bcqc=;
	b=gV8m7zBly+eZ4LtfhME2ac9ikPdmc+q9tUGuA0KyMPTAzI+/57OhuI4C7VVLC0PQEzyN
	 UFw5fBj4W3dgpTT1xof88/7isYHRyvRD90+k/hFNFnudDb51J35uUn2/vSkOOb++XSZPI
	 NehNvukI93/OVpRk/D24ShSVwRi/Hh7sO7riaaKvBSXRm3mt1WSbEcUZt4/t+31l06FwS
	 EFNIjAPgqPCfSgV27lsqKculcFxUBlf4Z1bnce4bofn8txj3pku/bRj2lsizleHwssgSy
	 iRTE0McXHx31yiOxeaGti+ld2B6eTE6efuegbg2jrn5tzYzWwVxdSHbd4cQLibDAFsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVaKVRbt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B44F606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 17:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B44F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vVaKVRbt
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso15852266b.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 09:19:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796318370; cv=none;
        d=google.com; s=arc-20260327;
        b=FTzOan7fb5qzJf3l40KKSACFukYGAF6pdJdWzKL+9G6Ua99+KQg20cHEE+JwTPS+pu
         UA25iTGHG5grX4AELZ6ioJpDDevlKEhQUz+Zqh35dRG6zq40VvlY7dBcIsaKI+aQb2f9
         9FSITc18S7Fc6mz2RAhM4YqybeSJKMnzpUzC2110jpmc4/eNs686F2jM0DUhV0me3iAy
         e/yKh33QrSSuvv+JNtQXP5oeSpdpDvpGBqlIYV12jqcxx6v1MR/4JzLk0TM3ndbttNyn
         gu3z7M999vVrhyxCcNa5PCay1KgF22gYo7mIAfmXFs9D2eIt+iiRvXGED4qa1deijMRm
         qJJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ul5Pc4h41eekfATqJhX0akNvXAWluhKWQIi+rG0bcqc=;
        fh=kaZ2NH4TNctpX/hm9QRwKp69rQFVs3DlKXSXqdQGzyk=;
        b=Y6VI8cUTklC0QBK0cGnnaq1C4+TYND9Y9LChsNyo0fqzmIrLEKEBevLBc+6RT/2VFf
         AvhPLhxleS8/3z2CHXEuMzAzhWyJu+tnEk8LpVUyvEXDV1wjUBvKtNPJm7I1577NfHD/
         qe/pDlzU+shBr4dz6g2oPMYBz84nREm7K3rfrTNZ7ZdXsbsxj6CCVcD4i+Go2yvlEJEc
         UbMxr7RtCo7AEiknQfQKFcZTxzQWlKsO7smn6Su0iEC2C+rLVEKH/YXfKq/1L6wyfFIw
         4vzrJQhQdgs8vj2duP+WcIch1PazHGg6rH2K4ApD/y1bDjXR/BqOscjiymZG+7Gwd0xH
         l4Yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796318370; x=1796923170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ul5Pc4h41eekfATqJhX0akNvXAWluhKWQIi+rG0bcqc=;
        b=vVaKVRbtCLL3W4v5RglkdIOuXNjnXoadX0K9JYzGhvaDRg+/zfAJL9p838EqCByz0+
         v9rmzhLN6+OBDb4kbqzH3Y1wiY3cdMhNfjw8xRY65rTFS6Egp4fVxaW00KdsVMZEd/lw
         Z+NPn7mg9s+RVEXmSn1UKBhlgIbP/66BdtvP1XvJJdC3FQ4c+gbD8KqHxDt6zyt8Pf92
         pcbkKFrUUqLTMp2MhQ4Kf7Dw7hMpzVpIaSgV67bPQ/2mdkdU80CvvS3sfhFNlhBEqAz1
         I6ttALat2SBV+0xpISU2VvLZoK0bhYo9J6aM9Yuvuo0/mhDwKLbmTLXtuljBj4qjZBGm
         sI7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318370; x=1796923170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ul5Pc4h41eekfATqJhX0akNvXAWluhKWQIi+rG0bcqc=;
        b=mdKHkuoFDcQ+x+MqCsvisLCysNowtDJI/7jBMlp2qoKNMLVWggfammkjM1czdvCocb
         msbJmqXeuRwbt22BQD21TXQ/+oHFZfEHBQqupBnpPY/MQCGAevfJJLgveVbxifvHCaUV
         bIOapLFd5IC2YlZqFVpJTMEtVlDo9sOrZQumBr+LWgylb1V606t8Lvsg4x1eKTu83hmn
         yzMs1y8GdBtA8+SICWMAjm4KhcmIcuk6k0c4/6EuqryrVUmdGFKR7ndfBsJAjA7/Pyg0
         /9z4pMpGRUJCfMdeJ1zxujLo5i7zEkfaxXwP0HbGnuOaL7uxvVtYFSeeQF8eMsGVmpfc
         /w3A==
X-Forwarded-Encrypted: i=1; AL+hErEy0ErYK8zTGXtY2bfZmeZTyy1HPDEIx98yFkV5caHTydb6iEn0CklMxgyTsg3gEJy71bJQCLg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fx7dhTaPMCMi35mmVfe/b24Slq30t0YAwZPt1jk4rnEfY7xKM
	S8kbV+Qc7ww07Ytyp8diDFlNzBEEuMlm4P6uGIFBVomEULhL48mDLtY437SjfGkKRzjhRYNompZ
	5ASynIhbMNKFJoEYyQ2h5X1P0T8H0aAQ=
X-Gm-Gg: AZFdTZfgH6PuctmLqSOhA2l0NsmTJnvyzD9oo6YpzyDK4GgFT28MwcRQdz3aOHICovP
	d73hKKTiX9v0gbldSc1S0Hb2W7KfEX5KVSGpZ6sDlmbCs+tiN2ws3tRXGGseOEtPigi3TR6emty
	e6ABOet1p8k+tOrUl0gtRdDzQz5udt4aPrIRs2zRoQg3zvk/j+xPH6ik+Av8LturMBucq6KrLJq
	tglZxdz/7LUD6rHovd6nfFLma9iFQGKqSSur+rqjoIKvfUrDjZlWQu3U6oZ0jKw5ZmxnqvtUEs0
	n0CYpZp2rY0GInCY91SmUtGZYcCzciGbUzuayle4A0gp7ID8IeVgc3hsZEMb95/fF7iimWk9gFx
	j207Qv/PUyxTXvQa5iZGRI6qKdj5s5+f0XdRd1/PU69hGVOiagLHSchNlAnBdpLJClUodQw==
X-Received: by 2002:a17:907:3e04:b0:c52:4e38:5a8 with SMTP id
 a640c23a62f3a-c524e380747mr170920066b.26.1796318369551; Thu, 03 Dec 2026
 09:19:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202185641.4035600-2-bestswngs@gmail.com> <axC67g5oniWxSE4f@google.com>
In-Reply-To: <axC67g5oniWxSE4f@google.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 3 Dec 2026 09:18:53 -0800
X-Gm-Features: Aa3M54ou7YenMbxXiZnyXn9eJRvlu-aigLvIZh2RIHI3I9Jj5lxRk9M5CoP5oGU
Message-ID: <CANgPUi1RY_h1A7x4qv48=9DkUjCVii4wPFngKDL=p=9uh2sBUw@mail.gmail.com>
Subject: Re: [PATCH net] net: init sk_refcnt, sk_state, sk_bpf_storage on clone
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, co+c4bff1ab7d214997@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Kuniyuki Iwashima <kuniyu@google.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=882=E6=
=97=A5=E5=91=A8=E4=B8=89 16:47=E5=86=99=E9=81=93=EF=BC=9A
>
> On Wed, 02 Dec 2026 10:56:42 -0800, Weiming Shi wrote:
> > sk_clone() allocates newsk via sk_prot_alloc() without __GFP_ZERO. With
> > init_on_alloc off, sk_refcnt, sk_state, and sk_bpf_storage are
> > uninitialized in security_sk_alloc(). sock_copy() skips sk_refcnt and
> > calls security_sk_clone() before newsk->sk_bpf_storage is cleared. Earl=
y
> > BPF hooks can call bpf_sk_storage_get() on newsk. It shifts by sk_state
> > in sk_fullsock(), dereferences sk_bpf_storage, and calls
> > refcount_inc_not_zero(&newsk->sk_refcnt). Uninitialized sk_refcnt can
> > cause early free after sk_clone() sets it to 2, or refcount saturation
> > and underflow in sock_put():
> >
> >   refcount_t: underflow; use-after-free.
> >   kernel BUG at lib/refcount.c:37!
> >   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> >   RIP: 0010:refcount_warn_saturate (lib/refcount.c:37)
> >   Call Trace:
> >    <IRQ>
> >    bpf_sk_storage_get_tracing (net/core/bpf_sk_storage.c:261)
> >    bpf_prog_f686ef25e9cfe862_skst_fe+0x83/0xd3
> >    bpf_trampoline_6442635922+0x4c/0xb4
> >    sk_filter_charge (net/core/filter.c:1255)
> >    sk_clone (net/core/sock.c:2594)
> >    inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
> >    tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
> >    tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
> >    tcp_check_req (net/ipv4/tcp_minisocks.c:934)
> >    tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2173)
> >   Kernel panic - not syncing: Fatal exception
> >
> > Initialize sk_refcnt, sk_state, and sk_bpf_storage in sk_prot_alloc()
> > when __GFP_ZERO is not set. Clear nsk->sk_bpf_storage in sock_copy()
> > before security_sk_clone(). Remove the conditional refcount_set() in
> > bpf_sk_storage_clone().
> >
> > Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM prog=
rams")
> > Reported-by: <co+c4bff1ab7d214997@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > Assisted-by: LLM
> > ---
> >  include/net/bpf_sk_storage.h | 7 +++++++
> >  net/core/bpf_sk_storage.c    | 7 -------
> >  net/core/sock.c              | 9 ++++++---
> >  3 files changed, 13 insertions(+), 10 deletions(-)
> >
> > diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.=
h
> > index 2926f1f00d65..6435c319ef11 100644
> > --- a/include/net/bpf_sk_storage.h
> > +++ b/include/net/bpf_sk_storage.h
> > @@ -29,6 +29,10 @@ struct sk_buff;
> >  struct nlattr;
> >
> >  #ifdef CONFIG_BPF_SYSCALL
> > +static inline void bpf_sk_storage_init(struct sock *sk)
> > +{
> > +     RCU_INIT_POINTER(sk->sk_bpf_storage, NULL);
> > +}
> >  int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
> >  struct bpf_sk_storage_diag *
> >  bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
> > @@ -38,6 +42,9 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_dia=
g *diag,
> >                           int stg_array_type,
> >                           unsigned int *res_diag_size);
> >  #else
> > +static inline void bpf_sk_storage_init(struct sock *sk)
> > +{
> > +}
> >  static inline int bpf_sk_storage_clone(const struct sock *sk,
> >                                      struct sock *newsk)
> >  {
> > diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
> > index 1c59300af05c..02203b89e16e 100644
> > --- a/net/core/bpf_sk_storage.c
> > +++ b/net/core/bpf_sk_storage.c
> > @@ -164,13 +164,6 @@ int bpf_sk_storage_clone(const struct sock *sk, st=
ruct sock *newsk)
> >       if (!sk_storage || hlist_empty(&sk_storage->list))
> >               goto out;
> >
> > -     /*
> > -      * The maps lead to newsk as soon as an element is linked, but
> > -      * sk_clone() sets sk_refcnt only later.  Until then it holds wha=
tever
> > -      * the slab object held before: no reference can be had yet.
> > -      */
> > -     refcount_set(&newsk->sk_refcnt, 0);
> > -
> >       hlist_for_each_entry_rcu(selem, &sk_storage->list, snode) {
> >               struct bpf_local_storage_elem *copy_selem;
> >               struct bpf_local_storage_map *smap;
> > diff --git a/net/core/sock.c b/net/core/sock.c
> > index 5675053625e6..8ae7b6391cd1 100644
> > --- a/net/core/sock.c
> > +++ b/net/core/sock.c
> > @@ -2260,6 +2260,7 @@ static void sock_copy(struct sock *nsk, const str=
uct sock *osk)
> >                     prot->obj_size - offsetof(struct sock, sk_dontcopy_=
end),
> >                     /* alloc is larger than struct, see sk_prot_alloc()=
 */);
> >
> > +     bpf_sk_storage_init(nsk);
> >  #ifdef CONFIG_SECURITY_NETWORK
> >       nsk->sk_security =3D sptr;
> >       security_sk_clone(osk, nsk);
>
> Simply move security_sk_clone() to the end of
> inet_csk_clone_lock() and before security_sctp_sk_clone().
>
> Passing a not-fully-initialised socket is too error-prone.
>
> ---
> pw-bot: cr

Thanks for your review. I will send v2.

Best,
Weiming Shi
