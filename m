Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950202;
	b=kLXD6+lOTHVGCfeV7nZQnFPYJwnSxXjuaLlaqFJlxCC+KESXVWRWipi9q/SRkZaVNE5S
	 LW7Ca5ToUi7OTw3bvOSKp4jjuZ5f3U4hdU+c027eOd32m9jgIzMZbAgb8y2fzHPjRrRPd
	 bsrwe3QIY00HFWl0h6RMRy7dGfuSU123f4EU2qq4wKl83bX0J0cUnKcRgtHBuH5dUMTii
	 Xc+FlpFX7/r1mrnspPqlkXuHpDIzYzmkIxNg8Vpj7lFwPflxKQ5eqHlSemkvIO6+HIVma
	 0Rc6eq8P5jZC3HGPRLX4IHuZqouQKBhqpwTnJdM7gV3r702DuUnpLF2qSOyHmKGEMYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9FEHwQqtLAfbXVOCQbkfMpTKPDX8swHQm8uIvvv+ti0=;
	b=ATQoM8Crm+2kFjibAGNjtLk8NujVU96JdcaIxclq7JLPHqrkSvN4qNdHAiycw1hhbzNm
	 +Vw06KfIEv902ZZ9do5j7gTZ3bu+U9CUDcizyjpdQKenK9VPAt6Ha2+VUMs8JYau1EOUL
	 3YG+slL044fOGFZFueXrwvz0PG/OY2XciOCZ6p5++gqiAqtGAYdJ1Jglgs7FByUAY0Uch
	 LRg7cEqieXavdkdAJ5kHzrqNV1rFHbnUH/f83URJDK/clXuNE3jA+8o5SagNN2ZXonHtg
	 rYJk0THUNvCF4u8MF3/xo90wh5Hql6XPOrDs1u8JKD47Zyjiu2OF3Wp5PMus3w0mjMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+MSHpYy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B93C606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B93C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+MSHpYy
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a358881793so199037f8f.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:50:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796950200; cv=none;
        d=google.com; s=arc-20260327;
        b=eZmmYJyYjLQbMM5V5YZdTSiXmcC6y26zQ4+Nx+KeF6tgcQkKBHpzF2MRIa54DoXuta
         2XcwF2gtnyvneiT/kxvUAAIRg4qWTbsR7tGta9ten6DgBNFiB/J+dz2vd3mOTCqzqfxh
         xLcznGsfVqPRAeIdIYZ+LPeyPChl69HbnrCXRMrVSaGmHXlDLHer/8yLfAutHOsYFn28
         DRQQINlXcJ3m6Y6HIz7Jx3UAM1+Awkdso91UAgnVGEdD72XqDFKW2cHmh92k2B40K1eF
         hEXKCVWlDY3+XorHbKpVYj/Ptr2Wyh6wjm7zJL2CJepodYQv6MvwfYYiu+qkFsMkQBJl
         V1gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9FEHwQqtLAfbXVOCQbkfMpTKPDX8swHQm8uIvvv+ti0=;
        fh=YbN70MHat5C38JTRltnmVMOeVELU2YfYdAKncLlkdTA=;
        b=m51+BOyd6U81qjDHxbBjVRkI4qy2tph8IkcEl/Qijof2wQmbytSX4nd3xdj8ARAeoj
         TxOP1s9MUUu5ZiBM7gofpJusr7E5DIXPVl8CO99cH5vm5tXlFKBRKMO6O4bKo2EXJ0LQ
         Bu/tnfEUoeotqxSC0RjGFRSuz0JJs757X/7Jp/lc4ufK6XbmUsNYHNOgMC0SACSKVF07
         rYAs/SvOyq0Sr9YDm1Rk8jYTBs2VvFpWo0+MlPtHJ5fTZ/KI7Zf/EDA+UzQqeSSE80Up
         uiWNyq4Qghv5r5j3QdQvgYW5U60/KlGJ2zLMz+671SkAC/16JSIzjE08tYHN3jBPCvfS
         CvmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950200; x=1797555000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9FEHwQqtLAfbXVOCQbkfMpTKPDX8swHQm8uIvvv+ti0=;
        b=G+MSHpYyx8PfUjhnfBI+bWtSdSYjBFr3x5vsJjnFbK8Z5ksBzC+hBApRc4zc4Qw7Iq
         zBhGZlOY29oowCgLth8LhYWe+QmuPKxWQp0Zu4NsPRPTP04TpCz8qQ0rVQsMEBCSg4yw
         XN020/qZhDVSZIYcOy8hC4Vud0bpJUEPRWR6cPF9ZeumcmAsywgnpu2jdtI+z8wQnHpl
         tHajhOA/438P7c3RVHW89J0OhwlWANpwsdiKZZPsThRg2Mxny1B2ujuUDm8mhFiDQBIw
         qWhW+wfBVa3rpxf0mMcn+qeWRuLnVqKbCGH3d8jgiR/+IZ3r5kn7ZtPr2g1ksIJyNl4G
         sE9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950200; x=1797555000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9FEHwQqtLAfbXVOCQbkfMpTKPDX8swHQm8uIvvv+ti0=;
        b=rcRfWFiTxKQt1BMR6LaTBH3Dcr9yMLpnD9IRhUU1KZ/VGk4iGLe9xMenaf57MzdrxR
         qUTy2cOu8w18bsQeL8Z2Ne5fIEptofQLZUj/aGB+tbZvWMPjr3Je577UtDXIJFowG3Gw
         ZzDI/G8qSW+Qsr5Rx5+ET2v2MUc7SD5htRYETLIY7lRV15hgS1PGu/ZG1axLrxJQK2fe
         8QGlpaVPt0Lu6HAMsOZQQTzWg0LZ3ZSk0vO0AxYUn5S9PJwGMrqdFH8R3KD2TeBvl7bb
         V1l4xXxTm/as3Ee8sZ/VJ4Uk0C4p2L9TnYBQ47WJXHdxv0WXufFBg7iCI9SnucvJpuQX
         /SYQ==
X-Forwarded-Encrypted: i=1; AL+hErF65CoG2vNrp+Tuf103ZlMER0WDYc0HhxMukc7flae+6Lm3PIRfkVNDrVXxnBiQqOOCsGrfDQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4CRH3n3nk8L/38TAHgkSHWV1ZL3yilb8twOWc9AX8agcTCoUz
	XLsFibwyV7nDcTSFIyjdPTbI2k0RG1HxKA/4ra7QgpY65sfpJbyOAUOk9WgSZm5CSvuQbbyCEBy
	StPRcdsvDr9o1DOW60yx29t70d+SZnO0=
X-Gm-Gg: AZFdTZcRfD6NjpxwWlBt9sw1B2sQTl8+q9HKdac7x6WjTZw9XnyYrkOT9LoyNiU3MPZ
	Si8TXIEvcg5VV6IMkN6macwfKkSKvBXmHEjr5dc1Au8Gtcl3iUcmeJutql7yhanSo/65NvA2u7e
	ZE4uhc9datilpHV1lj71QzM5z8/4YK3e+dnxYfZ+plbaUr+eiegzka1dZfAr9Y3LrXJ+BUSliFn
	qmuQcu72d1j9yWQGfe6u0MMohxEd6UygBv29dZFR9B9pciX/V5e5kpImPI5aE3xbdK/stSe9VkU
	Mzyb9BOxHVpzW4NoIlI0UsAQ6pHyy/SlYYNw+zOntp2VZVPQs8mYH80mCk1qiWvKgGZWjjOMTvF
	L61NAqTkFsKOXSoKcRk+450aBKj50rwtaJYqGZ2qDFB6FEiJsigj5NkUFU2e9Ei7sHI+q
X-Received: by 2002:a05:6000:a91:b0:4af:e519:cccc with SMTP id
 ffacd0b85a97d-4e33e5a0130mr1152883f8f.12.1796950200252; Thu, 10 Dec 2026
 16:50:00 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207220307.67956-1-ahacigu.linux@gmail.com> <2f95fbad-7e3e-4cf8-bd78-ceb875fd6991@linux.dev>
In-Reply-To: <2f95fbad-7e3e-4cf8-bd78-ceb875fd6991@linux.dev>
From: Altan Hacigumus <ahacigu.linux@gmail.com>
Date: Thu, 10 Dec 2026 18:49:47 -0600
X-Gm-Features: Aa3M54qO47fwyC2ZP1y-qLgdkby7Cj1PHqAp2VoZAXVhnxDXiwqqrFNnu6iiSKs
Message-ID: <CALjTKD==c-GhweNqvHvGvOYt3d_OOMNozLp8er6G8GKTEK5ZJQ@mail.gmail.com>
Subject: Re: [PATCH net] udp: avoid creating duplicate reuseport groups
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: Simon Horman <horms@kernel.org>, Fred Chen <fred.cc@alibaba-inc.com>, 
	Cambda Zhu <cambda@linux.alibaba.com>, Philo Lu <lulie@linux.alibaba.com>, 
	Yubing Qiu <yubing.qiuyubing@alibaba-inc.com>, netdev@vger.kernel.org, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:46=E2=80=AFAM Xuanqiang Luo <xuanqiang.luo@linux.=
dev> wrote:
>
> On 2026/12/8 at 7:03 Altan Hacigumus wrote:
> > When a UDP socket bound to a specific address connects,
> > udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
> > reuseport group. The socket remains in the port hash chain, though.
> >
> > When another socket binds to the same address and port,
> > udp_reuseport_add_sock() may find the detached socket first and create
> > a new group instead of joining the existing one. Depending on the hash
> > chain order, this can leave the new socket as the only receiver, while
> > the existing group receives no traffic.
> >
> > Prefer a matching socket that already belongs to a reuseport group. If
> > there is none, fall back to the first matching socket, as before. IPv6
> > sockets share this code and are fixed as well.
> >
> > The lookup during bind() may now continue past connected sockets to
> > find an existing group. The receive path is unchanged.
> >
> > Found in a KVM test bed without error injection. After four SO_REUSEPOR=
T
> > sockets joined a group, a fifth socket was bound and connected, then a
> > sixth socket was bound. The sixth one received all 4000 datagrams, whil=
e
> > the original four received none. With the fix, traffic across the
> > original four sockets and the last (sixth) are balanced.
> >
> > Fixes: 78c91ae2c6de ("ipv4/udp: Add 4-tuple hash for connected socket")
> > Signed-off-by: Altan Hacigumus <ahacigu.linux@gmail.com>
> > ---
> >   net/ipv4/udp.c | 17 ++++++++++++++---
> >   1 file changed, 14 insertions(+), 3 deletions(-)
> >
> > diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
> > index d784faf939c3..e93a71a87799 100644
> > --- a/net/ipv4/udp.c
> > +++ b/net/ipv4/udp.c
> > @@ -216,9 +216,9 @@ static int udp_lib_lport_inuse2(struct net *net, __=
u16 num,
> >
> >   static int udp_reuseport_add_sock(struct sock *sk, struct udp_hslot *=
hslot)
> >   {
> > +     struct sock *sk2, *match =3D NULL;
> >       struct net *net =3D sock_net(sk);
> >       kuid_t uid =3D sk_uid(sk);
> > -     struct sock *sk2;
> >
> >       sk_for_each(sk2, &hslot->head) {
> >               if (net_eq(sock_net(sk2), net) &&
> > @@ -229,11 +229,22 @@ static int udp_reuseport_add_sock(struct sock *sk=
, struct udp_hslot *hslot)
> >                   (sk2->sk_bound_dev_if =3D=3D sk->sk_bound_dev_if) &&
> >                   sk2->sk_reuseport && uid_eq(uid, sk_uid(sk2)) &&
> >                   inet_rcv_saddr_equal(sk, sk2, false)) {
> > -                     return reuseport_add_sock(sk, sk2,
> > -                                               inet_rcv_saddr_any(sk))=
;
> > +                     /* Connected sockets have left their reuseport gr=
oup.
> > +                      * Prefer an existing group over creating a secon=
d one.
> > +                      */
> > +                     if (rcu_access_pointer(sk2->sk_reuseport_cb)) {
> > +                             match =3D sk2;
> > +                             break;
> > +                     }
> > +
> > +                     if (!match)
> > +                             match =3D sk2;
>
> I wonder what happens if the only matching socket on hslot->head is a
> connected one that udp_lib_hash4() already detached (udp_hashed4(sk2)
> is true and sk2->sk_reuseport_cb is NULL).
>
> With this fallback, reuseport_add_sock() calls reuseport_alloc(match, ...=
)
> and puts that connected socket back into a new reuseport group (with
> has_conns =3D=3D 0).
>
> Maybe I'm missing something, but shouldn't we skip udp_hashed4(sk2)
> here instead? Unconnected sockets that enabled SO_REUSEPORT after
> bind() would still hit the fallback.
>

udp_hashed4() instead of the sk_reuseport_cb check would break the
socket that connected and then disconnected. It has no group and is not
in the 4-tuple hash, so a new socket starts a second group around it and
the existing group starves.

A lone connected socket (edge case) still gets a group - same as before
this patch, and every unconnected socket gets traffic, also after it
disconnects.
