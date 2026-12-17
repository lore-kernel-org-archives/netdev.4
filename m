Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465914;
	b=j3ulbdyWjOy/HTjN14nyuOZ5DaOGP+LIuDEXsJMmJT4zltnxB88m3k1Hn2AXmOhJnk0Q
	 SF7qLx/iNfILXG/s3jHtoi6FMv6ZMEw2UDGmWdY8vvpvDOpCkS0ijkt+UOOokXqJbPYvs
	 Z0pIDtkLczSxMN9RJE6+0ljwu4Y0eIvHvee+JnE0nLsmz91m2gdVF1Simll+MnUu909sz
	 Kjre7PHKtHYJS2bndHABSjq+jkgmCAca96iz8TEsDuWNOm8T1V049QwX96bIClDkZ1RzI
	 vm5bUf4bn7gsy9XrRHCuREZkUVGF1ljicrmkZNfSMGU5CyvQjfg+P6OeEdcPi40E88Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465914;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=K4uruLerEyfchcJARMmnm8O66vTu01uk57w3cZ3s+5Y=;
	b=N8XppP7g0tb3uiXM48MrWjkFmQoaQFkWi+gXRlwD9mNKiSDiSzMKF34g5Nol/4fRMblS
	 xdb58mjjdHPwYzD9OyBNzi/4urVeVMjYjPkirdIYEqOmEawu3gD/6CG5nju6KkQX4Z7Kf
	 FaFA9IfsuD3PbmXx2wp5wKC3hMmymYaCl1sfqOIGWDK8alC7KhGo0Mr91OqVcmwQiRvKw
	 1XaZ80vie96BCLmH7L4NA/sP60JTMgnianjOEoitD9mz903bmLPhtGggUoGwalU09bFgc
	 Q8kkgoE/KnExr+uQri0FyyoP70rKFaqoVrKfh33UHMoJNowDwN/3WZMrnNM9Npqp3Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gD4R5n5N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECF5606A31D;
	Thu, 17 Dec 2026 00:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gD4R5n5N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 072BA1F00936;
	Thu, 17 Dec 2026 00:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465913;
	bh=K4uruLerEyfchcJARMmnm8O66vTu01uk57w3cZ3s+5Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gD4R5n5NYJVf2ubQvjeEPTJ/ZCwXtJMSlL3GZKKZEkqo1k6ghQvhBQvjtneA/IXEH
	 PKYb8lzjEzI4aBnmvaxSlZ2b8s6i4ojB+fsyK/wH7/irdiAAQ6VbLSXZBP5Q7MC8Sx
	 16wD2eiXE9fGlGKHadF5FHHy4r58dPzENX71kT6cTyMQNCQhBJzfIvHBsAjzdRT4y6
	 wswRTjYHagU2+P8MkJfnRYqL53dc+0SuiLbrNP6NKCkWM2Y3ax5zGspZ5wSVK00Pqp
	 gRJ5gd5IXG6i98mxEnXQC33g69wQuEbxl1068OG+ehUHLfuGUFSNILnRT4GizBkNP3
	 xhcOMkKKithOA==
Subject:
 Re: [PATCH net-next v21 01/15] net: homa: define user-visible API for Homa
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:12 +0000
Message-ID: <179746591254.3147.8737840336487698526@kernel.org>
In-Reply-To: <20261215214635.67984-2-ouster@cs.stanford.edu>
References: <20261215214635.67984-2-ouster@cs.stanford.edu>
X-sashiko-severity: Critical
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 1 · High: 0 · Medium: 1 · Low: 7

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] Userspace can release receive-buffer offsets it no longer
  owns (or never owned), and this lets it write past the end of the…
- [Medium] The v21 changelog says sendmsg was restructured to "use the
  control buffer in a more traditional fashion".
- [Low] struct homa_rpc_info (include/uapi/linux/homa.h:151-246) ends
  with a lone `__u16 flags` at offset 180.
- [Low] In include/uapi/linux/homa.h, the kernel-doc for struct
  homa_recvmsg_args (lines 87-127) describes it only as a recvmsg…
- [Low] This patch adds a whole new UAPI: IPPROTO_HOMA,
  SO_HOMA_RCVBUF/SO_HOMA_SERVER, the sendmsg/recvmsg control structs,…
- [Low] IPPROTO_HOMA (146) is defined as a bare macro in
  include/uapi/linux/homa.h:16, not in the canonical IPPROTO enum in…
- [Low] The new HOMA TRANSPORT PROTOCOL entry in MAINTAINERS (lines
  12237-12242) has M:, S:, W: and F: lines but no `L:…
- [Low] net: homa: missing linux/ioctl.h include in
  include/uapi/linux/homa.h
- [Low] net: homa: single-line kernel-doc comments ignored in homa.h

--

net: homa: define user-visible API for Homa

This commit adds include/uapi/linux/homa.h, which defines the user-visible
API for the Homa transport protocol. That covers the protocol number, the
sendmsg/recvmsg control structures, the setsockopt options, and the
HOMAIOCINFO and HOMAIOCRELEASE ioctls. It also reserves the 'h' 0x90-0x9F
ioctl range and adds a MAINTAINERS entry.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0675dbf094ac6..7d93aee8163f9 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12234,6 +12234,13 @@ F:	lib/test_hmm*
>  F:	mm/hmm*
>  F:	tools/testing/selftests/mm/*hmm*
>  
> +HOMA TRANSPORT PROTOCOL
> +M:	John Ousterhout <ouster@cs.stanford.edu>
> +S:	Maintained
> +W:	https://homa-transport.atlassian.net/wiki/spaces/HOMA
> +F:	include/uapi/linux/homa.h
> +F:	net/homa/

[Severity: Low]
Should this entry have an L: netdev@vger.kernel.org line?

NETWORKING [GENERAL] lists individual uapi headers such as
include/uapi/linux/in.h and include/uapi/linux/net.h. Nothing there matches
include/uapi/linux/homa.h. So get_maintainer.pl would not CC netdev on
patches that only touch this header.

Files under net/homa/ are still covered by the F: net/ pattern in
NETWORKING [GENERAL]. The F: net/homa/ line points to a directory that does
not exist yet at this commit, but later patches in the series create it.

[ ... ]

> diff --git a/include/uapi/linux/homa.h b/include/uapi/linux/homa.h
> new file mode 100644
> index 0000000000000..05e0816372d0b
> --- /dev/null
> +++ b/include/uapi/linux/homa.h
> @@ -0,0 +1,297 @@

[ ... ]

> +/* IANA-assigned Internet Protocol number for Homa. */
> +#define IPPROTO_HOMA 146

[Severity: Low]
Should IPPROTO_HOMA go into the IPPROTO enum in include/uapi/linux/in.h?

Every other IP protocol number the kernel handles is listed there as an
enum entry followed by "#define IPPROTO_X IPPROTO_X". That includes L2TP,
SCTP, UDPLITE, MPLS, ETHERNET, AGGFRAG, and the SMC/QUIC/MPTCP
pseudo-protocols. homa.h already includes <linux/in.h>.

With the value defined only here, code that enumerates protocols from in.h
does not know about 146. Userspace also needs homa.h just to call socket().

If the standard form is added to in.h later, will it clash with this header
as a macro redefinition?

[ ... ]

> +/**
> + * struct homa_sendmsg_args - Provides information needed by Homa's
> + * sendmsg; passed to sendmsg using the msg_control field.
> + */
> +struct homa_sendmsg_args {

[Severity: Medium]
The v21 changelog in the patch notes says:

  * Restructure sendmsg API to use the control buffer in a more traditional
    fashion.

This struct, and struct homa_recvmsg_args below, are still placed raw in
msg_control. There is no cmsghdr framing, no SOL_HOMA level and no cmsg
type. The implementation later in the series does the same:

net/homa/homa_plumbing.c:homa_sendmsg() {
    ...
	if (unlikely(msg->msg_control_is_user || !msg->msg_control ||
		     msg->msg_controllen != sizeof(args))) {
    ...
}

How does this work for 32-bit compat callers? ____sys_sendmsg() parses the
control buffer as compat cmsghdr records:

net/socket.c:____sys_sendmsg() {
    ...
	if ((MSG_CMSG_COMPAT & flags) && ctl_len) {
		err =
		    cmsghdr_from_user_compat_to_kern(msg_sys, sock->sk, ctl,
						     sizeof(ctl));
    ...
}

For a new request id is 0, so cmsg_len reads as 0 and CMSG_COMPAT_OK fails
with -EINVAL. Even if parsing succeeded, the buffer is converted to the
64-bit cmsg layout, so the sizeof(args) check in homa_sendmsg() would fail.
HOMAIOCINFO and HOMAIOCRELEASE have no .compat_ioctl either.

On the recvmsg side, ____sys_recvmsg() writes back how much control data
was consumed:

net/socket.c:____sys_recvmsg() {
    ...
	err = put_user((unsigned long)msg_sys->msg_control - cmsg_ptr,
		       &msg->msg_controllen);
    ...
}

Homa never advances msg_control. Will the user's msg_controllen be set to 0
after every successful recvmsg? If so, reusing the msghdr would fail with
"invalid msg_controllen in recvmsg".

> +/* Flag bits for homa_sendmsg_args.flags (see man page for documentation):
> + */
> +#define HOMA_SENDMSG_PRIVATE       0x01

[Severity: Low]
This isn't a bug, but the meaning of HOMA_SENDMSG_PRIVATE is left to a man
page that only exists off-tree. The commit message body is only:

  Note: for man pages, see the Homa Wiki at:
  https://homa-transport.atlassian.net/wiki/spaces/HOMA/overview

The header also never says which setsockopt level SO_HOMA_RCVBUF and
SO_HOMA_SERVER belong to. homa_setsockopt() later in the series says it is
IPPROTO_HOMA, but the UAPI does not.

Could some in-tree documentation be added for this new ABI, at least in
the header kernel-doc?

[ ... ]

> +	 * fragment and is not necessarily aligned. The application now owns
> +	 * these bpages and must eventually return them to Homa, using
> +	 * bpage_offsets in a future recvmsg invocation.
> +	 */
> +	__u32 bpage_offsets[HOMA_MAX_BPAGES];
> +};

[Severity: Low]
This says recvmsg is how bpages get returned. HOMAIOCRELEASE below also
takes this struct and is a second way to return them. Should the kernel-doc
mention that?

The (in/out) labels and the "wait for that specific (private) RPC" meaning
of @id do not apply to a write-only ioctl.

Later in the series, homa_ioc_release() reads only num_bpages,
bpage_offsets and reserved. It rejects a non-zero reserved and ignores id
and completion_cookie. That contract is only described in a kernel-internal
comment, not in the UAPI header.

[ ... ]

> +	__u16 flags;
> +#define HOMA_RPC_BUF_STALL    1
> +#define HOMA_RPC_PRIVATE      2
> +#define HOMA_RPC_RX_READY     4
> +#define HOMA_RPC_RX_COPY      8
> +};

[Severity: Low]
This isn't a bug, but flags sits at offset 180 in struct homa_rpc_info and
leaves 2 bytes of implicit tail padding. sizeof is 184 on x86-64, i386 and
arm, and 182 on 2-byte-aligned ABIs such as m68k. HOMAIOCINFO copies arrays
of these records to userspace.

The other structs in this header use explicit reserved fields, and
Documentation/process/botching-up-ioctls.rst asks for explicit padding.
Could this get an explicit field such as __u16 reserved2 before the ABI is
fixed?

There is no info leak today: homa_rpc_get_info() later in the series does
memset(info, 0, sizeof(*info)) before filling each record.

[ ... ]

> +/* I/O control calls on Homa sockets.*/
> +#define HOMAIOCINFO  _IOWR('h', 0x90, struct homa_info)
> +#define HOMAIOCRELEASE _IOW('h', 0x91, struct homa_recvmsg_args)

[Severity: Low]
HOMAIOCINFO and HOMAIOCRELEASE at the end of this header are built with
_IOWR() and _IOW(). None of the headers included here pull in
<linux/ioctl.h> or <asm/ioctl.h>. That covers linux/in.h, linux/in6.h,
linux/socket.h and linux/types.h.

Consider a userspace program that includes <linux/homa.h> and uses
HOMAIOCINFO. If it does not separately include <sys/ioctl.h> or
<linux/ioctl.h>, it fails to build because _IOWR is undeclared.

The UAPI header compile test does not catch this. It never expands the
macro bodies, so the problem only shows up in a consumer.

Most callers will already have <sys/ioctl.h> for ioctl(2), so this is
minor. Still, UAPI headers are expected to be self-contained. Could
#include <linux/ioctl.h> be added to the include list here?

[Severity: Critical]
Can this let userspace release bpages it no longer owns, and then overflow
pool->free_stack in the kernel?

recvmsg writes num_bpages = 0 back into struct homa_recvmsg_args after it
consumes the offsets. HOMAIOCRELEASE is _IOW, so nothing is written back:

net/homa/homa_plumbing.c:homa_ioc_release() {
    ...
	result = homa_pool_free_bufs(hsk->buffer_pool, args.num_bpages,
				     args.bpage_offsets);
    ...
}

An application that reuses the same args struct, which is the normal
recvmsg pattern, would pass the same offsets again on its next
HOMAIOCRELEASE or recvmsg.

Later in the series, the kernel side only rejects pages whose refcount is
already 0:

net/homa/homa_pool.c:homa_pool_free_bufs() {
    ...
	refs = atomic_dec_if_positive(&pool->refs[bpage_index]);
    ...
}

A per-core partial bpage P holds one reference for the core (taken in
homa_pool_get_pages()) plus one per message stored in it. Releasing a
partial-page offset twice takes refs[P] from 2 to 1 to 0. P is then pushed
onto the free stack while core->page still equals P.

The next small message on that core then does:

net/homa/homa_pool.c:homa_pool_alloc_msg() {
    ...
	atomic_inc(&pool->refs[core->page]);
    ...
}

This takes refs[P] from 0 to 1, and releasing that message pushes P again.
Each cycle adds one to pool->free_bpages with no matching pop.
homa_pool_push_free() only warns before it writes:

net/homa/homa_pool.h:homa_pool_push_free() {
    ...
	WARN_ON_ONCE(pool->free_bpages >= pool->num_bpages);
	pool->free_stack[pool->free_bpages] = index;
	pool->free_bpages++;
}

free_stack is allocated with num_bpages entries. Once free_bpages reaches
num_bpages, will each further cycle write 4 bytes past the end of that
allocation? Later pops in homa_pool_get_pages() would also read out of
bounds.

No privileges are needed. The steps are:

  - create a Homa SOCK_DGRAM socket and set SO_HOMA_RCVBUF
  - receive a small message, for example from the same user's client
    socket over loopback
  - pass the same offset twice to HOMAIOCRELEASE or recvmsg, or repeat it
    within one call
  - repeat the receive and release cycle on the same core

The comment in homa_pool_free_bufs() says a misbehaving application only
corrupts its own buffers. This path appears to corrupt kernel heap memory.

> +
> +#endif /* _UAPI_LINUX_HOMA_H */

[ ... ]

> @@ -0,0 +1,297 @@
> +/* SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+ WITH Linux-syscall-note */
> +
> +/* This file defines the kernel call interface for the Homa
> + * transport protocol.
> + */
> +
> +#ifndef _UAPI_LINUX_HOMA_H
> +#define _UAPI_LINUX_HOMA_H
> +
> +#include <linux/in.h>
> +#include <linux/in6.h>
> +#include <linux/socket.h>
> +#include <linux/types.h>
> +
> +/* IANA-assigned Internet Protocol number for Homa. */
> +#define IPPROTO_HOMA 146
> +
> +/**
> + * define HOMA_MAX_MESSAGE_LENGTH - Maximum bytes of payload in a Homa
> + * request or response message.
> + */
> +#define HOMA_MAX_MESSAGE_LENGTH 1000000
> +
> +/**
> + * define HOMA_BPAGE_SIZE - Number of bytes in pages used for receive
> + * buffers. Must be power of two.
> + */
> +#define HOMA_BPAGE_SIZE (1 << HOMA_BPAGE_SHIFT)
> +#define HOMA_BPAGE_SHIFT 16
> +
> +/**
> + * define HOMA_MAX_BPAGES - The largest number of bpages that will be required
> + * to store an incoming message.
> + */
> +#define HOMA_MAX_BPAGES ((HOMA_MAX_MESSAGE_LENGTH + HOMA_BPAGE_SIZE - 1) >> \
> +		HOMA_BPAGE_SHIFT)
> +
> +/**
> + * define HOMA_MIN_DEFAULT_PORT - The 16 bit port space is divided into
> + * two nonoverlapping regions. Ports 1-32767 are reserved exclusively
> + * for well-defined server ports. The remaining ports are used for client
> + * ports; these are allocated automatically by Homa. Port 0 is reserved.
> + */
> +#define HOMA_MIN_DEFAULT_PORT 0x8000
> +#define HOMA_NUM_DEFAULT_PORTS (0x10000 - HOMA_MIN_DEFAULT_PORT)
> +
> +/**
> + * struct homa_sendmsg_args - Provides information needed by Homa's
> + * sendmsg; passed to sendmsg using the msg_control field.
> + */
> +struct homa_sendmsg_args {
> +	/**
> +	 * @id: 0 means a new request is being sent; nonzero means the
> +	 * message is a reply to the given id.
> +	 */
> +	__u64 id;
> +
> +	/**
> +	 * @completion_cookie: Used only for request messages; will be
> +	 * returned by recvmsg when the RPC completes. Typically used to
> +	 * locate app-specific info about the RPC.
> +	 */
> +	__u64 completion_cookie;
> +
> +	/**
> +	 * @id_out: Used only for request messages. If nonzero, it is
> +	 * the user-space address of a __u64; the id of the new RPC will be
> +	 * stored there.
> +	 */
> +	__u64 id_out;
> +
> +	/**
> +	 * @flags: OR-ed combination of bits that control the operation.
> +	 * See below for values.
> +	 */
> +	__u32 flags;
> +
> +	/** @reserved: Not currently used, must be 0. */
> +	__u32 reserved;
> +};
> +
> +/* Flag bits for homa_sendmsg_args.flags (see man page for documentation):
> + */
> +#define HOMA_SENDMSG_PRIVATE       0x01
> +#define HOMA_SENDMSG_VALID_FLAGS   0x01
> +
> +/**
> + * struct homa_recvmsg_args - Provides information needed by Homa's
> + * recvmsg; passed to recvmsg using the msg_control field.
> + */
> +struct homa_recvmsg_args {
> +	/**
> +	 * @id: (in/out) Initial value is 0 to wait for any shared RPC;
> +	 * nonzero means wait for that specific (private) RPC. Returns
> +	 * the id of the RPC received.
> +	 */
> +	__u64 id;
> +
> +	/**
> +	 * @completion_cookie: (out) If the incoming message is a response,
> +	 * this will return the completion cookie specified when the
> +	 * request was sent. For requests this will always be zero.
> +	 */
> +	__u64 completion_cookie;
> +
> +	/**
> +	 * @num_bpages: (in/out) Number of valid entries in @bpage_offsets.
> +	 * Passes in bpages from previous messages that can now be
> +	 * recycled; returns bpages from the new message.
> +	 */
> +	__u32 num_bpages;
> +
> +	/** @reserved: Not currently used, must be 0. */
> +	__u32 reserved;
> +
> +	/**
> +	 * @bpage_offsets: (in/out) Each entry is an offset into the buffer
> +	 * region for the socket pool. When returned from recvmsg, the
> +	 * offsets indicate where fragments of the new message are stored. All
> +	 * entries but the last refer to full buffer pages (HOMA_BPAGE_SIZE
> +	 * bytes) and are bpage-aligned. The last entry may refer to a bpage
> +	 * fragment and is not necessarily aligned. The application now owns
> +	 * these bpages and must eventually return them to Homa, using
> +	 * bpage_offsets in a future recvmsg invocation.
> +	 */
> +	__u32 bpage_offsets[HOMA_MAX_BPAGES];
> +};
> +
> +/** define SO_HOMA_RCVBUF: setsockopt option for specifying buffer region. */
> +#define SO_HOMA_RCVBUF 10
> +
> +/**
> + * define SO_HOMA_SERVER: setsockopt option for specifying whether a
> + * socket will act as server.
> + */
> +#define SO_HOMA_SERVER 11
> +
> +/** struct homa_rcvbuf_args - setsockopt argument for SO_HOMA_RCVBUF. */
> +struct homa_rcvbuf_args {
> +	/** @start: Address of first byte of buffer region in user space. */
> +	__u64 start;
> +
> +	/** @length: Total number of bytes available at @start. */
> +	__u64 length;
> +};
> +
> +/**
> + * struct homa_rpc_info - Used by HOMAIOCINFO to return information about
> + * a specific RPC.
> + */
> +struct homa_rpc_info {
> +	/**
> +	 * @id: Identifier for the RPC, unique among all RPCs sent by the
> +	 * client node. If the low-order bit is 1, this node is the server
> +	 * for the RPC; 0 means we are the client.
> +	 */
> +	__u64 id;
> +
> +	/** @peer: Address of the peer socket for this RPC. */
> +	union {
> +		struct __kernel_sockaddr_storage storage;
> +		struct sockaddr_in in4;
> +		struct sockaddr_in6 in6;
> +	} peer;
> +
> +	/**
> +	 * @completion_cookie: For client-side RPCs this gives the completion
> +	 * cookie specified when the RPC was initiated. For server-side RPCs
> +	 * this is zero.
> +	 */
> +	__u64 completion_cookie;
> +
> +	/**
> +	 * @tx_length: Length of the outgoing message in bytes, or -1 if
> +	 * the sendmsg hasn't yet been called.
> +	 */
> +	__s32 tx_length;
> +
> +	/**
> +	 * @tx_sent: Number of bytes of the outgoing message that have been
> +	 * transmitted at least once.
> +	 */
> +	__u32 tx_sent;
> +
> +	/**
> +	 * @tx_granted: Number of bytes of the outgoing message that the
> +	 * receiver has authorized us to transmit (includes unscheduled
> +	 * bytes).
> +	 */
> +	__u32 tx_granted;
> +
> +	/** @reserved: Reserved for future use. */
> +	__u32 reserved;
> +
> +	/**
> +	 * @rx_length: Length of the incoming message, in bytes. -1 means
> +	 * the length is not yet known (this is a client-side RPC and
> +	 * no packets have been received).
> +	 */
> +	__s32 rx_length;
> +
> +	/**
> +	 * @rx_remaining: Number of bytes in the incoming message that have
> +	 * not yet been received.
> +	 */
> +	__u32 rx_remaining;
> +
> +	/**
> +	 * @rx_gaps: The number of gaps in the incoming message. A gap is
> +	 * a range of bytes that have not been received yet, but bytes after
> +	 * the gap have been received.
> +	 */
> +	__u32 rx_gaps;
> +
> +	/**
> +	 * @rx_gap_bytes: The total number of bytes in gaps in the incoming
> +	 * message.
> +	 */
> +	__u32 rx_gap_bytes;
> +
> +	/**
> +	 * @rx_granted: The number of bytes in the message that the sender
> +	 * is authorized to transmit (includes unscheduled bytes).
> +	 */
> +	__u32 rx_granted;
> +
> +	/**
> +	 * @flags: Various single-bit values associated with the RPC:
> +	 * HOMA_RPC_BUF_STALL:  The incoming message is currently stalled
> +	 *                      because there is insufficient receiver buffer
> +	 *                      space.
> +	 * HOMA_RPC_PRIVATE:    The RPC has been created as "private"; set
> +	 *                      only on the client side.
> +	 * HOMA_RPC_RX_READY:   The incoming message is complete and has
> +	 *                      been queued waiting for a thread to call
> +	 *                      recvmsg.
> +	 * HOMA_RPC_RX_COPY:    There are packets that have been received,
> +	 *                      whose data has not yet been copied from
> +	 *                      packet buffers to user space.
> +	 */
> +	__u16 flags;
> +#define HOMA_RPC_BUF_STALL    1
> +#define HOMA_RPC_PRIVATE      2
> +#define HOMA_RPC_RX_READY     4
> +#define HOMA_RPC_RX_COPY      8
> +};
> +
> +/**
> + * struct homa_info - In/out argument passed to HOMAIOCINFO. Fields labeled
> + * as "in" must be set by the application; other fields are returned to the
> + * application from the kernel.
> + */
> +struct homa_info {
> +	/**
> +	 * @rpc_info: (in) Address of memory region in which to store
> +	 * information about individual RPCs. Actual type is
> +	 * "struct homa_rpc_info *".
> +	 */
> +	__u64 rpc_info;
> +
> +	/**
> +	 * @rpc_info_length: (in) Number of bytes of storage available at
> +	 * rpc_info.
> +	 */
> +	__u64 rpc_info_length;
> +
> +	/**
> +	 * @bpool_avail_bytes: Number of bytes in the buffer pool for incoming
> +	 * messages that is currently available for new messages.
> +	 */
> +	__u64 bpool_avail_bytes;
> +
> +	/** @port: Port number handled by this socket. */
> +	__u32 port;
> +
> +	/**
> +	 * @num_rpcs: Total number of active RPCs (both server and client) for
> +	 * this socket. The number stored at @rpc_info will be less than this
> +	 * if @rpc_info_length is too small.
> +	 */
> +	__u32 num_rpcs;
> +
> +	/**
> +	 * @error_msg: Provides additional information about the last error
> +	 * returned by a Homa-related kernel call such as sendmsg, recvmsg,
> +	 * or ioctl. Not updated for some obvious return values such as EINTR
> +	 * or EWOULDBLOCK.
> +	 */
> +#define HOMA_ERROR_MSG_SIZE 104
> +	char error_msg[HOMA_ERROR_MSG_SIZE];
> +};
> +
> +/* I/O control calls on Homa sockets.*/
> +#define HOMAIOCINFO  _IOWR('h', 0x90, struct homa_info)
> +#define HOMAIOCRELEASE _IOW('h', 0x91, struct homa_recvmsg_args)
> +
> +#endif /* _UAPI_LINUX_HOMA_H */

[Severity: Low]
The kernel-doc comments for SO_HOMA_RCVBUF and struct homa_rcvbuf_args
are each written on a single line. scripts/kernel-doc only starts a
top-level block when /** is alone on its line; see doc_start in
tools/lib/python/kdoc/kdoc_parser.py. Both entries are therefore
skipped without any warning.

Because the struct header is not recognised, the @start and @length
member comments inside struct homa_rcvbuf_args are dropped as well.

The comments for SO_HOMA_RCVBUF and SO_HOMA_SERVER also use the form
"define NAME:". Documentation/doc-guide/kernel-doc.rst describes
"define NAME - description" instead.

There is no runtime effect. But the rest of this header is in kernel-doc
form, and most of the API description lives off-tree on the wiki. Could
these be converted to the multi-line form, so they are picked up if the
header is run through kernel-doc or pulled into Documentation/?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
