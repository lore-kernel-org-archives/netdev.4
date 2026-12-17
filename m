Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465930;
	b=qMgCBC+HVqGemxB2ozWjcLIcjOeX65R8PJnnaYrNu0CJgOcwE+KlZ8aKdjojulQjmufd
	 awTPU8AABRQBukLlrx/LTvIb45N1A//5//9PuSxrTEdoj8xb55t/xfh/4cOlngQ5no6DF
	 sa4a/3K3HNPX3HsNkNuKKhZa/nY/ow17Q965L65LJ2hbAmFwrjp/TAHpCBveU3tXwvRjj
	 fMuUOngx6lrmB6FszQdGZIm/Q38mcu/SkG+18KTbvupH66bLGyoeufW1mTpTixBXWejMm
	 lulnywXcSe+7rIZX3vmA2OA4NBSkD84o5JT4iX13RST8AF0SocOSkxu33gX5Y2R76cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465930;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=j8BA/HdJ6urvjTyTBkmu4r5Q9z9WZCDe+Sru2yE7vHE=;
	b=YULhI2MnxLwq412EG9bIpnIXp+xEJgEyWL/RKal63feElVQwCEYaGOXeeBnhwQs0tyi4
	 39SFAAly1QC//P3v8/Aeldk6NVUuZAqGsj1H9wdOVctH3rnWC6Gqhf76AwPWtpUZdaDkv
	 19Pc+OPQPi3kT18yyT5FAxMCO4MJm/nAsVxUdlhXI8nt/5wQAza12wRvA3d/3jxSJbmkp
	 b6x4yEVfwoawcpIxgUOBcGAt2BNMAQxgz70GLu3Dsd9leDJO0ynkuNbR0dWeMtNppRgwW
	 xi3SeNSxGhdFik6Saifoc7LAO02E1+xyLC1a9yftzr9XGb0EWP4CS5XFjUBucR06c1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBDUGHec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5949C606A338;
	Thu, 17 Dec 2026 00:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBDUGHec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0A11F00936;
	Thu, 17 Dec 2026 00:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465930;
	bh=j8BA/HdJ6urvjTyTBkmu4r5Q9z9WZCDe+Sru2yE7vHE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gBDUGHec1up06+Al8P5c8A0dtLtmI7ygqNwgu4wz6ng5vTiFKr0FEhZntgbxteWOs
	 VNku+9fnyaLs4W+JnJHoFUZ5KTmWBtObqrDC6hJWQGjrQ8MalTSCZ6r9oCyXyobZs+
	 QxqMXKU7gEKh5TjGAGGWKsu0fGvzQfzUmsOqEsjihxFbl4aGivDft8itiwVGofjG/f
	 Ss2p3cEwgv+MPTgnSHGnToalq1QVeUZ5RCZ4cnElbitNm61S/nNbUuuP6D74+hYueZ
	 Sllm4DIuqeYqn7S9ngqnwLFUr0Xe8V4/zXOGeXbcqNd58CD3C13prxFXyfeEEuRv6q
	 K8Lclxkd8xTJw==
Subject: Re: [PATCH net-next v21 15/15] net: homa: create Makefile and Kconfig
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:29 +0000
Message-ID: <179746592915.3147.7540250098683594962@kernel.org>
In-Reply-To: <20261215214635.67984-16-ouster@cs.stanford.edu>
References: <20261215214635.67984-16-ouster@cs.stanford.edu>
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

Thank you for your contribution! Sashiko AI review found 13 potential
issue(s) to consider.

Critical: 2 · High: 4 · Medium: 5 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] Unprivileged userspace can cause a kernel heap out-of-bounds
  write through the buffer-release path.
- [Critical] net: homa: unconditional frag_list detachment in
  homa_softirq() crashes on IP frags
- [High] net: homa: permanent client RPC hang on invalid msg_length in
  homa_data_pkt()
- [High] net: homa: missing CAP_NET_BIND_SERVICE check for privileged
  ports in homa_bind()
- [High] net: homa: uninitialized abort_count in homa_sock_init() port
  allocation loop
- [High] net: homa: unbounded skb and homa_gap memory exhaustion in
  homa_add_packet()
- [Medium] homa_ioctl() (net/homa/homa_plumbing.c:571-578) returns
  -EINVAL for every command except HOMAIOCRELEASE and HOMAIOCINFO, and…
- [Medium] homa_proto_ops and homav6_proto_ops
  (net/homa/homa_plumbing.c:36-76) set .ioctl = homa_ioctl but do not…
- [Medium] net: homa: homa_recvmsg() leaks bpages and strands RPCs on
  copy_to_user fault
- [Medium] net: homa: signed/unsigned length check bypass in
  homa_getsockopt()
- [Medium] net: homa: uninitialized stack read of sa_family in
  homa_bind() and homa_sendmsg()
- [Low] Two error messages that userspace reads back through
  HOMAIOCINFO's error_msg name a socket option that does not exist:…
- [Low] net: homa: wait_event_interruptible_timeout() return truncated to
  int in homa_sock_wait_wmem()

--

net: homa: create Makefile and Kconfig

This commit adds net/homa/Makefile and net/homa/Kconfig, and hooks Homa
into net/Makefile and net/Kconfig. Before it, the Homa code was not
compiled. With it, the code is built when CONFIG_HOMA is enabled.

> diff --git a/net/Makefile b/net/Makefile
> index e2b25ede017d7..b3cf7d0faa1cd 100644
> --- a/net/Makefile
> +++ b/net/Makefile
> @@ -41,6 +41,7 @@ obj-y				+= 8021q/
>  endif
>  obj-$(CONFIG_IP_QUIC)		+= quic/
>  obj-$(CONFIG_IP_SCTP)		+= sctp/
> +obj-$(CONFIG_HOMA)		+= homa/
>  obj-$(CONFIG_RDS)		+= rds/
>  obj-$(CONFIG_WIRELESS)		+= wireless/
>  obj-$(CONFIG_MAC80211)		+= mac80211/

[Severity: Critical]
This patch makes the Homa buffer pool code reachable. Can an unprivileged
process push the same bpage onto pool->free_stack twice and write past the
end of it?

homa_pool_free_bufs() in net/homa/homa_pool.c takes bpage offsets directly
from userspace. They arrive through HOMAIOCRELEASE via homa_ioc_release(),
or through msg_control in homa_recvmsg().

It decrements pool->refs[] with atomic_dec_if_positive() but never checks
that the caller owns a reference. It also accepts the same offset twice in
one call.

A core's private partial bpage P holds an extra kernel reference.
homa_pool_get_pages() sets refs[P] = 1, then homa_pool_alloc_msg() calls
atomic_inc(), so refs[P] == 2 while core->page == P.

The sequence would look like this:

ioctl(fd, HOMAIOCRELEASE, {num_bpages = 2, offsets = {P << 16, P << 16}})
  homa_pool_free_bufs()
    refs[P]: 2 -> 1 -> 0
    homa_pool_push_free(pool, P)   /* P on free_stack, core->page still P */

next small partial message on the same core
  homa_pool_alloc_msg()
    core->allocated + partial <= HOMA_BPAGE_SIZE, so pages_needed == 0
    atomic_inc(&pool->refs[core->page]);  /* 0 -> 1, P still on free_stack */

application releases that message
  homa_pool_free_bufs()
    refs[P]: 1 -> 0
    homa_pool_push_free(pool, P)   /* P pushed a second time */

Once free_bpages reaches num_bpages, homa_pool_push_free() in
net/homa/homa_pool.h does this:

	WARN_ON_ONCE(pool->free_bpages >= pool->num_bpages);
	pool->free_stack[pool->free_bpages] = index;
	pool->free_bpages++;

The WARN_ON_ONCE() does not stop the store. Doesn't this write past the
kvmalloc_array(num_bpages, sizeof(u32)) allocation?

Each repeat of the cycle raises free_bpages again, so every round writes
further out of bounds. Later homa_pool_get_pages() calls would also read
free_stack[] out of bounds and could give the same bpage to several RPCs.

The comment in homa_pool_free_bufs() says:

	 * corruption affects only the misbehaving application (buffer
	 * pools are not shared across applications).

Does that hold? refs[], free_stack[] and free_bpages are all kernel heap
state.

There are no capable() checks in net/homa. With CONFIG_HOMA=m, the
MODULE_ALIAS_NET_PF_PROTO_TYPE() entries in homa_plumbing.c let an
unprivileged socket() call autoload the module. Loopback traffic between
two of the user's own sockets appears to be enough to trigger this.

The pool and ioctl code came from earlier patches in the series (the
homa_pool.c and homa_plumbing.c patches). This patch is the one that makes
it reachable.

[Severity: Medium]
homa_ioctl() in net/homa/homa_plumbing.c returns -EINVAL for every command
other than HOMAIOCRELEASE and HOMAIOCINFO:

	homa_sock_set_msg(homa_sk(sock->sk), "ioctl opcode isn't supported by Homa");
	return -EINVAL;

sock_do_ioctl() in net/socket.c only falls back to dev_ioctl() when
ops->ioctl returns -ENOIOCTLCMD. The same applies to returning -ENOTTY for
non-socket ioctls:

	err = ops->ioctl(sock, cmd, arg);

	if (err != -ENOIOCTLCMD)
		return err;

Won't generic interface ioctls fail with EINVAL on Homa sockets, on both
the native and compat paths? Examples are SIOCGIFINDEX, SIOCGIFADDR,
SIOCGIFFLAGS, SIOCGIFMTU and SIOCGIFHWADDR.

Non-socket ioctls such as TCGETS from isatty() would also get EINVAL
instead of ENOTTY. Each of these calls also overwrites the socket's
error_msg.

SIOCGIFCONF is not affected, because sock_ioctl() handles it with
dev_ifconf() before it reaches sock_do_ioctl().

Should the unknown-command path return -ENOIOCTLCMD and leave error_msg
unchanged?

[Severity: Medium]
homa_proto_ops and homav6_proto_ops in net/homa/homa_plumbing.c set
.ioctl = homa_ioctl, but neither sets .compat_ioctl.

For a 32-bit process on a 64-bit kernel, compat_sock_ioctl() in
net/socket.c does this:

	if (ops->compat_ioctl)
		ret = ops->compat_ioctl(sock, cmd, arg);
	...
	if (ret == -ENOIOCTLCMD)
		ret = compat_sock_ioctl_trans(file, sock, cmd, arg);

compat_sock_ioctl_trans() has no case for HOMAIOCINFO or HOMAIOCRELEASE.
It returns -ENOIOCTLCMD, and userspace gets ENOTTY.

Does that mean 32-bit compat applications cannot use either Homa ioctl,
including the new HOMAIOCRELEASE path?

struct homa_info and struct homa_recvmsg_args in include/uapi/linux/homa.h
seem to have the same layout for 32-bit and 64-bit userspace. If so, a
.compat_ioctl that calls homa_ioctl(sock, cmd,
(unsigned long)compat_ptr(arg)) should be enough.

[Severity: Low]
This isn't a bug, but homa_ioc_release() and homa_recvmsg() in
net/homa/homa_plumbing.c both set this error message:

	homa_sock_set_msg(hsk, "SO_HOMA_RECVBUF socket option has not been set");

The UAPI option is SO_HOMA_RCVBUF. A comment in net/homa/homa_pool.c has a
similar typo, HOMA_SO_RCVBUF.

[ ... ]

> diff --git a/net/homa/Makefile b/net/homa/Makefile
> --- /dev/null
> +++ b/net/homa/Makefile
> @@ -0,0 +1,16 @@
> +# SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
> +#
> +# Makefile for the Linux implementation of the Homa transport protocol.
> +
> +obj-$(CONFIG_HOMA) += homa.o
> +homa-y:=        homa_incoming.o \
> +		homa_interest.o \
> +		homa_outgoing.o \
> +		homa_peer.o \
> +		homa_plumbing.o \
> +		homa_pool.o \
> +		homa_rpc.o \
> +		homa_sock.o \
> +		homa_timer.o \
> +		homa_tx_pool.o \
> +		homa_utils.o

[Severity: High]
homa_add_packet() in net/homa/homa_incoming.c accepts DATA packets with
no payload. homa_make_header_avl() only requires the packet to hold a
struct homa_data_hdr.

A zero-length packet at offset rpc->msgin.recv_end passes the bounds
check, leaves recv_end where it was, and goes to keep. There it is
queued on rpc->msgin.packets with skb_get(), and bytes_remaining does
not change. homa_data_pkt() also clears rpc->silent_ticks for every
such packet, so the RPC never times out.

Received skbs aren't charged to sk_rmem_alloc or checked against
sk_rcvbuf, and nothing limits the length of msgin.packets. Can't a
remote peer keep adding skbs to an RPC until the host runs out of
memory, unless something is draining them?

The gap list has the same problem. Small packets at advancing offsets
within a HOMA_MAX_MESSAGE_LENGTH message can make homa_gap_alloc()
create hundreds of thousands of struct homa_gap objects with GFP_ATOMIC
for a single RPC. The list is walked linearly in softirq for each new
packet. homa_request_retrans() also allocates a GFP_ATOMIC resend array
whose size grows with the list. A peer can do this on many server RPCs
at once.

Should zero-length DATA packets be dropped? Should there also be a
limit on the receive memory an RPC or socket can hold, and on the
number of gaps per message?

[Severity: High]
homa_sock_init() in net/homa/homa_sock.c declares int abort_count and
never sets it. The default-port loop decrements it each time the
candidate port is already in use. It fails with -EADDRNOTAVAIL once
abort_count drops to 0 or below.

With CONFIG_INIT_STACK_ALL_ZERO, the first collision takes it to -1.
Once enough sockets have been created in a namespace,
hnet->prev_default_port wraps around onto a port that is still open.
At that point socket() fails, even though nearly all default ports
may be free.

Without stack initialization, the starting value is whatever was on
the stack. The loop can fail just as early. If every default port is
in use, it can instead spin for a very long time, taking and dropping
socktab->write_lock.

Any unprivileged user can reach this through socket() and
homa_socket(). Was abort_count meant to start at
HOMA_NUM_DEFAULT_PORTS?

[Severity: Low]
homa_sock_wait_wmem() in net/homa/homa_sock.c stores the return value
of wait_event_interruptible_timeout() in an int result. However, timeo
is a long and the macro returns a long.

On 64-bit kernels, SO_SNDTIMEO can set sk_sndtimeo to jiffies counts
above 2^32. If the remaining time on wakeup is an exact multiple of
2^32, it truncates to 0. The result == 0 test then returns -EWOULDBLOCK
even though wmem became available.

This needs a send timeout of about 50 days or more at HZ=1000, so it
is unlikely to show up in practice. Should result just be a long?

[Severity: Medium]
homa_bind() in net/homa/homa_plumbing.c compares addr->sa_family with
sk->sk_family before it looks at addr_len. homa_sendmsg() does the same
with addr->sa.sa_family before it checks msg->msg_namelen against
sizeof(struct sockaddr_in).

__sys_bind() and ___sys_sendmsg() in net/socket.c keep the address in
an uninitialized struct sockaddr_storage on the stack.
move_addr_to_kernel() copies only as many bytes as the caller passed.
With addr_len of 0 or 1, or msg_namelen of 1, some or all of sa_family
comes from stale stack contents.

The impact is small. KMSAN will flag it, and the error code the caller
gets back depends on leftover stack bytes. Could the length checks be
done before the family checks, as inet_bind_sk() and udp_sendmsg() do?

[Severity: Critical]
homa_softirq() in net/homa/homa_plumbing.c treats every skb on
skb_shinfo(skb)->frag_list as a separate Homa packet. It moves the list
to skb->next and sets frag_list to NULL, but leaves skb->len and
skb->data_len unchanged.

Reassembled IP fragments break that assumption.
inet_frag_reasm_finish() in net/ipv4/inet_fragment.c leaves fragments
it can't coalesce on the head's frag_list and adds their lengths to
head->len and head->data_len. IPv6 reassembly uses the same helper.

When such a packet reaches homa_softirq(), there seem to be two
problems.

First, the head now has data_len > 0 but no frag_list. If its linear
part is shorter than HOMA_MAX_HEADER, homa_make_header_avl() calls
pskb_may_pull(). __pskb_pull_tail() then looks for the missing bytes on
frag_list and finds nothing. Won't that hit the BUG_ON(!list) there?

Second, each detached fragment is handled as a Homa packet of its own.
The fragment headers were already pulled during reassembly. For IPv6,
the transport header of a trailing fragment still points at its
fragment header, which lies before skb->data. So
skb_transport_header(skb) - skb->data is negative, and that value is
passed to __skb_pull() as an unsigned length. On 64-bit this moves
skb->data almost 4GB forward. When the offset happens to be 0, the
fragment payload is simply parsed as a Homa header.

Any remote host can send fragmented IPPROTO_HOMA packets. This looks
like a remote crash as soon as CONFIG_HOMA is built in or the module
is loaded.

How is homa_softirq() meant to tell its own batched packets apart from
a fragment list? Should skbs coming out of reassembly be linearized,
or dropped, before the frag_list is split?

[Severity: Medium]
homa_getsockopt() in net/homa/homa_plumbing.c copies *optlen into a
signed int len. It then tests len < sizeof(rcvbuf_args) for
SO_HOMA_RCVBUF and len < sizeof(is_server) for SO_HOMA_SERVER.

sizeof() yields a size_t, so len is converted to unsigned for the
comparison and a negative value becomes a huge one. The check passes,
len is replaced with the option size, and the option is copied out
with a return of 0.

do_sock_getsockopt() in net/socket.c doesn't reject a negative optlen
before calling ops->getsockopt. A caller passing -1 therefore gets
success instead of -EINVAL. Nothing beyond the option size is written,
so this is an ABI problem rather than a memory safety one.

Could homa_getsockopt() reject len < 0 up front, the way
udp_lib_getsockopt() and do_tcp_getsockopt() do?

[Severity: High]
homa_proto_ops and homav6_proto_ops in net/homa/homa_plumbing.c both
use homa_bind() as .bind, so __inet_bind() and __inet6_bind() are never
called. Those functions are where the
inet_port_requires_bind_service() and
ns_capable(net->user_ns, CAP_NET_BIND_SERVICE) checks are done.

homa_bind() passes the port to homa_sock_bind(), and homa_sock_bind() in
net/homa/homa_sock.c only rejects ports at or above
HOMA_MIN_DEFAULT_PORT. There is no capable() check anywhere in
net/homa.

Doesn't this let any unprivileged user bind a Homa server socket to a
port below ip_unprivileged_port_start? That user could then pose as a
service that other hosts expect to be run by a privileged process.

If Homa's port space is meant to work differently, please say so in the
commit message or the man page. Otherwise, should homa_sock_bind()
apply inet_port_requires_bind_service() and CAP_NET_BIND_SERVICE the
way __inet_bind() does?

[Severity: High]
homa_data_pkt() in net/homa/homa_incoming.c sets rpc->state to
RPC_INCOMING on the first DATA packet of a response. Only after that
does it call homa_message_in_init(rpc, ntohl(h->msg_length)). If that
call fails, the packet is dropped but rpc->state stays RPC_INCOMING.

homa_message_in_init() returns -EINVAL when msg_length is 0 or larger
than HOMA_MAX_MESSAGE_LENGTH. homa_pool_alloc_msg() fails with -ENOMEM
when no buffer pool has been set up. In either case
rpc->msgin.length is still -1, rpc->msgin.num_bpages is 0, and the RPC
is not on pool->waiting_for_bufs.

After that, every DATA packet for the RPC sees RPC_INCOMING, skips
initialization, and is dropped because msgin.num_bpages is 0.

homa_timer_check_rpc() in net/homa/homa_timer.c reads RPC_INCOMING
with num_bpages == 0 as "waiting for buffer space". It goes to
withholding and then not_waiting, which clears rpc->silent_ticks on
every tick, so the RPC never times out.

Doesn't this mean a single DATA packet with a bad msg_length leaves the
client RPC stuck forever? That packet can come from a misbehaving
server. It can also come from any host that guesses the RPC id,
because client ids are handed out in steps of 2 from next_outgoing_id.
A thread waiting in recvmsg() for the RPC blocks until it is
signalled. The RPC and its sk_wmem_alloc charge are held until the
socket is closed.

Should rpc->state change only after homa_message_in_init() succeeds,
with a bad msg_length aborting the RPC? For the no-pool case, is
aborting the right thing, or should the RPC wait for buffers as it
does when the pool is only full?

[Severity: Medium]
homa_recvmsg() in net/homa/homa_plumbing.c gives the application
ownership of the receive buffers before it knows it can report them
to the application.

Once a message has been received, control.num_bpages and
control.bpage_offsets are filled from rpc->msgin. Then
rpc->msgin.num_bpages is set to 0 so that homa_rpc_end() and
homa_rpc_reap() won't free the bpages. A client RPC is then ended, and
a server RPC moves to RPC_IN_SERVICE.

The final copy_to_user() of control to msg->msg_control_user only runs
after the RPC is unlocked and released. If that copy faults,
homa_recvmsg() sets result to -EFAULT and returns.

The copy_from_user() at the start of the function works on a read-only
mapping. So a read-only msg_control buffer is enough to reach this
path, and so is another thread unmapping the buffer during the call.

What happens to the bpages in control.bpage_offsets in that case? The
RPC no longer owns them, and userspace never learned their offsets, so
it can't return them through HOMAIOCRELEASE either. Don't they stay
allocated in hsk->buffer_pool until the socket is closed?

For a server RPC, the application also never saw control.id, so it
has no way to send the response. homa_timer() skips RPCs in
RPC_IN_SERVICE, so the RPC also stays around until the socket is
closed.

Should the -EFAULT path return the bpages with homa_pool_free_bufs()
and end a server RPC that was just moved to RPC_IN_SERVICE?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
