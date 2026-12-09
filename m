Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818229;
	b=E1hJ2GsaavB/LPH1TDAbCCptvVax28g39379fOdJUK92Zm3pX3spgMpxYpka5TEoDZDx
	 /h1yabaAC3Dfhw82s/w/li6glUroboa852ZVDfjxkU7viL3JotD/kQqrSoeP0stjHZgf4
	 ZI1RaPBz+NgL24I/FChqZvLoayhRuuUWzEUBeDs+pq6PwaEVSni9doznSzKlBIxeYZRL1
	 oC0F6+juXFElhL6bjGA2ceq2+cgiYAxBJGQECqZTuPj9wezzLZRvyky1gW6Bg0CrW+CNx
	 XFZ75VHOmzMa9udiKGfLaTT1hhqk9GK2Ln0UNLCF/BiS89zacQ4LpzJCT8X67NU2MVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=K01hsHxgi5Qg5R0YEX5CZKFCSLW0/AbCxlk1kh7zDDs=;
	b=3zNLWhOmYbHK63lxlYa9iXhcps0DVamgKRXjcUxjuxuj0V3SF/PAIZtjgSrrhOlT8S4V
	 smqaXnjel156p0sXqTRn/wZBGvqK4yGCbrjHGk9M3+7g3y2HcFj8C1uJaANEwTkKMwMN9
	 XWtMZ5kMhJYRQPpXX9KxqTUevNJc1SzONpH2K05i2+ejZuMDIPjrQO85niHpgj9Pu2/BM
	 1MVHQ0Z7YGS69x4GntSGll7HBKrHoNhZQu4XpjXEm0msb2C/huJPtoseAr+NX/fVHJsS/
	 fu+zpIDZimB1owxOQ7grDFdygdjNuNfppGsUt9pCIgQMr59uLFd69JNyempl1lTr+AA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=Eu6nx2WI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEF0606A32F
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEF0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=Eu6nx2WI
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so671945e87.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:10:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818227; cv=none;
        d=google.com; s=arc-20260327;
        b=ppuQ0dlZeLmwsBpTmkJ8t8m8GZWAYEY2gWshjK8PvCfuO8X+mDPiM9iyPPEP9PnTM1
         NYq5RPb5Qjz7ygWzqPtNbHnLG050LdIWelPbetuE0QgJC6rR5LTqRHZ2T4VXNhJt/8t3
         kGiKKwQTSy2t8x/JJGUpgycs3KlIBMYkvEAo4YMPgAAmWyZU/2R7G4CkOZXIN0uKMtBz
         ANg3m/abQ8TZEYNGoWz0w8OFpeMA7PI5W1mdY25Fu/Gm21VTYwzMcOC/wKh5I2YMJXHS
         as1VAnrVqQelWtiMcTeI5R66P62/eLW2WWY2UdIzQwsE84rmdGoHB5FZ/FFvqqQKQQbv
         FMkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K01hsHxgi5Qg5R0YEX5CZKFCSLW0/AbCxlk1kh7zDDs=;
        fh=OOBJ7G7X//RiWm13AZincZepRfUD/xqUVsN2wGzNnP8=;
        b=lOXcL6bL80OK4c2rsIFMKBlQ4gHrHR8fB3BT6JVghNv9iupVOIJ/aTSkKX0ln1oY4D
         q6WUdCtThqaA/u0UDQRsnLPZFUtbvul/KtPd7OVzEy5SSf1sl/0kzdhe/23JzlOVFNbA
         iilUt0kkxqAmNDPnmDoisK+zearlNL9zgOBMCsnFUpJNoGKusKPqv9WErImmQIHXwvhC
         x4ZYLaWYwJcHrDL1+UgWWNTppBE8Mj4gzETlXwSTomS0Zzdrtfmr/2Y4wh9iv4O9AXJL
         UFkA2/kErgUmsoKnjP8pkz7+b7vQvTr7rFlsGbteLDZ5JRLb42+IyMecwu/SYpgkYB5u
         VTHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1796818227; x=1797423027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K01hsHxgi5Qg5R0YEX5CZKFCSLW0/AbCxlk1kh7zDDs=;
        b=Eu6nx2WIdvEcEtgMpZDjWdT/2BYps0pIjVS6HfvO1yceOXlAWshCbcQoCwJoNNqK1V
         g5wZcl+7YsyVZUS2+oGQs8s0SNK8bwGmC2q9prF09IBCogrmvyKzKwSjuyuvUe00YB1V
         kQHWJg+pXcMyT2gP/EqdvrM9DLBPksnE/++oq6pm4qWTfDscekQODK6HHwSJAwoq1fUS
         mQ4fH/EdjHDBpEGAoM2qkVZ3PXhHTRQ2sA4OfWhcqWoncxBp1ZdR9BbUmjVcQ7uBmpJD
         jIO8M0eFmGEr1q/ycvz0y3CKBa3hM2CrphKMhnpH/vsZFTPP4dgQUkew5w6l8igFanXm
         z5Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818227; x=1797423027;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K01hsHxgi5Qg5R0YEX5CZKFCSLW0/AbCxlk1kh7zDDs=;
        b=VOMeMJy+09q3r+6RVjsCBZpAZ1ZuuHR1jnYgavbKgwmxwk8ElUhGTxQpvz5rpvagCU
         OjUkykCkOnN9o6arqP8zwdsBMurykpJ/1lvpxrD0ZYhrG2z1iCXK8AUXy7/PgZueDdGW
         TVtayuU1ROPDNh7IeszNexfe8Uhsvl6mfTuHn9Lgrw8Jk1N+BQgnof+7Wd6oyXtQiyXv
         oGbAMuhJwEd+tQIMfvb03QmHRJx4WFZxpo/OCLYKTyGQTOQTjAaWTbYv4RO5W2Z6aTRf
         oDj5kLwBQobL3hX5S8LMLYA/ax16G/FBbxEe6UfO182YO5vCUsNj+1NiEEogzFh7AuDe
         QxgA==
X-Gm-Message-State: AB4q+uHbzj9/LMx5iBlWJRX5O2QXGFvbuhYy9eMBhD8/b6LQj/atbrNW
	FummpDjE4iufmNCyJoTDhbX9JP9RBd2a/6h9jTDqkr1eZDzFWSU+Xfia4GDmvrhwBbk6cxu2Oa2
	knmzEpBuBYZuAyzv56dkA0UpEDKakzs0tFpeQXtGWWes=
X-Gm-Gg: AZFdTZeXgJ4WuPJcfMhT9s0VUcB/PHRJuBavn/1UzwP6dUu/0exslv1NRWv+SSunmb6
	us8eVc7Qe44kQsfsfDI1nM7hRMSjOV9K1JbUAXanZ0Rr4VZOlVx6lIXfRjmDZ9jd7UiUuVDjiMW
	0iIVaP7a8RSBYnGfeka3u/xXVhu3inT9ATyImaEQ8erHbAoIlsyqyhKcczQkUGSc/g0hqnXrSMZ
	7Fxhp5qoDFY43betQFR/SVxEY5YqFZJCsOtCbwdV0SV/oWTg38gSB9QP1ij1cZzuC9VrC58mB+K
	0gwxhd3hlyAi1JfkX8FCc3e9MzEYrfzTf04rAdhDmgnlCWzPNiAr1Rnxq0hGSMdVBVdPGpkNer0
	Gz/jKct1o7j8HwUnUJrBWHqoFDnfDNpxDmQj0gjy2nnZJlNuB9V4LDU7KSGtZNnyhpzG1cSMZq7
	q1m9AOMHtxIRbqPCBj1gM0Sl6yMckfdg==
X-Received: by 2002:a05:6512:4017:b0:5bf:cea4:b26a with SMTP id
 2adb3069b0e04-5c3b4b7a7f1mr601324e87.48.1796818227304; Wed, 09 Dec 2026
 04:10:27 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <45ffb33a96ca45bcef39985177e420a206e0a4cd.1796043121.git.zihanx@nebusec.ai>
 <179644199314.3146.5014098859356358811@kernel.org>
In-Reply-To: <179644199314.3146.5014098859356358811@kernel.org>
From: zihan xi <zihanx@nebusec.ai>
Date: Wed, 9 Dec 2026 20:10:15 +0800
X-Gm-Features: Aa3M54rTcUqqGXnE9msQIpOcnmkNOIDBNNVzhXoBBZcv21RTu66rPmgFOUDPoKw
Message-ID: <CAANe3eQbDasxYR9Fb6P_sL7ih_Moy_aN_jgbkLtK0dX5Lcyh5g@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] net: kcm: document transmit memory budget
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-doc@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	rjethwani@purestorage.com, zirajs7@gmail.com, leitao@debian.org, 
	brauner@kernel.org, jiayuan.chen@shopee.com, runyu.xiao@seu.edu.cn, 
	tom@herbertland.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, vega@nebusec.ai, kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:39=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 4 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The new kcm.rst paragraph (lines 105-108) says the transmit
>   budget covers the message data, skb metadata and the backing pages=E2=
=80=A6
> - [Medium] kcm.rst (lines 109-110) says the limit for a message "is taken
>   when message construction starts", and mentions only that a later=E2=80=
=A6
> - [Medium] net: kcm: broken partial-wspace wait logic in
>   kcm_wait_memory()
> - [Medium] net: kcm: signed/unsigned sk_stream_wspace() comparison in
>   kcm_sendmsg()
> - [Low] kcm.rst (lines 108-109) says "A send that would exceed the per-
>   socket budget fails with EMSGSIZE." Two parts of the code disagree=E2=
=80=A6
>
> --
>
> net: kcm: document transmit memory budget
>
> This commit adds a paragraph to Documentation/networking/kcm.rst about th=
e
> SO_SNDBUF budget that KCM applies on transmit. The paragraph covers which
> memory is charged, when EMSGSIZE is returned, and when the limit for a
> message is captured.

Thanks for the documentation review.
>
> > diff --git a/Documentation/networking/kcm.rst b/Documentation/networkin=
g/kcm.rst
> > index 07778f29211c4..e64fd3c357730 100644
> > --- a/Documentation/networking/kcm.rst
> > +++ b/Documentation/networking/kcm.rst
> > @@ -102,6 +102,14 @@ greater than this limit a corresponding error (EMS=
GSIZE) is posted on the TCP
> >  socket. The BPF program may also enforce a maximum messages size and r=
eport an
> >  error when it is exceeded.
> >
> > +On transmit, the KCM socket's SO_SNDBUF also limits the memory used to=
 build
> > +and queue a message. This budget includes the message data, skb metada=
ta and
> > +the backing pages retained by page fragments, so the maximum payload c=
an be
> > +smaller than SO_SNDBUF. A send that would exceed the per-socket budget=
 fails
>
> [Severity: Medium]
> Does this match the accounting in kcm_sendmsg()? For each copy that does =
not
> coalesce, the whole page_frag has to fit in the message budget. The whole
> page_frag is charged whatever pfrag->offset is:
>
> net/kcm/kcmsock.c:kcm_sendmsg() {
>     ...
>                         if (!merge) {
>                                 if (pfrag->size > msg_space) {
>                                         err =3D -EMSGSIZE;
>                                         goto out_error;
>                                 }
>     ...
>                                 padding =3D pfrag->size - copy;
>                                 if (padding &&
>                                     !kcm_wmem_charge(sk, txm, padding))
>                                         goto wait_for_memory;
>                         }
>     ...
>                         txm->wmem_charge +=3D copy;
>     ...
> }
>
> skb_page_frag_refill() normally hands out a 32 KiB page
> (PAGE_SIZE << SKB_FRAG_PAGE_ORDER). Take SO_SNDBUF=3D16384, which gives
> sk_sndbuf=3D32768. Then pfrag->size is larger than msg_space
> (32768 - head->truesize). Wouldn't even a 1-byte send fail with EMSGSIZE?
> In that case the maximum payload is zero, not just "smaller than
> SO_SNDBUF".
>
> sk_page_frag() can also return current->task_frag. Earlier bytes of that
> page may belong to other sockets, but they are still billed to this
> message.
>
> On the merge path (MSG_MORE on DGRAM, or no MSG_EOR on SEQPACKET), paddin=
g
> is 0, but txm->wmem_charge +=3D copy still runs. The earlier padding char=
ge
> already covered those bytes, so they get charged twice. That is not in th=
e
> list of what the budget includes.
>
> The splice path charges the whole folio for each page that does not
> coalesce:
>
> net/kcm/kcmsock.c:kcm_splice_from_iter() {
>     ...
>         if (!skb_can_coalesce(skb, i, page, off)) {
>     ...
>                 charge =3D folio_size(page_folio(page));
>         }
>     ...
> }
>
> skb_can_coalesce() needs the same struct page, so each subpage of a large
> folio can be charged the full folio size. Can spliced sends from
> large-folio page cache hit EMSGSIZE at the default sndbuf?
>
> The accounting itself comes from the preceding commit "net: kcm: account
> retained message memory". This paragraph seems to understate it.
>
> > +with EMSGSIZE. The limit for a message is taken when message construct=
ion

Agreed. The current wording understates the conservative whole
page-frag and folio accounting policy.

The documentation will distinguish payload bytes from retained backing
charges and will state that a small SO_SNDBUF can reject a small payload
when the required backing allocation does not fit.

The accounting implementation will also be revised so that the same
folio is not charged repeatedly within one message.
>
> [Severity: Medium]
> This is outside the documentation change itself, but it decides whether
> the EMSGSIZE and blocking behaviour described here actually holds. What
> does kcm_wait_memory() do when wait_for_space is entered with some write
> space left, but less than min_space?
>
> kcm_proto has no .stream_memory_free, so sk_stream_memory_free() is true
> whenever sk->sk_wmem_queued < sk->sk_sndbuf. kcm_wait_memory() then
> takes the vm_wait backoff path:
>
> net/kcm/kcmsock.c:kcm_wait_memory() {
>     ...
>         if (sk_stream_memory_free(sk)) {
>                 current_timeo =3D get_random_u32_below(HZ / 5) + 2;
>                 vm_wait =3D current_timeo;
>         }
>     ...
> }
>
> That path looks meant for a failed page allocation while socket space
> is available. Here the socket space is the problem. wait_for_space in
> kcm_sendmsg() needs sk_stream_wspace(sk) >=3D min_space, and min_space is
> pfrag->size, the folio size or SKB_TRUESIZE(0). The wake condition
> (sk_stream_memory_free(sk) && !vm_wait) stays false until vm_wait
> expires, so sk_write_space() from kcm_write_msgs() can't wake the
> sender. Once vm_wait is cleared, the loop exits with err =3D 0 even
> though wspace is still below min_space:
>
>                 if (sk_stream_memory_free(sk) && !vm_wait)
>                         break;
>
> kcm_sendmsg() then goes back to start, lands in wait_for_space again
> and repeats. With a 32 KiB page_frag that covers any wspace from 1 to
> 32767 bytes. Doesn't this turn into a poll loop with sleeps of up to
> about HZ / 5, rather than a wait for write space?
>
> The shrink case looks worse. Suppose sk_sndbuf was lowered so that
> txm->wmem_charge < sk->sk_sndbuf < txm->wmem_charge + min_space, and
> another message is still on sk_write_queue. wait_for_space only checks
> min_space against the captured limit:
>
>                 if (min_space > kcm_tx_msg(head)->sndbuf -
>                                 kcm_tx_msg(head)->wmem_charge) {
>
> kcm_wait_memory() only aborts when txm->wmem_charge >=3D sk->sk_sndbuf.
> Neither check fires. The sender keeps looping even though min_space
> can never fit in the current sk_sndbuf, and it does not get the
> EMSGSIZE this paragraph promises.
>
> Should kcm_wait_memory() be given min_space, wait until
> sk_stream_wspace(sk) >=3D min_space, and check min_space against the live
> sk_sndbuf as well as txm->sndbuf? That fix would presumably belong in
> the preceding "net: kcm: account retained message memory" commit
> rather than here.

Agreed. kcm_wait_memory() currently waits for generic stream memory rather
than the requested minimum. This can cause repeated timed polling when
positive write space is still smaller than min_space.

The next code revision will pass min_space through the complete wait path,
require enough live write space in the wake condition, and return
EMSGSIZE when the current sndbuf cannot satisfy the request.
>
> [Severity: Low]
> Is "per-socket budget" the right term here? The commit message calls it a
> "per-message SO_SNDBUF budget". EMSGSIZE seems to come back only when the
> message's own charge would go past txm->sndbuf - txm->wmem_charge, or whe=
n
> the message is the only thing queued.
>
> When socket-wide write space runs short, kcm_sendmsg() goes to
> wait_for_space. It then blocks in kcm_wait_memory(), or returns EAGAIN wi=
th
> MSG_DONTWAIT. kcm_splice_from_iter() also returns EAGAIN in that case:
>
>         if (charge > sk_stream_wspace(sk)) {
>                 *min_space =3D charge;
>                 err =3D -EAGAIN;
>                 goto revert;
>         }
>
> SOCK_SEQPACKET behaves differently again. If the budget is hit after some
> bytes were already copied in the current call, out_error returns a short
> count with no error:
>
>                 if (copied)
>                         goto partial_message;
>
> EMSGSIZE then only shows up on the next call. Should the paragraph mentio=
n
> this?

Agreed. The documentation will use =E2=80=9Cper-message budget derived from=
 the
socket's SO_SNDBUF=E2=80=9D and will distinguish it from socket-wide write-=
space
exhaustion.
>
> > +starts; changing SO_SNDBUF does not enlarge an already started message=
. Set
>
> [Severity: Medium]
> Is this accurate for kcm_sendmsg()? The limit is captured when the head i=
s
> allocated:
>
>                 kcm_tx_msg(head)->sndbuf =3D sndbuf;
>
> The accumulated charge is also checked against the live sk->sk_sndbuf in
> several places: at the top of the copy loop, after sk_page_frag_refill(),
> in wait_for_space, in wait_for_memory, and in kcm_wait_memory(). For
> example:
>
>                 if (txm->wmem_charge >=3D txm->sndbuf ||
>                     txm->wmem_charge >=3D READ_ONCE(sk->sk_sndbuf)) {
>                         err =3D -EMSGSIZE;
>                         goto out_error;
>                 }
>
> So the effective limit looks like min(captured sndbuf, current
> sk_sndbuf), and a started message is aborted if sk_sndbuf shrinks.
>
> Two things can shrink it. A user can lower SO_SNDBUF. The kernel can also
> lower it: when sk_page_frag_refill() fails, it calls
> sk_stream_moderate_sndbuf() on sockets without SOCK_SNDBUF_LOCK. The code
> comments say as much:
>
>                 /* sndbuf can shrink while page-frag allocation moderates=
 it. */
>
> For DGRAM sockets, out_error then throws away the whole partly built
> message:
>
>         } else {
>                 if (head)
>                         kcm_wmem_uncharge_msg(sk, head);
>                 kfree_skb(head);
>                 kcm->seq_skb =3D NULL;
>         }
>
> That includes bytes that earlier MSG_MORE sendmsg() calls reported as
> sent. Should the documentation cover the shrink case and this loss of the
> pending message?

This is incomplete. Increasing SO_SNDBUF does not enlarge the captured
budget of an already-started message, but lowering the live socket sndbuf
can still prevent further appends.

For SOCK_DGRAM, an unfinished message may then be discarded. For
SOCK_SEQPACKET, the partial-message behavior is preserved. The
documentation will state this distinction explicitly.
>
> [ ... ]
>
> > @@ -102,6 +102,14 @@ greater than this limit a corresponding error (EMS=
GSIZE) is posted on the TCP
> >  socket. The BPF program may also enforce a maximum messages size and r=
eport an
> >  error when it is exceeded.
> >
> > +On transmit, the KCM socket's SO_SNDBUF also limits the memory used to=
 build
> > +and queue a message. This budget includes the message data, skb metada=
ta and
> > +the backing pages retained by page fragments, so the maximum payload c=
an be
> > +smaller than SO_SNDBUF. A send that would exceed the per-socket budget=
 fails
> > +with EMSGSIZE. The limit for a message is taken when message construct=
ion
> > +starts; changing SO_SNDBUF does not enlarge an already started message=
. Set
> > +SO_SNDBUF before sending messages that require a larger budget.
> > +
> >  A timeout may be set for assembling messages on a receive socket. The =
timeout
> >  value is taken from the receive timeout of the attached TCP socket (th=
is is set
> >  by SO_RCVTIMEO). If the timer expires before assembly is complete an e=
rror
>
> [Severity: Medium]
> Does starting a new message work when sk->sk_wmem_queued is already
> above sk->sk_sndbuf? That is the state after SO_SNDBUF is lowered with
> messages still queued, or after sk_page_frag_refill() moderates
> sk_sndbuf. This sentence gives advice about exactly that situation.
>
> sk_stream_wspace() returns an int, which is negative here, but
> skb_charge in kcm_sendmsg() is a size_t:
>
> net/kcm/kcmsock.c:kcm_sendmsg() {
>         size_t copy, copied =3D 0, sndbuf, skb_charge;
>     ...
>                 while (skb_charge > sk_stream_wspace(sk)) {
>                         kcm_push(kcm);
>                         if (skb_charge <=3D sk_stream_wspace(sk))
>                                 break;
>     ...
> }
>
> The negative int is converted to a huge size_t, so the loop condition
> is false. Both kcm_push() and sk_stream_wait_memory() are skipped.
> head is then allocated and charged with kcm_wmem_charge(sk,
> kcm_tx_msg(head), head->truesize). kcm_wmem_charge() takes an int
> charge, so there charge > sk_stream_wspace(sk) is true and the charge
> fails:
>
>                         err =3D -ENOMEM;
>                         goto out_error;
>
> A blocking sender therefore gets ENOMEM straight away instead of
> waiting for the queue to drain, and the already queued messages are not
> pushed first. The new paragraph does not mention ENOMEM either. Should
> skb_charge be compared as a signed value, or should a negative
> sk_stream_wspace() be handled explicitly before the loop?

Agreed. This is the same signedness issue covered in the code review. The
next revision will normalize the signed write-space value before any
size_t comparison and explicitly handle non-positive write space.

The documentation will describe the resulting distinction between
impossible message-budget failures and temporary socket-wide space
shortages.
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/cover.1796043121.git.zihanx%40nebusec.ai

pw-bot: cr
