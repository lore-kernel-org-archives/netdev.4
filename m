Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=171.64.64.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469420;
	b=coQwW/0R/yasltazPQuMddhT1SE/cmCBnL5mGh2eAhsaJ2jtrMQxS2nYeWhIjmD7tm6g
	 HO7FshFRSACPSFvG6MrSnExxAjnFrn05C0pBk/PoxsP7jAesCwI2tJGbRH2zZaWradE7W
	 1w60hOFcXDrLhWiIT+hqU/pwRg64XIGu9nBZGJDZtQ+6nj3AgeexhHxPKtBCDO6na+I1w
	 N+T7N3ZTFroUdIxtc4mNEgaBPuw+kG4FY6kKAj210mOhw7PRtnxLBNWLIxCnAsDL2rjsl
	 HSEt3XPlbtsWZVsjonZghAsgomcib8fYIWhovktC6L6jzU/m4MYglUpHKxv3WZ8Ao9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469420;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Gm-Message-State:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Score:
	 X-Spam-Checker-Version:X-Scan-Signature;
	bh=gZqioUzkl9tgVBgzbWjJLZYfABSPtpNML/AdoraWdXI=;
	b=LpqpVHlq4T8wvCm6N278xFcEFtmIkHU/DWiF0iPQ+AGG2Ws0gDYdJvE/Eoeb00JQ3Nua
	 yLrVnS0GCcnF0LchrSRrRksm/ul4UoAVJza6AE/dnjXRnBy1jqkJPIP0/eoSQhfWyaJXX
	 ekMq5q0nho8hW+pDft9UB5AKd02z0jsiBF4ckbryUiO09fcVWhFo8xUEjFif9mlxzd3XN
	 9dfTL/o5UGKmcu/cYXGxQizd1d88LM8US1b07becxRitiSkr+sCMzFL0vP2LUc9th77ep
	 +9MmX7ARJHLZQ0jTGl11kyGoaP6tOhc4y8COCt8TfIR8b/ltKXUOsZz5bMZjlFcl1DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.stanford.edu;
	spf=pass smtp.mailfrom=cs.stanford.edu;
	dkim=pass header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=i4mXJTTD;
	arc=none smtp.remote-ip=171.64.64.25
Received: from smtp1.cs.Stanford.EDU (smtp1.cs.stanford.edu [171.64.64.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F33606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F33606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.stanford.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cs.stanford.edu header.i=@cs.stanford.edu header.a=rsa-sha256 header.s=cs2308 header.b=i4mXJTTD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=cs.stanford.edu; s=cs2308; h=Content-Transfer-Encoding:Content-Type:Cc:To:
	Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=gZqioUzkl9tgVBgzbWjJLZYfABSPtpNML/AdoraWdXI=; t=1797469419; x=1798333419; 
	b=i4mXJTTDO8ERzDhxw6xS0TRvkNDIPovfepOde1vk3Bl3ho8XcDTR4ivvpIhmyozUQ76aYvirmUS
	tLIeoOwhy3ZXgjrXAgUXZesc2L1D/23DFvfeRv4uljycaW0PaUENZV0m54Uhx+IWhyut0BLtrFdYI
	31UmWiGv/tkXVsdY1Sdi2JESQlVaeqbbnA7ZSEkl8mtjPkJbWHNgJvl52vQipMq99MMeKh2e7WZk0
	sbtDZIH9qs5bQL6b3KJVm/tb8UpOPtHyFTj2T4nrhUsY3kPR2a6wtY75yBe2y05mrUkVmNzGMZceG
	ZB9p0NAgbkq4Ua/J/KR1FNvXI9bHaC+jZusQ==;
Received: from mail-yw1-f169.google.com ([209.85.128.169]:55402)
	by smtp1.cs.Stanford.EDU with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.94.2)
	(envelope-from <ouster@cs.stanford.edu>)
	id 1xdzu2-0000N4-H0
	for netdev@vger.kernel.org; Wed, 16 Dec 2026 17:03:33 -0800
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b76a7ecf59so1784197b3.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:03:26 -0800 (PST)
X-Gm-Message-State: AB4q+uG1AhgzhXz0IOoNpAcYxQ1lNEjpievdFcM8Xm5B+1YpeyMGHDZh
	hPAS8rarjCmrXyYYA15V46rH63uLj+xeWweqQxSY9Fo8MIN/KJ+2GFa5Rwx6U8tVJRroAxMJcJV
	DVJ4ry9aTJvIrRL/09POQZMIQbiSxaBE=
X-Received: by 2002:a05:690e:1917:b0:680:47ab:1644 with SMTP id
 956f58d0204a3-680bd37afe1mr97290d50.17.1797469405461; Wed, 16 Dec 2026
 17:03:25 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215214635.67984-2-ouster@cs.stanford.edu> <179746591254.3147.8737840336487698526@kernel.org>
In-Reply-To: <179746591254.3147.8737840336487698526@kernel.org>
From: John Ousterhout <ouster@cs.stanford.edu>
Date: Wed, 16 Dec 2026 17:02:49 -0800
X-Gmail-Original-Message-ID: <CAGXJAmxp7W-gzXGO5UeYxsp==0ra+NYFmwTx-rCr2P_ZZsZLcw@mail.gmail.com>
X-Gm-Features: Aa3M54oueH9aK4uAYVrkwShmtM3a2iYaKIOBIUz9_Hl1gHZwQnFqY8C6OBLbxY0
Message-ID: <CAGXJAmxp7W-gzXGO5UeYxsp==0ra+NYFmwTx-rCr2P_ZZsZLcw@mail.gmail.com>
Subject: Re: [PATCH net-next v21 01/15] net: homa: define user-visible API for Homa
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com, 
	horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org, 
	bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Score: 3.2
X-Scan-Signature: 7701018bfe8fb504dcae3577319989aa

On Wed, Dec 16, 2026 at 4:05=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 9 potential
> issue(s) to consider.
>
> Critical: 1 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 7
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Critical] Userspace can release receive-buffer offsets it no longer
>   owns (or never owned), and this lets it write past the end of the=E2=80=
=A6
> - [Medium] The v21 changelog says sendmsg was restructured to "use the
>   control buffer in a more traditional fashion".
> - [Low] struct homa_rpc_info (include/uapi/linux/homa.h:151-246) ends
>   with a lone `__u16 flags` at offset 180.
> - [Low] In include/uapi/linux/homa.h, the kernel-doc for struct
>   homa_recvmsg_args (lines 87-127) describes it only as a recvmsg=E2=80=
=A6
> - [Low] This patch adds a whole new UAPI: IPPROTO_HOMA,
>   SO_HOMA_RCVBUF/SO_HOMA_SERVER, the sendmsg/recvmsg control structs,=E2=
=80=A6
> - [Low] IPPROTO_HOMA (146) is defined as a bare macro in
>   include/uapi/linux/homa.h:16, not in the canonical IPPROTO enum in=E2=
=80=A6
> - [Low] The new HOMA TRANSPORT PROTOCOL entry in MAINTAINERS (lines
>   12237-12242) has M:, S:, W: and F: lines but no `L:=E2=80=A6
> - [Low] net: homa: missing linux/ioctl.h include in
>   include/uapi/linux/homa.h
> - [Low] net: homa: single-line kernel-doc comments ignored in homa.h
>
> --
>
> net: homa: define user-visible API for Homa
>
> This commit adds include/uapi/linux/homa.h, which defines the user-visibl=
e
> API for the Homa transport protocol. That covers the protocol number, the
> sendmsg/recvmsg control structures, the setsockopt options, and the
> HOMAIOCINFO and HOMAIOCRELEASE ioctls. It also reserves the 'h' 0x90-0x9F
> ioctl range and adds a MAINTAINERS entry.
>
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 0675dbf094ac6..7d93aee8163f9 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -12234,6 +12234,13 @@ F:   lib/test_hmm*
> >  F:   mm/hmm*
> >  F:   tools/testing/selftests/mm/*hmm*
> >
> > +HOMA TRANSPORT PROTOCOL
> > +M:   John Ousterhout <ouster@cs.stanford.edu>
> > +S:   Maintained
> > +W:   https://homa-transport.atlassian.net/wiki/spaces/HOMA
> > +F:   include/uapi/linux/homa.h
> > +F:   net/homa/
>
> [Severity: Low]
> Should this entry have an L: netdev@vger.kernel.org line?
>
> NETWORKING [GENERAL] lists individual uapi headers such as
> include/uapi/linux/in.h and include/uapi/linux/net.h. Nothing there match=
es
> include/uapi/linux/homa.h. So get_maintainer.pl would not CC netdev on
> patches that only touch this header.
>
> Files under net/homa/ are still covered by the F: net/ pattern in
> NETWORKING [GENERAL]. The F: net/homa/ line points to a directory that do=
es
> not exist yet at this commit, but later patches in the series create it.
>
> [ ... ]
>
> > diff --git a/include/uapi/linux/homa.h b/include/uapi/linux/homa.h
> > new file mode 100644
> > index 0000000000000..05e0816372d0b
> > --- /dev/null
> > +++ b/include/uapi/linux/homa.h
> > @@ -0,0 +1,297 @@
>
> [ ... ]
>
> > +/* IANA-assigned Internet Protocol number for Homa. */
> > +#define IPPROTO_HOMA 146
>
> [Severity: Low]
> Should IPPROTO_HOMA go into the IPPROTO enum in include/uapi/linux/in.h?
>
> Every other IP protocol number the kernel handles is listed there as an
> enum entry followed by "#define IPPROTO_X IPPROTO_X". That includes L2TP,
> SCTP, UDPLITE, MPLS, ETHERNET, AGGFRAG, and the SMC/QUIC/MPTCP
> pseudo-protocols. homa.h already includes <linux/in.h>.
>
> With the value defined only here, code that enumerates protocols from in.=
h
> does not know about 146. Userspace also needs homa.h just to call socket(=
).
>
> If the standard form is added to in.h later, will it clash with this head=
er
> as a macro redefinition?
>
> [ ... ]
>
> > +/**
> > + * struct homa_sendmsg_args - Provides information needed by Homa's
> > + * sendmsg; passed to sendmsg using the msg_control field.
> > + */
> > +struct homa_sendmsg_args {
>
> [Severity: Medium]
> The v21 changelog in the patch notes says:
>
>   * Restructure sendmsg API to use the control buffer in a more tradition=
al
>     fashion.
>
> This struct, and struct homa_recvmsg_args below, are still placed raw in
> msg_control. There is no cmsghdr framing, no SOL_HOMA level and no cmsg
> type. The implementation later in the series does the same:
>
> net/homa/homa_plumbing.c:homa_sendmsg() {
>     ...
>         if (unlikely(msg->msg_control_is_user || !msg->msg_control ||
>                      msg->msg_controllen !=3D sizeof(args))) {
>     ...
> }
>
> How does this work for 32-bit compat callers? ____sys_sendmsg() parses th=
e
> control buffer as compat cmsghdr records:
>
> net/socket.c:____sys_sendmsg() {
>     ...
>         if ((MSG_CMSG_COMPAT & flags) && ctl_len) {
>                 err =3D
>                     cmsghdr_from_user_compat_to_kern(msg_sys, sock->sk, c=
tl,
>                                                      sizeof(ctl));
>     ...
> }
>
> For a new request id is 0, so cmsg_len reads as 0 and CMSG_COMPAT_OK fail=
s
> with -EINVAL. Even if parsing succeeded, the buffer is converted to the
> 64-bit cmsg layout, so the sizeof(args) check in homa_sendmsg() would fai=
l.
> HOMAIOCINFO and HOMAIOCRELEASE have no .compat_ioctl either.
>
> On the recvmsg side, ____sys_recvmsg() writes back how much control data
> was consumed:
>
> net/socket.c:____sys_recvmsg() {
>     ...
>         err =3D put_user((unsigned long)msg_sys->msg_control - cmsg_ptr,
>                        &msg->msg_controllen);
>     ...
> }
>
> Homa never advances msg_control. Will the user's msg_controllen be set to=
 0
> after every successful recvmsg? If so, reusing the msghdr would fail with
> "invalid msg_controllen in recvmsg".
>
> > +/* Flag bits for homa_sendmsg_args.flags (see man page for documentati=
on):
> > + */
> > +#define HOMA_SENDMSG_PRIVATE       0x01
>
> [Severity: Low]
> This isn't a bug, but the meaning of HOMA_SENDMSG_PRIVATE is left to a ma=
n
> page that only exists off-tree. The commit message body is only:
>
>   Note: for man pages, see the Homa Wiki at:
>   https://homa-transport.atlassian.net/wiki/spaces/HOMA/overview
>
> The header also never says which setsockopt level SO_HOMA_RCVBUF and
> SO_HOMA_SERVER belong to. homa_setsockopt() later in the series says it i=
s
> IPPROTO_HOMA, but the UAPI does not.
>
> Could some in-tree documentation be added for this new ABI, at least in
> the header kernel-doc?
>
> [ ... ]
>
> > +      * fragment and is not necessarily aligned. The application now o=
wns
> > +      * these bpages and must eventually return them to Homa, using
> > +      * bpage_offsets in a future recvmsg invocation.
> > +      */
> > +     __u32 bpage_offsets[HOMA_MAX_BPAGES];
> > +};
>
> [Severity: Low]
> This says recvmsg is how bpages get returned. HOMAIOCRELEASE below also
> takes this struct and is a second way to return them. Should the kernel-d=
oc
> mention that?
>
> The (in/out) labels and the "wait for that specific (private) RPC" meanin=
g
> of @id do not apply to a write-only ioctl.
>
> Later in the series, homa_ioc_release() reads only num_bpages,
> bpage_offsets and reserved. It rejects a non-zero reserved and ignores id
> and completion_cookie. That contract is only described in a kernel-intern=
al
> comment, not in the UAPI header.
>
> [ ... ]
>
> > +     __u16 flags;
> > +#define HOMA_RPC_BUF_STALL    1
> > +#define HOMA_RPC_PRIVATE      2
> > +#define HOMA_RPC_RX_READY     4
> > +#define HOMA_RPC_RX_COPY      8
> > +};
>
> [Severity: Low]
> This isn't a bug, but flags sits at offset 180 in struct homa_rpc_info an=
d
> leaves 2 bytes of implicit tail padding. sizeof is 184 on x86-64, i386 an=
d
> arm, and 182 on 2-byte-aligned ABIs such as m68k. HOMAIOCINFO copies arra=
ys
> of these records to userspace.
>
> The other structs in this header use explicit reserved fields, and
> Documentation/process/botching-up-ioctls.rst asks for explicit padding.
> Could this get an explicit field such as __u16 reserved2 before the ABI i=
s
> fixed?
>
> There is no info leak today: homa_rpc_get_info() later in the series does
> memset(info, 0, sizeof(*info)) before filling each record.
>
> [ ... ]
>
> > +/* I/O control calls on Homa sockets.*/
> > +#define HOMAIOCINFO  _IOWR('h', 0x90, struct homa_info)
> > +#define HOMAIOCRELEASE _IOW('h', 0x91, struct homa_recvmsg_args)
>
> [Severity: Low]
> HOMAIOCINFO and HOMAIOCRELEASE at the end of this header are built with
> _IOWR() and _IOW(). None of the headers included here pull in
> <linux/ioctl.h> or <asm/ioctl.h>. That covers linux/in.h, linux/in6.h,
> linux/socket.h and linux/types.h.
>
> Consider a userspace program that includes <linux/homa.h> and uses
> HOMAIOCINFO. If it does not separately include <sys/ioctl.h> or
> <linux/ioctl.h>, it fails to build because _IOWR is undeclared.
>
> The UAPI header compile test does not catch this. It never expands the
> macro bodies, so the problem only shows up in a consumer.
>
> Most callers will already have <sys/ioctl.h> for ioctl(2), so this is
> minor. Still, UAPI headers are expected to be self-contained. Could
> #include <linux/ioctl.h> be added to the include list here?
>
> [Severity: Critical]
> Can this let userspace release bpages it no longer owns, and then overflo=
w
> pool->free_stack in the kernel?
>
> recvmsg writes num_bpages =3D 0 back into struct homa_recvmsg_args after =
it
> consumes the offsets. HOMAIOCRELEASE is _IOW, so nothing is written back:
>
> net/homa/homa_plumbing.c:homa_ioc_release() {
>     ...
>         result =3D homa_pool_free_bufs(hsk->buffer_pool, args.num_bpages,
>                                      args.bpage_offsets);
>     ...
> }
>
> An application that reuses the same args struct, which is the normal
> recvmsg pattern, would pass the same offsets again on its next
> HOMAIOCRELEASE or recvmsg.
>
> Later in the series, the kernel side only rejects pages whose refcount is
> already 0:
>
> net/homa/homa_pool.c:homa_pool_free_bufs() {
>     ...
>         refs =3D atomic_dec_if_positive(&pool->refs[bpage_index]);
>     ...
> }
>
> A per-core partial bpage P holds one reference for the core (taken in
> homa_pool_get_pages()) plus one per message stored in it. Releasing a
> partial-page offset twice takes refs[P] from 2 to 1 to 0. P is then pushe=
d
> onto the free stack while core->page still equals P.
>
> The next small message on that core then does:
>
> net/homa/homa_pool.c:homa_pool_alloc_msg() {
>     ...
>         atomic_inc(&pool->refs[core->page]);
>     ...
> }
>
> This takes refs[P] from 0 to 1, and releasing that message pushes P again=
.
> Each cycle adds one to pool->free_bpages with no matching pop.
> homa_pool_push_free() only warns before it writes:
>
> net/homa/homa_pool.h:homa_pool_push_free() {
>     ...
>         WARN_ON_ONCE(pool->free_bpages >=3D pool->num_bpages);
>         pool->free_stack[pool->free_bpages] =3D index;
>         pool->free_bpages++;
> }
>
> free_stack is allocated with num_bpages entries. Once free_bpages reaches
> num_bpages, will each further cycle write 4 bytes past the end of that
> allocation? Later pops in homa_pool_get_pages() would also read out of
> bounds.
>
> No privileges are needed. The steps are:
>
>   - create a Homa SOCK_DGRAM socket and set SO_HOMA_RCVBUF
>   - receive a small message, for example from the same user's client
>     socket over loopback
>   - pass the same offset twice to HOMAIOCRELEASE or recvmsg, or repeat it
>     within one call
>   - repeat the receive and release cycle on the same core
>
> The comment in homa_pool_free_bufs() says a misbehaving application only
> corrupts its own buffers. This path appears to corrupt kernel heap memory=
.
>
> > +
> > +#endif /* _UAPI_LINUX_HOMA_H */
>
> [ ... ]
>
> > @@ -0,0 +1,297 @@
> > +/* SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+ WITH Linux-syscal=
l-note */
> > +
> > +/* This file defines the kernel call interface for the Homa
> > + * transport protocol.
> > + */
> > +
> > +#ifndef _UAPI_LINUX_HOMA_H
> > +#define _UAPI_LINUX_HOMA_H
> > +
> > +#include <linux/in.h>
> > +#include <linux/in6.h>
> > +#include <linux/socket.h>
> > +#include <linux/types.h>
> > +
> > +/* IANA-assigned Internet Protocol number for Homa. */
> > +#define IPPROTO_HOMA 146
> > +
> > +/**
> > + * define HOMA_MAX_MESSAGE_LENGTH - Maximum bytes of payload in a Homa
> > + * request or response message.
> > + */
> > +#define HOMA_MAX_MESSAGE_LENGTH 1000000
> > +
> > +/**
> > + * define HOMA_BPAGE_SIZE - Number of bytes in pages used for receive
> > + * buffers. Must be power of two.
> > + */
> > +#define HOMA_BPAGE_SIZE (1 << HOMA_BPAGE_SHIFT)
> > +#define HOMA_BPAGE_SHIFT 16
> > +
> > +/**
> > + * define HOMA_MAX_BPAGES - The largest number of bpages that will be =
required
> > + * to store an incoming message.
> > + */
> > +#define HOMA_MAX_BPAGES ((HOMA_MAX_MESSAGE_LENGTH + HOMA_BPAGE_SIZE - =
1) >> \
> > +             HOMA_BPAGE_SHIFT)
> > +
> > +/**
> > + * define HOMA_MIN_DEFAULT_PORT - The 16 bit port space is divided int=
o
> > + * two nonoverlapping regions. Ports 1-32767 are reserved exclusively
> > + * for well-defined server ports. The remaining ports are used for cli=
ent
> > + * ports; these are allocated automatically by Homa. Port 0 is reserve=
d.
> > + */
> > +#define HOMA_MIN_DEFAULT_PORT 0x8000
> > +#define HOMA_NUM_DEFAULT_PORTS (0x10000 - HOMA_MIN_DEFAULT_PORT)
> > +
> > +/**
> > + * struct homa_sendmsg_args - Provides information needed by Homa's
> > + * sendmsg; passed to sendmsg using the msg_control field.
> > + */
> > +struct homa_sendmsg_args {
> > +     /**
> > +      * @id: 0 means a new request is being sent; nonzero means the
> > +      * message is a reply to the given id.
> > +      */
> > +     __u64 id;
> > +
> > +     /**
> > +      * @completion_cookie: Used only for request messages; will be
> > +      * returned by recvmsg when the RPC completes. Typically used to
> > +      * locate app-specific info about the RPC.
> > +      */
> > +     __u64 completion_cookie;
> > +
> > +     /**
> > +      * @id_out: Used only for request messages. If nonzero, it is
> > +      * the user-space address of a __u64; the id of the new RPC will =
be
> > +      * stored there.
> > +      */
> > +     __u64 id_out;
> > +
> > +     /**
> > +      * @flags: OR-ed combination of bits that control the operation.
> > +      * See below for values.
> > +      */
> > +     __u32 flags;
> > +
> > +     /** @reserved: Not currently used, must be 0. */
> > +     __u32 reserved;
> > +};
> > +
> > +/* Flag bits for homa_sendmsg_args.flags (see man page for documentati=
on):
> > + */
> > +#define HOMA_SENDMSG_PRIVATE       0x01
> > +#define HOMA_SENDMSG_VALID_FLAGS   0x01
> > +
> > +/**
> > + * struct homa_recvmsg_args - Provides information needed by Homa's
> > + * recvmsg; passed to recvmsg using the msg_control field.
> > + */
> > +struct homa_recvmsg_args {
> > +     /**
> > +      * @id: (in/out) Initial value is 0 to wait for any shared RPC;
> > +      * nonzero means wait for that specific (private) RPC. Returns
> > +      * the id of the RPC received.
> > +      */
> > +     __u64 id;
> > +
> > +     /**
> > +      * @completion_cookie: (out) If the incoming message is a respons=
e,
> > +      * this will return the completion cookie specified when the
> > +      * request was sent. For requests this will always be zero.
> > +      */
> > +     __u64 completion_cookie;
> > +
> > +     /**
> > +      * @num_bpages: (in/out) Number of valid entries in @bpage_offset=
s.
> > +      * Passes in bpages from previous messages that can now be
> > +      * recycled; returns bpages from the new message.
> > +      */
> > +     __u32 num_bpages;
> > +
> > +     /** @reserved: Not currently used, must be 0. */
> > +     __u32 reserved;
> > +
> > +     /**
> > +      * @bpage_offsets: (in/out) Each entry is an offset into the buff=
er
> > +      * region for the socket pool. When returned from recvmsg, the
> > +      * offsets indicate where fragments of the new message are stored=
. All
> > +      * entries but the last refer to full buffer pages (HOMA_BPAGE_SI=
ZE
> > +      * bytes) and are bpage-aligned. The last entry may refer to a bp=
age
> > +      * fragment and is not necessarily aligned. The application now o=
wns
> > +      * these bpages and must eventually return them to Homa, using
> > +      * bpage_offsets in a future recvmsg invocation.
> > +      */
> > +     __u32 bpage_offsets[HOMA_MAX_BPAGES];
> > +};
> > +
> > +/** define SO_HOMA_RCVBUF: setsockopt option for specifying buffer reg=
ion. */
> > +#define SO_HOMA_RCVBUF 10
> > +
> > +/**
> > + * define SO_HOMA_SERVER: setsockopt option for specifying whether a
> > + * socket will act as server.
> > + */
> > +#define SO_HOMA_SERVER 11
> > +
> > +/** struct homa_rcvbuf_args - setsockopt argument for SO_HOMA_RCVBUF. =
*/
> > +struct homa_rcvbuf_args {
> > +     /** @start: Address of first byte of buffer region in user space.=
 */
> > +     __u64 start;
> > +
> > +     /** @length: Total number of bytes available at @start. */
> > +     __u64 length;
> > +};
> > +
> > +/**
> > + * struct homa_rpc_info - Used by HOMAIOCINFO to return information ab=
out
> > + * a specific RPC.
> > + */
> > +struct homa_rpc_info {
> > +     /**
> > +      * @id: Identifier for the RPC, unique among all RPCs sent by the
> > +      * client node. If the low-order bit is 1, this node is the serve=
r
> > +      * for the RPC; 0 means we are the client.
> > +      */
> > +     __u64 id;
> > +
> > +     /** @peer: Address of the peer socket for this RPC. */
> > +     union {
> > +             struct __kernel_sockaddr_storage storage;
> > +             struct sockaddr_in in4;
> > +             struct sockaddr_in6 in6;
> > +     } peer;
> > +
> > +     /**
> > +      * @completion_cookie: For client-side RPCs this gives the comple=
tion
> > +      * cookie specified when the RPC was initiated. For server-side R=
PCs
> > +      * this is zero.
> > +      */
> > +     __u64 completion_cookie;
> > +
> > +     /**
> > +      * @tx_length: Length of the outgoing message in bytes, or -1 if
> > +      * the sendmsg hasn't yet been called.
> > +      */
> > +     __s32 tx_length;
> > +
> > +     /**
> > +      * @tx_sent: Number of bytes of the outgoing message that have be=
en
> > +      * transmitted at least once.
> > +      */
> > +     __u32 tx_sent;
> > +
> > +     /**
> > +      * @tx_granted: Number of bytes of the outgoing message that the
> > +      * receiver has authorized us to transmit (includes unscheduled
> > +      * bytes).
> > +      */
> > +     __u32 tx_granted;
> > +
> > +     /** @reserved: Reserved for future use. */
> > +     __u32 reserved;
> > +
> > +     /**
> > +      * @rx_length: Length of the incoming message, in bytes. -1 means
> > +      * the length is not yet known (this is a client-side RPC and
> > +      * no packets have been received).
> > +      */
> > +     __s32 rx_length;
> > +
> > +     /**
> > +      * @rx_remaining: Number of bytes in the incoming message that ha=
ve
> > +      * not yet been received.
> > +      */
> > +     __u32 rx_remaining;
> > +
> > +     /**
> > +      * @rx_gaps: The number of gaps in the incoming message. A gap is
> > +      * a range of bytes that have not been received yet, but bytes af=
ter
> > +      * the gap have been received.
> > +      */
> > +     __u32 rx_gaps;
> > +
> > +     /**
> > +      * @rx_gap_bytes: The total number of bytes in gaps in the incomi=
ng
> > +      * message.
> > +      */
> > +     __u32 rx_gap_bytes;
> > +
> > +     /**
> > +      * @rx_granted: The number of bytes in the message that the sende=
r
> > +      * is authorized to transmit (includes unscheduled bytes).
> > +      */
> > +     __u32 rx_granted;
> > +
> > +     /**
> > +      * @flags: Various single-bit values associated with the RPC:
> > +      * HOMA_RPC_BUF_STALL:  The incoming message is currently stalled
> > +      *                      because there is insufficient receiver bu=
ffer
> > +      *                      space.
> > +      * HOMA_RPC_PRIVATE:    The RPC has been created as "private"; se=
t
> > +      *                      only on the client side.
> > +      * HOMA_RPC_RX_READY:   The incoming message is complete and has
> > +      *                      been queued waiting for a thread to call
> > +      *                      recvmsg.
> > +      * HOMA_RPC_RX_COPY:    There are packets that have been received=
,
> > +      *                      whose data has not yet been copied from
> > +      *                      packet buffers to user space.
> > +      */
> > +     __u16 flags;
> > +#define HOMA_RPC_BUF_STALL    1
> > +#define HOMA_RPC_PRIVATE      2
> > +#define HOMA_RPC_RX_READY     4
> > +#define HOMA_RPC_RX_COPY      8
> > +};
> > +
> > +/**
> > + * struct homa_info - In/out argument passed to HOMAIOCINFO. Fields la=
beled
> > + * as "in" must be set by the application; other fields are returned t=
o the
> > + * application from the kernel.
> > + */
> > +struct homa_info {
> > +     /**
> > +      * @rpc_info: (in) Address of memory region in which to store
> > +      * information about individual RPCs. Actual type is
> > +      * "struct homa_rpc_info *".
> > +      */
> > +     __u64 rpc_info;
> > +
> > +     /**
> > +      * @rpc_info_length: (in) Number of bytes of storage available at
> > +      * rpc_info.
> > +      */
> > +     __u64 rpc_info_length;
> > +
> > +     /**
> > +      * @bpool_avail_bytes: Number of bytes in the buffer pool for inc=
oming
> > +      * messages that is currently available for new messages.
> > +      */
> > +     __u64 bpool_avail_bytes;
> > +
> > +     /** @port: Port number handled by this socket. */
> > +     __u32 port;
> > +
> > +     /**
> > +      * @num_rpcs: Total number of active RPCs (both server and client=
) for
> > +      * this socket. The number stored at @rpc_info will be less than =
this
> > +      * if @rpc_info_length is too small.
> > +      */
> > +     __u32 num_rpcs;
> > +
> > +     /**
> > +      * @error_msg: Provides additional information about the last err=
or
> > +      * returned by a Homa-related kernel call such as sendmsg, recvms=
g,
> > +      * or ioctl. Not updated for some obvious return values such as E=
INTR
> > +      * or EWOULDBLOCK.
> > +      */
> > +#define HOMA_ERROR_MSG_SIZE 104
> > +     char error_msg[HOMA_ERROR_MSG_SIZE];
> > +};
> > +
> > +/* I/O control calls on Homa sockets.*/
> > +#define HOMAIOCINFO  _IOWR('h', 0x90, struct homa_info)
> > +#define HOMAIOCRELEASE _IOW('h', 0x91, struct homa_recvmsg_args)
> > +
> > +#endif /* _UAPI_LINUX_HOMA_H */
>
> [Severity: Low]
> The kernel-doc comments for SO_HOMA_RCVBUF and struct homa_rcvbuf_args
> are each written on a single line. scripts/kernel-doc only starts a
> top-level block when /** is alone on its line; see doc_start in
> tools/lib/python/kdoc/kdoc_parser.py. Both entries are therefore
> skipped without any warning.
>
> Because the struct header is not recognised, the @start and @length
> member comments inside struct homa_rcvbuf_args are dropped as well.
>
> The comments for SO_HOMA_RCVBUF and SO_HOMA_SERVER also use the form
> "define NAME:". Documentation/doc-guide/kernel-doc.rst describes
> "define NAME - description" instead.
>
> There is no runtime effect. But the rest of this header is in kernel-doc
> form, and most of the API description lives off-tree on the wiki. Could
> these be converted to the multi-line form, so they are picked up if the
> header is run through kernel-doc or pulled into Documentation/?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261215214635.67984-1-ouster%40cs.stanford.edu

pw-bot: cr
