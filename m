Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465929;
	b=TGWQsMx6aYmRr09tiHx2ZFqYvZ/Sbqvgx8/2C3Frrk8dWN5jwLeDp8ajziFKQ4SqpIEo
	 xaAxbeRZz4IqFNo94/BL4D35qOHcSlmgxvtyA5j3ec49hREo93eKFRFX56axacwrHJWn7
	 6FoYolxCvNa6a34iceaKAKsiXqck3v4oJGcA6B3r8jlKLwb5lIVopqDy2DB+Tf0W3q9Vs
	 Vu2N57JOp62mumVXgchyrGT7TavJDG33Kk6JHm3vi7IDy6MSKDdF5nTO9+tqxScZUoyC7
	 OKNSsSSyznGIujtqOVE2jiSsRcHVTVvZ23hYVa4PWWJzQ7bXNgI2mZc9i6tfSLdFwgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465929;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=j/JvP5Ys40Av9/Awi9l0upvNHT2z4XKK4/h0H8rE5Co=;
	b=lMrYHFP1bYhy8d8q4lT1LHdJnXkaR6VzP/7Nm+xwqhcEOmeqyRYZZtQfbh/daawDLN/u
	 AsR6Xg6SnOSZdiYAuZdqWZXR/t5baWsFoPjdg1AKypfaqzk2NyKXcv4u/zrAU/z9fovHI
	 PSfAJMYgvg/JFmZNDKtmg7axpKDbyS/oZwjYIdJk0U1vcvqzTdTD6NSZkqf102RtlF1j7
	 jhBtyPv7jsNM0yJ2O2phK8eu1Asy2GixgzHo17FQqIPelJliQTb6wS5lsyWi4lacwdfjf
	 WJkl9vV8G+bxu+nnG7/CJ+vP+i5lN7KfkKIM4mWvdm1qqeI6h7Y/N0WCIuHiasUowHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GndXfNum;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EB1606A332;
	Thu, 17 Dec 2026 00:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GndXfNum
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63EB81F00936;
	Thu, 17 Dec 2026 00:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465929;
	bh=j/JvP5Ys40Av9/Awi9l0upvNHT2z4XKK4/h0H8rE5Co=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GndXfNumak0RR3NKVAcgQKe6Z4TAyhXCvvD3gqchJuLsd4e3WJz9ORSRFkhSDeGcL
	 GmGgxW+rnIMy+5/7QOCMgxa5z5aNiE3k0sMzGJAPoQOHeoj/weDUGxlZYdHbF8zTcJ
	 0X7DkN1lLLQoFBeYxgi7qX1jBjjqSS/yYULLLfaAjJoldhTdCW/vBvvySn3llGsUs0
	 XLnZ3zwgb7zVCYcK6gBIfeyfHDDjDxKW+QJOQqxCMnGhC066wMfe3n2u8qZOjFCUg6
	 N6gtvcD0QMaovtefmz69eTbs0EXRh/rPCiy6qrUs4vhcnMrKq5/uJdiMJWjAZKpayM
	 509N82gJiEhKw==
Subject: Re: [PATCH net-next v21 14/15] net: homa: create homa_plumbing.c
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:27 +0000
Message-ID: <179746592799.3147.9726338107423421404@kernel.org>
In-Reply-To: <20261215214635.67984-15-ouster@cs.stanford.edu>
References: <20261215214635.67984-15-ouster@cs.stanford.edu>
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

Thank you for your contribution! Sashiko AI review found 36 potential
issue(s) to consider.

Critical: 2 · High: 5 · Medium: 18 · Low: 11

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] homa_softirq() (net/homa/homa_plumbing.c:1102-1116) assumes
  skb_shinfo(skb)->frag_list holds independent packets built by a 'Homa…
- [Critical] This patch adds two unprivileged entry points: the
  HOMAIOCRELEASE ioctl (homa_ioc_release) and the release-on-recvmsg…
- [High] homa_err_handler_v4()/homa_err_handler_v6() abort every RPC in
  the netns whose peer is the destination address in the ICMP error's…
- [High] net: homa: homa_softirq() batches packets without matching dport
- [High] net: homa: uninitialized abort_count in homa_sock_init()
- [High] net: homa: per-netns homa_net_exit() calls global scans and
  rcu_barrier()
- [High] net: homa: homa_sendmsg() and homa_poll() hang indefinitely on
  unreaped dead RPCs
- [Medium] homa_err_handler_v4() maps every ICMP_DEST_UNREACH code except
  PORT_UNREACH and PROT_UNREACH to -EHOSTUNREACH, and that includes…
- [Medium] homa_load() makes Homa reachable from user space and the
  network (inet_register_protosw at line 234, inet6_register_protosw,…
- [Medium] The changelog says sendmsg uses the control buffer 'in a more
  traditional fashion', but homa_sendmsg() and homa_recvmsg() treat…
- [Medium] homa_ioctl() returns -EINVAL, and overwrites hsk->error_msg,
  for every command except HOMAIOCRELEASE/HOMAIOCINFO.
- [Medium] homa_sendmsg's return contract is inconsistent.
- [Medium] homa_timer_main() sleeps between 1 ms ticks with
  set_current_state(TASK_UNINTERRUPTIBLE) (line 1328).
- [Medium] homa_recvmsg() hands ownership of the message's bpages to the
  application (rpc->msgin.num_bpages = 0 at line 1027) and moves server…
- [Medium] homa_bind() accepts any server port below
  HOMA_MIN_DEFAULT_PORT (0x8000) from any user, including ports below…
- [Medium] SO_HOMA_RCVBUF stores a raw user virtual address in the buffer
  pool and probes it only in the setter's mm (homa_setsockopt).
- [Medium] net: homa: homa_setsockopt/getsockopt() reject SOL_IP and
  SOL_IPV6 options
- [Medium] net: homa: always-on 1 ms hrtimer kthread prevents CPU idle
- [Medium] net: homa: signed/unsigned bug in homa_getsockopt() accepts
  negative optlen
- [Medium] net: homa: homa_recvmsg() dirties read-mostly error_msg on
  EAGAIN/EINTR
- [Medium] net: homa: missing release/acquire barriers on
  hsk->protect_count
- [Medium] net: homa: homa_bind() ignores local IP address and bypasses
  cgroup BPF bind hooks
- [Medium] net: homa: homa_poll() misses write-space re-check after
  setting nospace flags
- [Medium] net: homa: concurrent private homa_recvmsg() races with
  homa_copy_to_user()
- [Medium] net: homa: homa_ioc_info() uses kmalloc_objs() while blocking
  RPC reaping
- [Low] Two items in the v21 changelog are not in the code at the end of
  the series.
- [Low] The module aliases hard-code type 2 for SOCK_DGRAM:
  MODULE_ALIAS_NET_PF_PROTO_TYPE(PF_INET, 146, 2) and the PF_INET6…
- [Low] The kernel-doc for homa_socket() says 'Return: always 0
  (success)', but the function returns homa_sock_init().
- [Low] homa_ioc_release() (line 551) and homa_recvmsg() (line 943) set
  the user-visible error_msg 'SO_HOMA_RECVBUF socket option has not been…
- [Low] homa_proto_ops and homav6_proto_ops set .set_peek_off =
  sk_set_peek_off (lines 54 and 75), so setsockopt(SO_PEEK_OFF) succeeds…
- [Low] include/uapi/linux/homa.h documents both
  homa_sendmsg_args.completion_cookie and id_out as 'Used only for…
- [Low] The kernel-docs for homa_err_handler_v4 and homa_err_handler_v6
  say 'Return: zero, or a negative errno if the error couldn't be…
- [Low] homa_bind() reads addr->sa_family (line 362) before validating
  addr_len, and homa_sendmsg() reads addr->sa.sa_family (line 784)…
- [Low] homa_getsockopt(SO_HOMA_RCVBUF) takes hsk->main_lock
  (homa_sock_lock, line 705) around homa_pool_get_rcvbuf().
- [Low] homa_setsockopt(SO_HOMA_SERVER) writes hsk->is_server (lines
  658/660) with no lock and no WRITE_ONCE.
- [Low] net: homa: homa_make_header_avl() accepts unassigned opcodes
  0x11, 0x15, 0x16

--

net: homa: create homa_plumbing.c

This commit adds homa_plumbing.c, which connects Homa to the rest of the
kernel. It contains the proto/proto_ops/protosw tables, the IPv4/IPv6
protocol and ICMP error handlers, module load/unload and the timer kthread.
It also adds the top-level socket operations (bind, ioctl, setsockopt,
getsockopt, sendmsg, recvmsg, poll) and the receive softirq handler.

> diff --git a/net/homa/homa_plumbing.c b/net/homa/homa_plumbing.c
> new file mode 100644
> index 0000000000000..4ff5dbca144b2
> --- /dev/null
> +++ b/net/homa/homa_plumbing.c
> @@ -0,0 +1,1386 @@

[ ... ]

> +	.sendmsg	   = inet_sendmsg,
> +	.recvmsg	   = inet_recvmsg,
> +	.mmap		   = sock_no_mmap,
> +	.set_peek_off	   = sk_set_peek_off,
> +};

[Severity: Low]
This isn't a bug, but is .set_peek_off = sk_set_peek_off intended here and in
homav6_proto_ops? setsockopt(SO_PEEK_OFF) will succeed on Homa sockets, but
homa_recvmsg() never looks at sk_peek_off or MSG_PEEK.

A recvmsg() with MSG_PEEK still consumes the RPC: client RPCs are ended and
server RPCs move to RPC_IN_SERVICE.

[ ... ]

> +	inet_register_protosw(&homa_protosw);
> +	init_protosw = true;

[ ... ]

> +	timer_kthread = kthread_create(homa_timer_main, homa, "homa_timer");
> +	if (IS_ERR(timer_kthread)) {
> +		status = PTR_ERR(timer_kthread);
> +		pr_err("couldn't create Homa timer thread: error %d\n",
> +		       status);
> +		timer_kthread = NULL;
> +		goto error;
> +	}

[Severity: Medium]
Can this error path free state that live sockets still reference? Once
inet_register_protosw() and the add_protocol calls have run, user space can
create Homa sockets, because try_module_get() succeeds in
MODULE_STATE_COMING. Packets can also start to arrive.

If kthread_create() then fails (-ENOMEM, or -EINTR when insmod gets a fatal
signal), the error path unregisters everything and calls homa_destroy(). That
frees homa->socktab and homa->peertab while those sockets still reach them
through hsk->homa.

The failure path in do_init_module() also frees the module without waiting
for its refcount. The sockets' proto and proto_ops would then point into
freed module memory.

Would it be safer to create the timer thread before the protocol is
registered?

[ ... ]

> +int homa_bind(struct socket *sock, struct sockaddr_unsized *addr, int addr_len)
> +{
> +	union sockaddr_in_union *addr_in = (union sockaddr_in_union *)addr;
> +	struct homa_sock *hsk = homa_sk(sock->sk);
> +	int port = 0;
> +
> +	if (unlikely(addr->sa_family != sock->sk->sk_family)) {
> +		homa_sock_set_msg(hsk, "address family in bind address didn't match socket");
> +		return -EAFNOSUPPORT;
> +	}

[Severity: Low]
Is addr->sa_family read here before addr_len has been checked?
move_addr_to_kernel() copies only addr_len bytes into an uninitialized
on-stack sockaddr_storage.

With addr_len of 0, this branches on uninitialized stack data. KMSAN would
report it, and the errno returned (EAFNOSUPPORT vs EINVAL) would be
nondeterministic. inet_bind_sk() checks the length first.

homa_sendmsg() has the same ordering: addr->sa.sa_family is compared before
msg_namelen is checked.

> +	if (addr_in->in6.sin6_family == AF_INET6) {

[ ... ]

> +		port = ntohs(addr_in->in4.sin_port);
> +	}
> +	return homa_sock_bind(hsk->hnet, hsk, port);
> +}

[Severity: Medium]
Is it intended that only the port is taken from the address? The IP
address in sin_addr/sin6_addr is neither recorded nor rejected. A
bind() to 127.0.0.1 or ::1 therefore succeeds while the socket keeps
accepting packets on every local address. An application that binds
to loopback to keep a service private would silently be reachable
from the network.

The bind op in both proto_ops tables also points directly at
homa_bind() rather than going through inet_bind_sk() or
inet6_bind_sk(). So the BPF_CGROUP_RUN_PROG_INET_BIND_LOCK hooks for
CGROUP_INET4_BIND and CGROUP_INET6_BIND, and the post-bind hooks,
never run for Homa sockets. That lets a task sidestep cgroup bind
policies by using Homa.

Should a non-wildcard address be rejected with -EADDRNOTAVAIL until
it is supported? And should the cgroup bind hooks be called here?

[Severity: Medium]
Should there be a privileged port check before homa_sock_bind()? That
function only rejects ports in the automatically assigned range and ports
already in use.

As a result, an unprivileged user can bind ports below
ip_unprivileged_port_start, such as 80. inet_bind_sk() handles this with
inet_port_requires_bind_service() and ns_capable(..., CAP_NET_BIND_SERVICE).

[ ... ]

> +	snprintf(hinfo.error_msg, HOMA_ERROR_MSG_SIZE, "%s",
> +		 READ_ONCE(hsk->error_msg));

[Severity: Low]
This isn't a bug, but the v21 changelog says:

  * Use scnprintf instead of snprintf to prevent buffer overflows.

homa_ioc_info() still uses snprintf() here, and there is no scnprintf()
anywhere in net/homa. The changelog also says:

  * Clamp sysctl values to prevent invalid configurations.

However, net/homa registers no sysctl table or handler. The only references
are comments such as "Set externally via sysctl" in struct homa
(homa_impl.h) and in homa_peer.h.

Were these two changes dropped from v21?

[ ... ]

> +	if (args.reserved || args.num_bpages > HOMA_MAX_BPAGES) {
> +		homa_sock_set_msg(hsk, "invalid HOMAIOCRELEASE arguments");
> +		return -EINVAL;
> +	}
> +	if (!homa_pool_exists(hsk->buffer_pool)) {
> +		homa_sock_set_msg(hsk, "SO_HOMA_RECVBUF socket option has not been set");
> +		return -EINVAL;
> +	}

[Severity: Low]
This isn't a bug, but the option in include/uapi/linux/homa.h is
SO_HOMA_RCVBUF. There is no SO_HOMA_RECVBUF. homa_recvmsg() uses the same
string.

> +	result = homa_pool_free_bufs(hsk->buffer_pool, args.num_bpages,
> +				     args.bpage_offsets);

[Severity: Critical]
Can user space overflow pool->free_stack[] through this ioctl?
homa_pool_free_bufs() only checks that each bpage index is below num_bpages.
It has no ownership or duplicate check:

homa_pool_free_bufs() in net/homa/homa_pool.c:
	refs = atomic_dec_if_positive(&pool->refs[bpage_index]);
	...
	if (refs == 0) {
		...
		homa_pool_push_free(pool, bpage_index);

A core's private bpage P holds one reference for the core plus one for each
small message placed in it. After one small message (refs == 2), the same
offset can be passed twice in one HOMAIOCRELEASE call. That takes refs from
2 to 1 to 0, so P is pushed onto free_stack while core->page still points
at P.

Later small messages on that core then do this in homa_pool_alloc_msg()
without popping P:

	atomic_inc(&pool->refs[core->page]);

Releasing such a message takes refs from 1 to 0 and pushes P again. Each
round adds a push with no matching pop. homa_pool_push_free() only warns
before writing:

homa_pool_push_free() in net/homa/homa_pool.h:
	WARN_ON_ONCE(pool->free_bpages >= pool->num_bpages);
	pool->free_stack[pool->free_bpages] = index;
	pool->free_bpages++;

Once free_bpages reaches num_bpages, doesn't every further push write an
attacker-chosen u32 past the end of the kvmalloc'd free_stack array?

The same offsets also reach homa_pool_free_bufs() from homa_recvmsg() via
control.bpage_offsets. Any local user who sets SO_HOMA_RCVBUF and sends
small requests to itself over loopback can drive this.

The pool code has a comment saying such corruption only affects the
misbehaving application. That doesn't seem to hold, since free_stack is
kernel memory.

[ ... ]

> +	if (cmd == HOMAIOCINFO)
> +		return homa_ioc_info(sock, arg);
> +	homa_sock_set_msg(homa_sk(sock->sk), "ioctl opcode isn't supported by Homa");
> +	return -EINVAL;
> +}

[Severity: Medium]
Should unknown commands return -ENOIOCTLCMD here? sock_do_ioctl() only falls
back to the generic handling when ops->ioctl returns -ENOIOCTLCMD:

sock_do_ioctl() in net/socket.c:
	if (err != -ENOIOCTLCMD)
		return err;

With -EINVAL, standard ioctls such as SIOCGIFINDEX or SIOCGIFADDR fail on
Homa sockets. Unknown commands also return EINVAL rather than ENOTTY, and
each probe overwrites hsk->error_msg.

[ ... ]

> + * Return: always 0 (success).
> + */
> +int homa_socket(struct sock *sk)
> +{
> +	return homa_sock_init(homa_sk(sk));
> +}

[Severity: High]
This makes homa_sock_init() reachable from socket(2), so is
abort_count in that function ever initialized? In net/homa/homa_sock.c
(added earlier in this series) it is declared without an initializer.
The default port allocation loop then does abort_count-- followed by
if (abort_count <= 0) whenever homa_sock_find() reports that the
candidate port is already in use.

With CONFIG_INIT_STACK_ALL_ZERO, the counter starts at 0. The first
such collision after hnet->prev_default_port wraps then makes socket()
fail with -EADDRNOTAVAIL, even when thousands of default ports are
free.

Without that option, the counter starts with stack garbage. The loop
either gives up at once, or keeps retaking socktab->write_lock for a
very long time when the range really is exhausted.

Should it start at the size of the default port range, for example
65536 - HOMA_MIN_DEFAULT_PORT?

[Severity: Low]
This isn't a bug, but the kernel-doc says this always returns 0, while
homa_sock_init() returns PTR_ERR(buffer_pool) when homa_pool_alloc() fails.

[ ... ]

> +		ret = homa_pool_set_region(hsk->buffer_pool,
> +					   u64_to_user_ptr(args.start),
> +					   args.length);

[Severity: Medium]
Does the pool need to record which mm registered the region? Only the raw
user address is stored, and the probe above runs in the setter's mm.

Message data is written later by homa_copy_to_user(), using
import_ubuf(READ, dst, ...) in the context of whichever task calls
recvmsg().

Suppose the socket fd is passed to another process over SCM_RIGHTS, and that
process calls recvmsg() with a homa_recvmsg_args control buffer. Wouldn't
network payload then be written into the receiver's address space, at
addresses chosen by the process that set SO_HOMA_RCVBUF?

> +	} else if (optname == SO_HOMA_SERVER) {

[ ... ]

> +		if (arg)
> +			hsk->is_server = true;
> +		else
> +			hsk->is_server = false;

[Severity: Low]
Does this unlocked plain store race with the other accesses to
hsk->is_server? homa_sock_bind() writes the field under homa_sock_lock() and
socktab->write_lock. homa_dispatch_pkts() reads it locklessly in softirq:

	if (!hsk || (!homa_is_client(id) && !hsk->is_server)) {

KCSAN would flag this. WRITE_ONCE()/READ_ONCE() would annotate it.

[ ... ]

> +		homa_sock_lock(hsk);
> +		homa_pool_get_rcvbuf(hsk->buffer_pool, &rcvbuf_args);
> +		homa_sock_unlock(hsk);

[Severity: Low]
Does homa_sock_lock() serialize anything here? homa_pool_set_region()
publishes num_bpages and then region (with smp_store_release()) under
pool->lock, not the socket lock. homa_pool_get_rcvbuf() reads both with
plain loads:

	args->start = (uintptr_t)pool->region;
	args->length = (u64)pool->num_bpages << HOMA_BPAGE_SHIFT;

A getsockopt() racing with the first SO_HOMA_RCVBUF could return a non-NULL
start together with a length of 0.

[ ... ]

> +	/* Validate msg_control (it better have been copied to kernel space). */
> +	if (unlikely(msg->msg_control_is_user || !msg->msg_control ||
> +		     msg->msg_controllen != sizeof(args))) {
> +		homa_sock_set_msg(hsk, "invalid msg_controllen in sendmsg");
> +		result = -EINVAL;
> +		goto error;
> +	}
> +	memcpy(&args, msg->msg_control, sizeof(args));

[Severity: Medium]
The v21 changelog says sendmsg now uses "the control buffer in a more
traditional fashion". However, msg_control is still treated as a raw struct
homa_sendmsg_args with no cmsghdr framing. Does this work for compat tasks?

With MSG_CMSG_COMPAT, ____sys_sendmsg() parses the buffer as cmsghdrs before
Homa sees it:

	if ((MSG_CMSG_COMPAT & flags) && ctl_len) {
		err =
		    cmsghdr_from_user_compat_to_kern(msg_sys, sock->sk, ctl,
						     sizeof(ctl));

For a request, homa_sendmsg_args.id is 0. The first u32, read as cmsg_len,
is therefore 0, CMSG_COMPAT_OK fails and sendmsg returns -EINVAL. It looks
like 32-bit tasks cannot send Homa requests at all.

On the receive side, homa_recvmsg() writes through msg->msg_control_user
without advancing msg_control. ____sys_recvmsg() therefore reports
msg_controllen back as 0:

	err = put_user((unsigned long)msg_sys->msg_control - cmsg_ptr,
		       &msg->msg_controllen);

Reusing the same msghdr then fails with "invalid msg_controllen in recvmsg"
unless user space resets the field each time.

homa_recvmsg() also calls copy_from_user() on msg_control_user without
checking msg_control_is_user. None of this is described in the uAPI header.

[ ... ]

> +		if (args.completion_cookie != 0) {
> +			homa_sock_set_msg(hsk, "completion_cookie must be zero when sending responses");
> +			result = -EINVAL;
> +			goto error;
> +		}

[Severity: Low]
This isn't a bug, but include/uapi/linux/homa.h documents both
completion_cookie and id_out as "Used only for request messages". For
responses, a non-zero completion_cookie is rejected, while a non-zero id_out
is silently ignored.

Should the two fields be validated the same way? Should the header also say
they must be zero for responses?

> +		canonical_dest = canonical_ipv6_addr(addr);
> +
> +		rpc = homa_rpc_find_server(hsk, &canonical_dest, id);
> +		if (!rpc) {
> +			/* Return without an error if the RPC doesn't exist;
> +			 * this could be totally valid (e.g. client is
> +			 * no longer interested in it).
> +			 */
> +			return 0;
> +		}

[Severity: Medium]
Should this return length rather than 0? The normal success paths now return
length, matching the v21 changelog ("return message length as successful
result").

When the RPC dies during homa_tx_copy_from_user(), the function also falls
through to return length. The same "RPC went away" case therefore returns
either 0 or length, depending on timing.

The kernel-doc for homa_sendmsg() still says "Return: 0 on success", which
matches neither path.

[ ... ]

> +		rpc->msgin.num_bpages = 0;
> +		if (homa_is_client(rpc->id)) {
> +			homa_route_add_ack(rpc);
> +			homa_rpc_end(rpc);
> +		} else {
> +			rpc->state = RPC_IN_SERVICE;
> +		}
> +	}

[ ... ]

> +	if (unlikely(copy_to_user(msg->msg_control_user,
> +				  &control, sizeof(control)))) {
> +		homa_sock_set_msg(hsk, "couldn't update homa_recvmsg_args argument to recvmsg: read-only?");
> +		result = -EFAULT;
> +	}

[Severity: Medium]
What happens to the bpages and the server RPC if this final copy_to_user()
fails? By this point the bpages have been handed to the application
(rpc->msgin.num_bpages = 0), and server RPCs are already in RPC_IN_SERVICE.

If the control buffer is readable but not writable, the initial
copy_from_user() succeeds and this copy fails. User space then never learns
the RPC id or the bpage_offsets.

Wouldn't those bpages stay allocated until the socket is closed, with the
server RPC left in RPC_IN_SERVICE and no way to send a reply?

[ ... ]

> +	skb->next = skb_shinfo(skb)->frag_list;
> +	skb_shinfo(skb)->frag_list = NULL;
> +	packets = skb;
> +	prev_link = &packets;
> +	for (skb = packets; skb; skb = next) {
> +		next = skb->next;
> +
> +		/* It's possible that the IP header hasn't been removed yet
> +		 * (this happens for GRO packets on the frag_list, since they
> +		 * aren't handled explicitly by IP). If that's the case,
> +		 * strip the IP header here.
> +		 */
> +		header_offset = skb_transport_header(skb) - skb->data;
> +		if (header_offset)
> +			__skb_pull(skb, header_offset);
> +
> +		if (!homa_make_header_avl(skb)) {

[Severity: Critical]
Where does a frag_list built by "the Homa GRO mechanism" come from? This
series has no inet_add_offload() or gro_receive in net/homa. The only way a
delivered Homa skb gets a frag_list is IPv4/IPv6 reassembly.

inet_frag_reasm_finish() puts the fragments it cannot coalesce on the head's
frag_list and adds their bytes to the head:

	head->data_len += fp->len;
	head->len += fp->len;
	head->truesize += fp->truesize;

This loop unlinks the frag_list without reducing head->len or
head->data_len. homa_make_header_avl() then calls pskb_may_pull() with a
length clamped to the stale skb->len.

If the head's own data is shorter than that (for example, a first IPv4
fragment that carries only 8 bytes of payload), can __pskb_pull_tail() hit
this?

	BUG_ON(skb_copy_bits(skb, skb_headlen(skb),
			     skb_tail_pointer(skb), delta));

For IPv6, ip6_frag_queue() moves skb->data past the fragment header:

	if (!pskb_pull(skb, (u8 *) (fhdr + 1) - skb->data))

Non-head fragments keep transport_header pointing at that header, so
header_offset is -8 here. __skb_pull() takes an unsigned int. Wouldn't
skb->data then move forward by about 4GB on 64-bit, so that the later
homa_common_hdr access goes through a wild pointer?

Even when nothing crashes, each continuation fragment is parsed and
dispatched as an independent Homa packet, and the head is processed with an
inflated length.

Fragments land on frag_list in common cases, such as datagrams with more
than MAX_SKB_FRAGS fragments, or cloned skbs. Reassembly runs for any
protocol 146 datagram once the module is loaded, so a remote sender can
trigger this.

[ ... ]

> +/**
> + * homa_err_handler_v4() - Invoked by IP to handle an incoming error
> + * packet, such as ICMP UNREACHABLE.
> + * @skb:    The incoming packet; skb->data points to the byte just after
> + *          the ICMP header (the first byte of the embedded packet IP header).
> + * @skb:   The incoming packet.
> + * @info:  Information about the error that occurred?
> + *
> + * Return: zero, or a negative errno if the error couldn't be handled here.
> + */

[Severity: Low]
This isn't a bug, but @skb is documented twice here. Both
homa_err_handler_v4() and homa_err_handler_v6() always return 0, despite the
"negative errno" in their Return: lines.

Also, the homa_bind() kernel-doc describes @addr_len as "Number of bytes in
uaddr", but the parameter is named addr.

[ ... ]

> +	if (type == ICMP_DEST_UNREACH && code == ICMP_PORT_UNREACH) {
> +		struct homa_common_hdr *h = (struct homa_common_hdr *)(skb->data
> +				+ iph->ihl * 4);
> +
> +		port = ntohs(h->dport);
> +		error = -ENOTCONN;
> +	} else if (type == ICMP_DEST_UNREACH) {
> +		if (code == ICMP_PROT_UNREACH)
> +			error = -EPROTONOSUPPORT;
> +		else
> +			error = -EHOSTUNREACH;

[Severity: Medium]
Is ICMP_FRAG_NEEDED meant to fall into this catch-all? icmp_unreach() passes
FRAG_NEEDED to the err_handler with info set to the next-hop MTU.

Homa sockets default to IP_PMTUDISC_WANT, so DF is set. On a reduced-MTU
path (tunnels, overlays), one oversized packet would abort every RPC to that
host with -EHOSTUNREACH, including small RPCs that would have fit.

The IPv6 handler ignores ICMPV6_PKT_TOOBIG, so the two families also behave
differently here.

> +	} else {
> +		pr_notice("%s invoked with info %x, ICMP type %d, ICMP code %d\n",
> +			  __func__, info, type, code);
> +	}
> +	if (error != 0)
> +		homa_abort_rpcs(hnet, &daddr, port, error);
> +	return 0;
> +}

[Severity: High]
Can an off-path host abort all RPCs to a peer with one spoofed ICMP message?
Nothing here checks that the embedded Homa header matches an existing RPC
(sport or sender_id). TCP checks the sequence number, and UDP matches the
4-tuple of connected sockets.

A forged DEST_UNREACH with any code other than PORT_UNREACH or PROT_UNREACH
leaves port at 0. homa_abort_rpcs() then aborts every RPC to daddr on all
ports, after scanning every socket and RPC in the netns in softirq context.
homa_err_handler_v6() has the same issue.

The pr_notice() in the else branch is also not ratelimited, and
TIME_EXCEEDED, PARAMETERPROB and REDIRECT all reach it through
icmp_socket_deliver(). Could a remote host use this to flood the kernel log?

[ ... ]

> +	while (1) {
> +		set_current_state(TASK_UNINTERRUPTIBLE);
> +		if (!kthread_should_stop()) {
> +			hrtimer_start(&hrtimer, tick_interval,
> +				      HRTIMER_MODE_REL);
> +			schedule();
> +		}

[Severity: Medium]
Does this timer need to run when there is no Homa work at all?
homa_load() starts timer_kthread unconditionally, and this loop
re-arms a 1 ms hrtimer for as long as the module is loaded.

Every tick wakes the kthread and calls homa_timer(). That walks all
HOMA_SOCKTAB_BUCKETS buckets via homa_socktab_start_scan() and runs
homa_tx_pool_gc() and homa_route_gc(), even when not a single Homa
socket exists.

The result is 1000 wakeups per second on an idle system. Under NO_HZ
this keeps CPUs out of deep idle states and adds periodic jitter for
latency sensitive workloads. With CONFIG_HOMA=y, every system pays
this cost just for having Homa built in.

Could the hrtimer be armed only while there are sockets, live RPCs or
pending garbage collection work?

[Severity: Medium]
Should this use TASK_IDLE or TASK_INTERRUPTIBLE? The thread sleeps here
almost all the time, and TASK_UNINTERRUPTIBLE sleeps count toward
nr_uninterruptible. The load average therefore goes up by about 1.0 for as
long as Homa is loaded. kthread_stop() wakes either state.

[ ... ]

> +MODULE_ALIAS_NET_PF_PROTO_TYPE(PF_INET, 146, 2);
> +MODULE_ALIAS_NET_PF_PROTO_TYPE(PF_INET6, 146, 2);

[Severity: Low]
Does the hard-coded 2 work on MIPS? There, SOCK_DGRAM is 1 and SOCK_STREAM
is 2 (arch/mips/include/asm/socket.h). inet_create() would request
net-pf-2-proto-146-type-1 and then net-pf-2-proto-146, and neither matches
these aliases.

Autoload would fail on MIPS, and the alias would advertise SOCK_STREAM
there.

[ ... ]

> @@ -0,0 +1,1386 @@
> +// SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+
> +
> +/* This file consists mostly of "glue" that hooks Homa into the rest of
> + * the Linux kernel. The guts of the protocol are in other files.
> + */
> +
> +#include "homa_impl.h"
> +#include "homa_peer.h"
> +#include "homa_pool.h"
> +
> +/* Identifier for retrieving Homa-specific data for a struct net. */
> +unsigned int homa_net_id;
> +
> +/* This structure defines functions that allow Homa to be used as a
> + * pernet subsystem.
> + */
> +static struct pernet_operations homa_net_ops = {
> +	.init = homa_net_start,
> +	.exit = homa_net_exit,

[Severity: High]
Does every namespace exit need the full teardown? homa_net_ops only
provides .exit, so ops_exit_list() calls homa_net_exit() once per
namespace in a cleanup_net() batch. Each call goes through
homa_net_destroy(), which does three expensive things:

- scans every bucket of the global homa->socktab via
  homa_socktab_destroy()
- walks all of peertab->route_ht in homa_peer_free_net()
- finishes with rcu_barrier()

This happens even for namespaces that never created a Homa socket.
With Homa loaded, routine container churn (or unprivileged user and
net namespace creation) turns every netns exit into a host-wide table
walk plus an rcu_barrier(). A batch of N namespaces serializes N of
them on the netns cleanup workqueue.

Could this use .exit_batch, so the scans and the rcu_barrier() happen
once per batch? Could it also skip the work for namespaces that never
had any sockets or routes?

> +	.id = &homa_net_id,
> +	.size = sizeof(struct homa_net)
> +};
> +
> +/* Global data for Homa. Avoid referencing directly except when there is
> + * no alternative (instead, use a homa pointer stored in a struct or
> + * passed via a parameter). This allows overriding during unit tests.
> + */
> +static struct homa homa_data;
> +
> +/* This structure defines functions that handle various operations on
> + * Homa sockets. These functions are relatively generic: they are called
> + * to implement top-level system calls. Many of these operations can
> + * be implemented by PF_INET6 functions that are independent of the
> + * Homa protocol.
> + */
> +static const struct proto_ops homa_proto_ops = {
> +	.family		   = PF_INET,
> +	.owner		   = THIS_MODULE,
> +	.release	   = inet_release,
> +	.bind		   = homa_bind,
> +	.connect	   = sock_no_connect,
> +	.socketpair	   = sock_no_socketpair,
> +	.accept		   = sock_no_accept,
> +	.getname	   = inet_getname,
> +	.poll		   = homa_poll,
> +	.ioctl		   = homa_ioctl,
> +	.listen		   = sock_no_listen,
> +	.shutdown	   = homa_shutdown,
> +	.setsockopt	   = sock_common_setsockopt,
> +	.getsockopt	   = sock_common_getsockopt,
> +	.sendmsg	   = inet_sendmsg,
> +	.recvmsg	   = inet_recvmsg,
> +	.mmap		   = sock_no_mmap,
> +	.set_peek_off	   = sk_set_peek_off,
> +};
> +
> +static const struct proto_ops homav6_proto_ops = {
> +	.family		   = PF_INET6,
> +	.owner		   = THIS_MODULE,
> +	.release	   = inet6_release,
> +	.bind		   = homa_bind,
> +	.connect	   = sock_no_connect,
> +	.socketpair	   = sock_no_socketpair,
> +	.accept		   = sock_no_accept,
> +	.getname	   = inet6_getname,
> +	.poll		   = homa_poll,
> +	.ioctl		   = homa_ioctl,
> +	.listen		   = sock_no_listen,
> +	.shutdown	   = homa_shutdown,
> +	.setsockopt	   = sock_common_setsockopt,
> +	.getsockopt	   = sock_common_getsockopt,
> +	.sendmsg	   = inet_sendmsg,
> +	.recvmsg	   = inet_recvmsg,
> +	.mmap		   = sock_no_mmap,
> +	.set_peek_off	   = sk_set_peek_off,
> +};
> +
> +/* This structure also defines functions that handle various operations
> + * on Homa sockets. However, these functions are lower-level than those
> + * in homa_proto_ops: they are specific to the PF_INET or PF_INET6
> + * protocol family, and in many cases they are invoked by functions in
> + * homa_proto_ops. Most of these functions have Homa-specific implementations.
> + */
> +static struct proto homa_prot = {
> +	.name		   = "HOMA",
> +	.owner		   = THIS_MODULE,
> +	.close		   = homa_close,
> +	.init		   = homa_socket,
> +	.destroy	   = homa_sock_destroy,
> +	.setsockopt	   = homa_setsockopt,
> +	.getsockopt	   = homa_getsockopt,
> +	.sendmsg	   = homa_sendmsg,
> +	.recvmsg	   = homa_recvmsg,
> +	.hash		   = homa_hash,
> +	.unhash		   = homa_unhash,
> +	.obj_size	   = sizeof(struct homa_sock),
> +	.no_autobind       = 1,
> +};
> +
> +static struct proto homav6_prot = {
> +	.name		   = "HOMAv6",
> +	.owner		   = THIS_MODULE,
> +	.close		   = homa_close,
> +	.init		   = homa_socket,
> +	.destroy	   = homa_sock_destroy,
> +	.setsockopt	   = homa_setsockopt,
> +	.getsockopt	   = homa_getsockopt,
> +	.sendmsg	   = homa_sendmsg,
> +	.recvmsg	   = homa_recvmsg,
> +	.hash		   = homa_hash,
> +	.unhash		   = homa_unhash,
> +	.obj_size	   = sizeof(struct homa_v6_sock),
> +	.ipv6_pinfo_offset = offsetof(struct homa_v6_sock, inet6),
> +	.no_autobind       = 1,
> +};
> +
> +/* Top-level structure describing the Homa protocol. */
> +static struct inet_protosw homa_protosw = {
> +	.type              = SOCK_DGRAM,
> +	.protocol          = IPPROTO_HOMA,
> +	.prot              = &homa_prot,
> +	.ops               = &homa_proto_ops,
> +	.flags             = INET_PROTOSW_REUSE,
> +};
> +
> +static struct inet_protosw homav6_protosw = {
> +	.type              = SOCK_DGRAM,
> +	.protocol          = IPPROTO_HOMA,
> +	.prot              = &homav6_prot,
> +	.ops               = &homav6_proto_ops,
> +	.flags             = INET_PROTOSW_REUSE,
> +};
> +
> +/* This structure is used by IP to deliver incoming Homa packets to us. */
> +static struct net_protocol homa_protocol = {
> +	.handler =	homa_softirq,
> +	.err_handler =	homa_err_handler_v4,
> +	.no_policy =     1,
> +};
> +
> +static struct inet6_protocol homav6_protocol = {
> +	.handler =	homa_softirq,
> +	.err_handler =	homa_err_handler_v6,
> +	.flags =        INET6_PROTO_NOPOLICY | INET6_PROTO_FINAL,
> +};
> +
> +/* Sizes of the headers for each Homa packet type, in bytes. */
> +static const u16 header_lengths[] = {

[Severity: Low]
This isn't a bug, but the 0 entries here (types 0x11, 0x15 and 0x16)
mean homa_make_header_avl() accepts those undefined opcodes. The check
header_avl < header_lengths[h->type - DATA] can never be true for
them.

Such packets go on to homa_dispatch_pkts(). That looks up the socket,
may send an ICMP port unreachable when no server socket owns dport,
and takes the RPC bucket lock before dropping the packet in the
default case of the switch.

Should homa_make_header_avl() treat a zero header_lengths[] entry as
an invalid type?

> +	sizeof(struct homa_data_hdr),
> +	0,
> +	sizeof(struct homa_resend_hdr),
> +	sizeof(struct homa_rpc_unknown_hdr),
> +	sizeof(struct homa_busy_hdr),
> +	0,
> +	0,
> +	sizeof(struct homa_need_ack_hdr),
> +	sizeof(struct homa_ack_hdr)
> +};
> +
> +/* Thread that runs timer code to detect lost packets and crashed peers. */
> +static struct task_struct *timer_kthread;
> +
> +/* Used to wakeup timer_kthread at regular intervals. */
> +static struct hrtimer hrtimer;
> +
> +/**
> + * homa_load() - invoked when this module is loaded into the Linux kernel
> + * Return: 0 on success, otherwise a negative errno.
> + */
> +int __init homa_load(void)
> +{
> +	struct homa *homa = &homa_data;
> +	bool init_protocol6 = false;
> +	bool init_protosw6 = false;
> +	bool init_protocol = false;
> +	bool init_protosw = false;
> +	bool init_net_ops = false;
> +	bool init_proto6 = false;
> +	bool init_proto = false;
> +	bool init_homa = false;
> +	int status;
> +
> +	/* Compile-time validations that no packet header is longer
> +	 * than HOMA_MAX_HEADER.
> +	 */
> +	BUILD_BUG_ON(sizeof(struct homa_data_hdr) > HOMA_MAX_HEADER);
> +	BUILD_BUG_ON(sizeof(struct homa_resend_hdr) > HOMA_MAX_HEADER);
> +	BUILD_BUG_ON(sizeof(struct homa_rpc_unknown_hdr) > HOMA_MAX_HEADER);
> +	BUILD_BUG_ON(sizeof(struct homa_busy_hdr) > HOMA_MAX_HEADER);
> +	BUILD_BUG_ON(sizeof(struct homa_need_ack_hdr) > HOMA_MAX_HEADER);
> +	BUILD_BUG_ON(sizeof(struct homa_ack_hdr) > HOMA_MAX_HEADER);
> +
> +	/* Extra constraints on data packets:
> +	 * - Ensure minimum header length so Homa doesn't have to worry about
> +	 *   padding data packets.
> +	 * - Make sure data packet headers are a multiple of 4 bytes (needed
> +	 *   for TCP/TSO compatibility).
> +	 */
> +	BUILD_BUG_ON(sizeof(struct homa_data_hdr) < HOMA_MIN_PKT_LENGTH);
> +	BUILD_BUG_ON((sizeof(struct homa_data_hdr) -
> +		      sizeof(struct homa_seg_hdr)) & 0x3);
> +
> +	/* Detect size changes in uAPI structs. */
> +	BUILD_BUG_ON(sizeof(struct homa_sendmsg_args) != 32);
> +	BUILD_BUG_ON(sizeof(struct homa_recvmsg_args) != 88);
> +
> +	status = homa_init(homa);
> +	if (status)
> +		goto error;
> +	init_homa = true;
> +
> +	status = register_pernet_subsys(&homa_net_ops);
> +	if (status != 0) {
> +		pr_err("Homa got error from register_pernet_subsys: %d\n",
> +		       status);
> +		goto error;
> +	}
> +	init_net_ops = true;
> +
> +	status = proto_register(&homa_prot, 1);
> +	if (status != 0) {
> +		pr_err("proto_register failed for homa_prot: %d\n", status);
> +		goto error;
> +	}
> +	init_proto = true;
> +
> +	status = proto_register(&homav6_prot, 1);
> +	if (status != 0) {
> +		pr_err("proto_register failed for homav6_prot: %d\n", status);
> +		goto error;
> +	}
> +	init_proto6 = true;
> +
> +	inet_register_protosw(&homa_protosw);
> +	init_protosw = true;
> +
> +	status = inet6_register_protosw(&homav6_protosw);
> +	if (status != 0) {
> +		pr_err("inet6_register_protosw failed in %s: %d\n", __func__,
> +		       status);
> +		goto error;
> +	}
> +	init_protosw6 = true;
> +
> +	status = inet_add_protocol(&homa_protocol, IPPROTO_HOMA);
> +	if (status != 0) {
> +		pr_err("inet_add_protocol failed in %s: %d\n", __func__,
> +		       status);
> +		goto error;
> +	}
> +	init_protocol = true;
> +
> +	status = inet6_add_protocol(&homav6_protocol, IPPROTO_HOMA);
> +	if (status != 0) {
> +		pr_err("inet6_add_protocol failed in %s: %d\n",  __func__,
> +		       status);
> +		goto error;
> +	}
> +	init_protocol6 = true;
> +
> +	timer_kthread = kthread_create(homa_timer_main, homa, "homa_timer");
> +	if (IS_ERR(timer_kthread)) {
> +		status = PTR_ERR(timer_kthread);
> +		pr_err("couldn't create Homa timer thread: error %d\n",
> +		       status);
> +		timer_kthread = NULL;
> +		goto error;
> +	}
> +
> +	wake_up_process(timer_kthread);
> +
> +	return 0;
> +
> +error:
> +	if (timer_kthread)
> +		kthread_stop(timer_kthread);
> +	if (init_protocol)
> +		inet_del_protocol(&homa_protocol, IPPROTO_HOMA);
> +	if (init_protocol6)
> +		inet6_del_protocol(&homav6_protocol, IPPROTO_HOMA);
> +	if (init_protosw)
> +		inet_unregister_protosw(&homa_protosw);
> +	if (init_protosw6)
> +		inet6_unregister_protosw(&homav6_protosw);
> +	if (init_proto)
> +		proto_unregister(&homa_prot);
> +	if (init_proto6)
> +		proto_unregister(&homav6_prot);
> +	if (init_net_ops)
> +		unregister_pernet_subsys(&homa_net_ops);
> +	/* Must not destroy homa until after namespace cleanup: it will
> +	 * access info in homa.
> +	 */
> +	if (init_homa)
> +		homa_destroy(homa);
> +	return status;
> +}
> +
> +/**
> + * homa_unload() - invoked when this module is unloaded from the Linux kernel.
> + */
> +void __exit homa_unload(void)
> +{
> +	struct homa *homa = &homa_data;
> +
> +	pr_notice("Homa module unloading\n");
> +
> +	if (timer_kthread)
> +		kthread_stop(timer_kthread);
> +	inet_del_protocol(&homa_protocol, IPPROTO_HOMA);
> +	inet_unregister_protosw(&homa_protosw);
> +	inet6_del_protocol(&homav6_protocol, IPPROTO_HOMA);
> +	inet6_unregister_protosw(&homav6_protosw);
> +	proto_unregister(&homa_prot);
> +	proto_unregister(&homav6_prot);
> +	unregister_pernet_subsys(&homa_net_ops);
> +	homa_destroy(homa);
> +}
> +
> +module_init(homa_load);
> +module_exit(homa_unload);
> +
> +/**
> + * homa_net_start() - Initialize Homa for a new network namespace.
> + * @net:    The net that Homa will be associated with.
> + * Return:  0 on success, otherwise a negative errno.
> + */
> +int homa_net_start(struct net *net)
> +{
> +	pr_notice("Homa attaching to net namespace\n");
> +	return homa_net_init(homa_net(net), &homa_data);
> +}
> +
> +/**
> + * homa_net_exit() - Perform Homa cleanup needed when a network namespace
> + * is destroyed.
> + * @net:    The net from which Homa should be removed.
> + */
> +void homa_net_exit(struct net *net)
> +{
> +	pr_notice("Homa detaching from net namespace\n");
> +	homa_net_destroy(homa_net(net));
> +}
> +
> +/**
> + * homa_bind() - Implements the bind system call for Homa sockets: associates
> + * a well-known service port with a socket. Unlike other AF_INET6 protocols,
> + * there is no need to invoke this system call for sockets that are only
> + * used as clients.
> + * @sock:     Socket on which the system call was invoked.
> + * @addr:     Contains the desired port number.
> + * @addr_len: Number of bytes in uaddr.
> + * Return:    0 on success, otherwise a negative errno. Sets hsk->error_msg
> + *            on errors.
> + */
> +int homa_bind(struct socket *sock, struct sockaddr_unsized *addr, int addr_len)
> +{
> +	union sockaddr_in_union *addr_in = (union sockaddr_in_union *)addr;
> +	struct homa_sock *hsk = homa_sk(sock->sk);
> +	int port = 0;
> +
> +	if (unlikely(addr->sa_family != sock->sk->sk_family)) {
> +		homa_sock_set_msg(hsk, "address family in bind address didn't match socket");
> +		return -EAFNOSUPPORT;
> +	}
> +	if (addr_in->in6.sin6_family == AF_INET6) {
> +		if (addr_len < sizeof(struct sockaddr_in6)) {
> +			homa_sock_set_msg(hsk, "ipv6 address too short");
> +			return -EINVAL;
> +		}
> +		port = ntohs(addr_in->in6.sin6_port);
> +	} else if (addr_in->in4.sin_family == AF_INET) {
> +		if (addr_len < sizeof(struct sockaddr_in)) {
> +			homa_sock_set_msg(hsk, "ipv4 address too short");
> +			return -EINVAL;
> +		}
> +		port = ntohs(addr_in->in4.sin_port);
> +	}
> +	return homa_sock_bind(hsk->hnet, hsk, port);
> +}
> +
> +/**
> + * homa_close() - Invoked when close system call is invoked on a Homa socket.
> + * @sk:      Socket being closed
> + * @timeout: ??
> + */
> +void homa_close(struct sock *sk, long timeout)
> +{
> +	struct homa_sock *hsk = homa_sk(sk);
> +
> +	homa_sock_shutdown(hsk);
> +	sk_common_release(sk);
> +}
> +
> +/**
> + * homa_shutdown() - Implements the shutdown system call for Homa sockets.
> + * @sock:    Socket to shut down.
> + * @how:     Ignored: for other sockets, can independently shut down
> + *           sending and receiving, but for Homa any shutdown will
> + *           shut down everything.
> + *
> + * Return: 0 on success, otherwise a negative errno.
> + */
> +int homa_shutdown(struct socket *sock, int how)
> +{
> +	homa_sock_shutdown(homa_sk(sock->sk));
> +	return 0;
> +}
> +
> +/**
> + * homa_ioc_info() - The top-level function that implements the
> + * HOMAIOCINFO ioctl for Homa sockets.
> + * @sock:  Socket for this request
> + * @arg:   The address in user space of the argument to ioctl, which
> + *          is a homa_info struct.
> + *
> + * Return:  0 on success, otherwise a negative errno. Sets hsk->error_msg
> + *          on errors.
> + */
> +int homa_ioc_info(struct socket *sock, unsigned long arg)
> +{
> +	struct homa_sock *hsk = homa_sk(sock->sk);
> +	struct homa_rpc **rpcs = NULL;
> +	struct homa_rpc_info rinfo;
> +	struct homa_info hinfo;
> +	struct homa_rpc *rpc;
> +	char __user *dst;
> +	int result = 0;
> +	u64 bytes_avl;
> +	int num_rpcs;
> +	int i;
> +
> +	if (unlikely(copy_from_user(&hinfo, (void __user *)arg,
> +				    sizeof(hinfo)))) {
> +		homa_sock_set_msg(hsk, "invalid address for homa_info");
> +		return -EFAULT;
> +	}
> +
> +	if (!homa_protect_rpcs(hsk)) {
> +		homa_sock_set_msg(hsk, "socket has been shut down");
> +		return -ESHUTDOWN;
> +	}
> +	hinfo.bpool_avail_bytes = homa_pool_avail_bytes(hsk->buffer_pool);
> +	hinfo.port = hsk->port;
> +	dst = u64_to_user_ptr(hinfo.rpc_info);
> +	bytes_avl = hinfo.rpc_info_length;
> +	hinfo.num_rpcs = 0;
> +
> +	/* This function is tricky because we need to hold an RCU lock
> +	 * while scanning the RPCs of the socket, but we can't hold the
> +	 * RCU lock while copying status information out to user space.
> +	 * Thus, we first collect pointers to all the RPCs in a separate
> +	 * array (while holding an RCU lock), acquire a reference on each
> +	 * RPC, then release the RCU lock and copy out to user space.
> +	 */
> +	num_rpcs = 0;
> +	rcu_read_lock();
> +	list_for_each_entry_rcu(rpc, &hsk->active_rpcs, active_links)
> +		num_rpcs++;
> +
> +	if (num_rpcs > 0) {
> +		/* Allocate an array and populate it with homa_rpc pointers.
> +		 * Must release the RCU lock temporarily while allocating.
> +		 */
> +		rcu_read_unlock();
> +		rpcs = kmalloc_objs(*rpcs, num_rpcs, GFP_KERNEL_ACCOUNT);
> +		if (!rpcs) {
> +			homa_unprotect_rpcs(hsk);
> +			return -ENOMEM;
> +		}
> +		rcu_read_lock();
> +		i = 0;
> +		list_for_each_entry_rcu(rpc, &hsk->active_rpcs, active_links) {
> +			homa_rpc_lock(rpc);
> +			if (rpc->state != RPC_DEAD) {
> +				rpcs[i] = rpc;
> +				homa_rpc_hold(rpc);
> +				i++;
> +			}
> +			homa_rpc_unlock(rpc);
> +			if (i == num_rpcs)
> +				break;
> +		}
> +		/* The number of RPCs could have changed between the first
> +		 * pass and the second pass.
> +		 */
> +		num_rpcs = i;
> +	}
> +	rcu_read_unlock();
> +	homa_unprotect_rpcs(hsk);

[Severity: Medium]
num_rpcs is the number of active RPCs on the socket and has no upper
bound, so this can turn into a large physically contiguous
allocation. Beyond PAGE_ALLOC_COSTLY_ORDER it is prone to compaction
stalls or -ENOMEM, and beyond KMALLOC_MAX_SIZE it always fails. Would
kvmalloc_objs() with kvfree() be a better fit for this diagnostic
ioctl?

The allocation is also made with homa_protect_rpcs() still held, and
homa_rpc_reap() returns immediately while hsk->protect_count is
non-zero. If GFP_KERNEL_ACCOUNT enters direct reclaim, this socket's
dead RPCs and tx pages cannot be freed until the allocation finishes,
which is exactly when that memory is most needed.

Could the protection be dropped and re-taken around the allocation?
The second pass already copes with the list changing.

[Severity: Medium]
Is atomic_dec() in homa_unprotect_rpcs() ordered strongly enough for
protect_count to stand in for an RCU grace period? Non-returning
atomic RMW operations are unordered (Documentation/atomic_t.txt), and
rcu_read_unlock() provides no barrier either.

On the other side, homa_rpc_reap() only does a plain
atomic_read(&hsk->protect_count) under the socket lock. It then
clears rpc->route, rpc->state and rpc->magic and calls kfree(rpc).

On arm64, powerpc or riscv, some reader loads could be satisfied
after the decrement is already visible, and so race with that
kfree(). Examples are the final rpc->active_links.next load of the
list walk above, and the unlocked loads of rpc->route->peer->addr
and rpc->dport in homa_abort_rpcs(), which the ICMP handlers in this
file reach.

Would it be enough to pair a release in homa_unprotect_rpcs() with
atomic_read_acquire() in homa_rpc_reap()? The release could be
smp_mb__before_atomic() or atomic_dec_return_release(). Or is there
another ordering guarantee that I'm missing?

> +
> +	/* Now scan the array and copy information out to user space.  Note
> +	 * that RPCs could have ended since we added them to the array.
> +	 */
> +	for (i = 0; i < num_rpcs; i++) {
> +		rpc = rpcs[i];
> +		homa_rpc_lock(rpc);
> +		homa_rpc_put(rpc);
> +		if (rpc->state == RPC_DEAD) {
> +			homa_rpc_unlock(rpc);
> +			continue;
> +		}
> +		homa_rpc_get_info(rpc, &rinfo);
> +		homa_rpc_unlock(rpc);
> +		if (dst && bytes_avl >= sizeof(rinfo) && result == 0) {
> +			if (copy_to_user(dst, &rinfo, sizeof(rinfo))) {
> +				homa_sock_set_msg(hsk, "couldn't copy homa_rpc_info to user space: invalid or read-only address?");
> +				result = -EFAULT;
> +			}
> +			dst += sizeof(rinfo);
> +			bytes_avl -= sizeof(rinfo);
> +		}
> +		hinfo.num_rpcs++;
> +	}
> +	kfree(rpcs);
> +
> +	snprintf(hinfo.error_msg, HOMA_ERROR_MSG_SIZE, "%s",
> +		 READ_ONCE(hsk->error_msg));
> +
> +	if (copy_to_user((void __user *)arg, &hinfo, sizeof(hinfo))) {
> +		homa_sock_set_msg(hsk, "couldn't copy homa_info to user space: read-only address?");
> +		return -EFAULT;
> +	}
> +	return result;
> +}
> +
> +/**
> + * homa_ioc_release() - Return receive buffers.
> + * @sock:   Socket owning the buffer pool.
> + * @arg:    Address of user-space homa_recvmsg_args; only num_bpages,
> + *          bpage_offsets, and reserved are used. The first num_bpages
> + *          entries in bpage_offsets will be released back to Homa; these
> + *          must have previously been owned by the application.
> + * Return:  zero on success or a negative errno.
> + */
> +int homa_ioc_release(struct socket *sock, unsigned long arg)
> +{
> +	struct homa_sock *hsk = homa_sk(sock->sk);
> +	struct homa_recvmsg_args args;
> +	int result = 0;
> +
> +	if (copy_from_user(&args, (void __user *)arg, sizeof(args))) {
> +		homa_sock_set_msg(hsk, "invalid address for HOMAIOCRELEASE arguments");
> +		return -EFAULT;
> +	}
> +	if (args.reserved || args.num_bpages > HOMA_MAX_BPAGES) {
> +		homa_sock_set_msg(hsk, "invalid HOMAIOCRELEASE arguments");
> +		return -EINVAL;
> +	}
> +	if (!homa_pool_exists(hsk->buffer_pool)) {
> +		homa_sock_set_msg(hsk, "SO_HOMA_RECVBUF socket option has not been set");
> +		return -EINVAL;
> +	}
> +	result = homa_pool_free_bufs(hsk->buffer_pool, args.num_bpages,
> +				     args.bpage_offsets);
> +	if (result)
> +		homa_sock_set_msg(hsk, "error while releasing buffer pages");
> +	return result;
> +}
> +
> +/**
> + * homa_ioctl() - Implements the ioctl system call for Homa sockets.
> + * @sock:  Socket on which the system call was invoked.
> + * @cmd:   Identifier for a particular ioctl operation.
> + * @arg:   Operation-specific argument; typically the address of a block
> + *         of data in user address space.
> + *
> + * Return: 0 on success, otherwise a negative errno. Sets hsk->error_msg
> + *         on errors.
> + */
> +int homa_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
> +{
> +	if (cmd == HOMAIOCRELEASE)
> +		return homa_ioc_release(sock, arg);
> +	if (cmd == HOMAIOCINFO)
> +		return homa_ioc_info(sock, arg);
> +	homa_sock_set_msg(homa_sk(sock->sk), "ioctl opcode isn't supported by Homa");
> +	return -EINVAL;
> +}
> +
> +/**
> + * homa_socket() - Implements the socket(2) system call for sockets.
> + * @sk:    Socket on which the system call was invoked. The non-Homa
> + *         parts have already been initialized.
> + *
> + * Return: always 0 (success).
> + */
> +int homa_socket(struct sock *sk)
> +{
> +	return homa_sock_init(homa_sk(sk));
> +}
> +
> +/**
> + * homa_setsockopt() - Implements the setsockopt system call for Homa sockets.
> + * @sk:      Socket on which the system call was invoked.
> + * @level:   Level at which the operation should be handled; will always
> + *           be IPPROTO_HOMA.
> + * @optname: Identifies a particular setsockopt operation.
> + * @optval:  Address in user space of information about the option.
> + * @optlen:  Number of bytes of data at @optval.
> + * Return:   0 on success, otherwise a negative errno. Sets hsk->error_msg
> + *           on errors.
> + */
> +int homa_setsockopt(struct sock *sk, int level, int optname,
> +		    sockptr_t optval, unsigned int optlen)
> +{
> +	struct homa_sock *hsk = homa_sk(sk);
> +	int ret;
> +
> +	if (level != IPPROTO_HOMA) {
> +		homa_sock_set_msg(hsk, "homa_setsockopt invoked with level not IPPROTO_HOMA");

[Severity: Medium]
Should levels other than IPPROTO_HOMA be handed to ip_setsockopt() or
ipv6_setsockopt() instead of being rejected? do_sock_setsockopt() only
handles SOL_SOCKET itself and sends every other level through
sock_common_setsockopt() to this function. As a result, SOL_IP and
SOL_IPV6 options such as IP_TOS, IP_TTL, IPV6_TCLASS,
IPV6_UNICAST_HOPS and IPV6_V6ONLY all fail with -ENOPROTOOPT on Homa
sockets.

The kernel-doc above says level will always be IPPROTO_HOMA, but that
isn't the case. homa_getsockopt() has the same check, so queries such
as IP_MTU or IPV6_V6ONLY fail as well.

udp_setsockopt() and udpv6_setsockopt() fall back to the IP layer for
levels they don't own. Would the same approach work here?

> +		return -ENOPROTOOPT;
> +	}
> +
> +	if (optname == SO_HOMA_RCVBUF) {
> +		struct homa_rcvbuf_args args;
> +		char probe;
> +
> +		if (optlen != sizeof(struct homa_rcvbuf_args)) {
> +			homa_sock_set_msg(hsk, "invalid optlen argument: must be sizeof(struct homa_rcvbuf_args)");
> +			return -EINVAL;
> +		}
> +
> +		if (copy_from_sockptr(&args, optval, optlen)) {
> +			homa_sock_set_msg(hsk, "invalid address for homa_rcvbuf_args");
> +			return -EFAULT;
> +		}
> +
> +		/* Do a trivial test to make sure we can at least write the
> +		 * first page of the region. Write back the byte that is
> +		 * already there, so the region is unchanged if we fail below.
> +		 */
> +		if (copy_from_user(&probe, u64_to_user_ptr(args.start),
> +				   sizeof(probe)) ||
> +		    copy_to_user(u64_to_user_ptr(args.start), &probe,
> +				 sizeof(probe))) {
> +			homa_sock_set_msg(hsk, "receive buffer region is not writable");
> +			return -EFAULT;
> +		}
> +
> +		ret = homa_pool_set_region(hsk->buffer_pool,
> +					   u64_to_user_ptr(args.start),
> +					   args.length);
> +	} else if (optname == SO_HOMA_SERVER) {
> +		int arg;
> +
> +		if (optlen != sizeof(arg)) {
> +			homa_sock_set_msg(hsk, "invalid optlen argument: must be sizeof(int)");
> +			return -EINVAL;
> +		}
> +
> +		if (copy_from_sockptr(&arg, optval, optlen)) {
> +			homa_sock_set_msg(hsk, "invalid address for SO_HOMA_SERVER value");
> +			return -EFAULT;
> +		}
> +
> +		if (arg)
> +			hsk->is_server = true;
> +		else
> +			hsk->is_server = false;
> +		ret = 0;
> +	} else {
> +		homa_sock_set_msg(hsk, "setsockopt option not supported by Homa");
> +		ret = -ENOPROTOOPT;
> +	}
> +	return ret;
> +}
> +
> +/**
> + * homa_getsockopt() - Implements the getsockopt system call for Homa sockets.
> + * @sk:      Socket on which the system call was invoked.
> + * @level:   Selects level in the network stack to handle the request;
> + *           must be IPPROTO_HOMA.
> + * @optname: Identifies a particular setsockopt operation.
> + * @optval:  Address in user space where the option's value should be stored.
> + * @optlen:  Number of bytes available at optval; will be overwritten with
> + *           actual number of bytes stored.
> + * Return:   0 on success, otherwise a negative errno. Sets hsk->error_msg
> + *           on errors.
> + */
> +int homa_getsockopt(struct sock *sk, int level, int optname,
> +		    char __user *optval, int __user *optlen)
> +{
> +	struct homa_sock *hsk = homa_sk(sk);
> +	struct homa_rcvbuf_args rcvbuf_args;
> +	int is_server;
> +	void *result;
> +	int len;
> +
> +	if (copy_from_sockptr(&len, USER_SOCKPTR(optlen), sizeof(int))) {
> +		homa_sock_set_msg(hsk, "invalid address for optlen argument to getsockopt");
> +		return -EFAULT;
> +	}
> +
> +	if (level != IPPROTO_HOMA) {
> +		homa_sock_set_msg(hsk, "homa_getsockopt invoked with level not IPPROTO_HOMA");
> +		return -ENOPROTOOPT;
> +	}
> +	if (optname == SO_HOMA_RCVBUF) {
> +		if (len < sizeof(rcvbuf_args)) {

[Severity: Medium]
What happens if user space passes a negative *optlen? len is a signed
int, so when it is compared with sizeof() here it is converted to
size_t, and a value such as -1 passes the size check. The
SO_HOMA_SERVER branch below has the same problem.

homa_getsockopt() then overwrites len with the real size, copies 16 or
4 bytes to optval and returns 0 where -EINVAL is expected. The copy
is bounded by sizeof(), so the kernel isn't at risk, but it breaks the
usual getsockopt() contract.

Other protocols check len < 0 right after reading optlen, for example
udp_lib_getsockopt(). Could the same be done here?

> +			homa_sock_set_msg(hsk, "invalid optlen argument: must be sizeof(struct homa_rcvbuf_args)");
> +			return -EINVAL;
> +		}
> +
> +		homa_sock_lock(hsk);
> +		homa_pool_get_rcvbuf(hsk->buffer_pool, &rcvbuf_args);
> +		homa_sock_unlock(hsk);
> +		len = sizeof(rcvbuf_args);
> +		result = &rcvbuf_args;
> +	} else if (optname == SO_HOMA_SERVER) {
> +		if (len < sizeof(is_server)) {
> +			homa_sock_set_msg(hsk, "invalid optlen argument: must be sizeof(int)");
> +			return -EINVAL;
> +		}
> +
> +		is_server = hsk->is_server;
> +		len = sizeof(is_server);
> +		result = &is_server;
> +	} else {
> +		homa_sock_set_msg(hsk, "getsockopt option not supported by Homa");
> +		return -ENOPROTOOPT;
> +	}
> +
> +	if (copy_to_sockptr(USER_SOCKPTR(optlen), &len, sizeof(int))) {
> +		homa_sock_set_msg(hsk, "couldn't update optlen argument to getsockopt: read-only?");
> +		return -EFAULT;
> +	}
> +
> +	if (copy_to_sockptr(USER_SOCKPTR(optval), result, len)) {
> +		homa_sock_set_msg(hsk, "couldn't update optval argument to getsockopt: read-only?");
> +		return -EFAULT;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * homa_sendmsg() - Send a request or response message on a Homa socket.
> + * @sk:     Socket on which the system call was invoked.
> + * @msg:    Structure describing the message to send; the msg_control
> + *          field holds a struct homa_sendmsg_args.
> + * @length: Number of bytes in the message.
> + * Return:  0 on success, otherwise a negative errno. Sets hsk->error_msg
> + *          on errors.
> + */
> +int homa_sendmsg(struct sock *sk, struct msghdr *msg, size_t length)
> +{
> +	DECLARE_SOCKADDR(union sockaddr_in_union *, addr, msg->msg_name);
> +	struct homa_sock *hsk = homa_sk(sk);
> +	struct homa_sendmsg_args args;
> +	struct homa_rpc *rpc = NULL;
> +	int result = 0;
> +	u64 id = 0;
> +
> +	if (!addr) {
> +		homa_sock_set_msg(hsk, "no msg_name passed to sendmsg");
> +		result = -EINVAL;
> +		goto error;
> +	}
> +
> +	/* Validate msg_control (it better have been copied to kernel space). */
> +	if (unlikely(msg->msg_control_is_user || !msg->msg_control ||
> +		     msg->msg_controllen != sizeof(args))) {
> +		homa_sock_set_msg(hsk, "invalid msg_controllen in sendmsg");
> +		result = -EINVAL;
> +		goto error;
> +	}
> +	memcpy(&args, msg->msg_control, sizeof(args));
> +	id = args.id;
> +	if (args.flags & ~HOMA_SENDMSG_VALID_FLAGS ||
> +	    args.reserved != 0) {
> +		homa_sock_set_msg(hsk, "reserved fields in homa_sendmsg_args must be zero");
> +		result = -EINVAL;
> +		goto error;
> +	}
> +
> +	if (!homa_sock_wmem_avl(hsk)) {
> +		result = homa_sock_wait_wmem(hsk,

[Severity: High]
Can this wait forever when the memory is held only by dead RPCs?
Outbound data is charged to sk_wmem_alloc in homa_tx_copy_from_user()
and is only uncharged in homa_rpc_reap(), which then calls
sk_write_space().

Consider a plain client loop of sendmsg(), recvmsg(), sendmsg():

- The recvmsg() ends the client RPC with homa_rpc_end().
- The reap loop at the end of homa_recvmsg() only runs if
  HOMA_SOCK_NOSPACE was already set, so the RPC stays on
  hsk->dead_rpcs and its memory stays charged.
- If that leaves sk_wmem_alloc at or above sk_sndbuf, the next
  sendmsg() sleeps in homa_sock_wait_wmem(), and homa_poll() reports
  no EPOLLOUT. Neither of them reaps.

The other reapers don't help. homa_dispatch_pkts() has no RPCs left
to receive packets for. homa_timer() only reaps while hsk->dead_frags
exceeds homa->dead_frags_limit, which is 100 by default, or several
megabytes of 64 KB tx frags. With the default sk_sndtimeo, the sender
sleeps until it is signalled or the socket is closed.

Should homa_sendmsg() and homa_poll() call homa_rpc_reap() before
concluding there is no space? Or should homa_timer() also reap
sockets that have HOMA_SOCK_NOSPACE set?

> +					     msg->msg_flags & MSG_DONTWAIT);
> +		if (result != 0)
> +			goto error;
> +	}
> +
> +	if (addr->sa.sa_family != sk->sk_family) {
> +		homa_sock_set_msg(hsk, "address family in sendmsg address must match the socket");
> +		result = -EAFNOSUPPORT;
> +		goto error;
> +	}
> +	if (msg->msg_namelen < sizeof(struct sockaddr_in) ||
> +	    (msg->msg_namelen < sizeof(struct sockaddr_in6) &&
> +	     addr->in6.sin6_family == AF_INET6)) {
> +		homa_sock_set_msg(hsk, "msg_namelen too short");
> +		result = -EINVAL;
> +		goto error;
> +	}
> +
> +	if (unlikely(msg->msg_iter.count == 0)) {
> +		homa_sock_set_msg(hsk, "message has length zero");
> +		result = -EINVAL;
> +		goto error;
> +	}
> +	if (unlikely(msg->msg_iter.count > HOMA_MAX_MESSAGE_LENGTH)) {
> +		homa_sock_set_msg(hsk, "message length exceeded HOMA_MAX_MESSAGE_LENGTH");
> +		result = -EINVAL;
> +		goto error;
> +	}
> +
> +	if (!id) {
> +		/* This is a request message. */
> +		rpc = homa_rpc_alloc_client(hsk, addr);
> +		if (IS_ERR(rpc)) {
> +			result = PTR_ERR(rpc);
> +			rpc = NULL;
> +			goto error;
> +		}
> +		homa_rpc_hold(rpc);
> +		if (args.flags & HOMA_SENDMSG_PRIVATE)
> +			set_bit(RPC_PRIVATE, &rpc->flags);
> +		rpc->completion_cookie = args.completion_cookie;
> +		result = homa_message_out_init(rpc, msg->msg_iter.count);
> +		if (result)
> +			goto error;
> +		result = homa_tx_copy_from_user(rpc, &msg->msg_iter, true);
> +		if (result)
> +			goto error;
> +		id = rpc->id;
> +		homa_rpc_unlock(rpc); /* Locked by homa_rpc_alloc_client. */
> +
> +		if (args.id_out &&
> +		    unlikely(copy_to_user(u64_to_user_ptr(args.id_out),
> +					  &id, sizeof(id)))) {
> +			homa_rpc_lock(rpc);
> +			homa_sock_set_msg(hsk, "couldn't store RPC id at id_out for sendmsg");
> +			result = -EFAULT;
> +			goto error;
> +		}
> +		homa_rpc_put(rpc);
> +	} else {
> +		/* This is a response message. */
> +		struct in6_addr canonical_dest;
> +
> +		if (args.completion_cookie != 0) {
> +			homa_sock_set_msg(hsk, "completion_cookie must be zero when sending responses");
> +			result = -EINVAL;
> +			goto error;
> +		}
> +		canonical_dest = canonical_ipv6_addr(addr);
> +
> +		rpc = homa_rpc_find_server(hsk, &canonical_dest, id);
> +		if (!rpc) {
> +			/* Return without an error if the RPC doesn't exist;
> +			 * this could be totally valid (e.g. client is
> +			 * no longer interested in it).
> +			 */
> +			return 0;
> +		}
> +		homa_rpc_hold(rpc);
> +		if (rpc->error) {
> +			homa_sock_set_msg(hsk, "RPC has failed, so can't send response");
> +			result = rpc->error;
> +			goto error;
> +		}
> +		if (rpc->state != RPC_IN_SERVICE) {
> +			homa_sock_set_msg(hsk, "RPC is not in a state where a response can be sent");
> +			result = -EINVAL;
> +			goto error_dont_end_rpc;
> +		}
> +		rpc->state = RPC_OUTGOING;
> +
> +		result = homa_message_out_init(rpc, msg->msg_iter.count);
> +		if (result)
> +			goto error;
> +		result = homa_tx_copy_from_user(rpc, &msg->msg_iter, true);
> +		if (result && rpc->state != RPC_DEAD) {
> +			homa_sock_set_msg(hsk, "error copying response message data from user space");
> +			goto error;
> +		}
> +		homa_rpc_put(rpc);
> +		homa_rpc_unlock(rpc); /* Locked by homa_rpc_find_server. */
> +	}
> +	return length;
> +
> +error:
> +	if (rpc)
> +		homa_rpc_end(rpc);
> +
> +error_dont_end_rpc:
> +	if (rpc) {
> +		homa_rpc_put(rpc);
> +
> +		/* Locked by homa_rpc_find_server or homa_rpc_alloc_client. */
> +		homa_rpc_unlock(rpc);
> +	}
> +	return result;
> +}
> +
> +/**
> + * homa_recvmsg() - Receive a message from a Homa socket.
> + * @sk:          Socket on which the system call was invoked.
> + * @msg:         Controlling information for the receive.
> + * @len:         Total bytes of space available in msg->msg_iov; not used.
> + * @flags:       Flags from system call; only MSG_DONTWAIT is used.
> + * Return:       The length of the message on success, otherwise a negative
> + *               errno. Sets hsk->error_msg on errors.
> + */
> +int homa_recvmsg(struct sock *sk, struct msghdr *msg, size_t len, int flags)
> +{
> +	struct homa_sock *hsk = homa_sk(sk);
> +	struct homa_recvmsg_args control;
> +	struct homa_rpc *rpc = NULL;
> +	int nonblocking;
> +	int result;
> +
> +	if (unlikely(!msg->msg_control)) {
> +		/* This test isn't strictly necessary, but it provides a
> +		 * hook for testing kernel call times.
> +		 */
> +		homa_sock_set_msg(hsk, "no msg_control passed to recvmsg");
> +		return -EINVAL;
> +	}
> +	if (msg->msg_controllen != sizeof(control)) {
> +		homa_sock_set_msg(hsk, "invalid msg_controllen in recvmsg");
> +		return -EINVAL;
> +	}
> +	if (unlikely(copy_from_user(&control, msg->msg_control_user,
> +				    sizeof(control)))) {
> +		homa_sock_set_msg(hsk, "invalid address for msg_control argument to recvmsg");
> +		return -EFAULT;
> +	}
> +	control.completion_cookie = 0;
> +
> +	if (control.num_bpages > HOMA_MAX_BPAGES) {
> +		homa_sock_set_msg(hsk, "num_pages exceeds HOMA_MAX_BPAGES");
> +		result = -EINVAL;
> +		goto done;
> +	}
> +	if (control.reserved != 0) {
> +		homa_sock_set_msg(hsk, "reserved fields in homa_recvmsg_args must be zero");
> +		result = -EINVAL;
> +		goto done;
> +	}
> +	if (!homa_pool_exists(hsk->buffer_pool)) {
> +		homa_sock_set_msg(hsk, "SO_HOMA_RECVBUF socket option has not been set");
> +		result = -EINVAL;
> +		goto done;
> +	}
> +	result = homa_pool_free_bufs(hsk->buffer_pool, control.num_bpages,
> +				     control.bpage_offsets);
> +	control.num_bpages = 0;
> +	if (result != 0) {
> +		homa_sock_set_msg(hsk, "error while releasing buffer pages");
> +		goto done;
> +	}
> +
> +	nonblocking = flags & MSG_DONTWAIT;
> +	if (control.id != 0) {
> +		rpc = homa_rpc_find_client(hsk, control.id); /* Locks RPC. */
> +		if (!rpc) {
> +			homa_sock_set_msg(hsk, "invalid RPC id passed to recvmsg");
> +			result = -EINVAL;
> +			goto done;
> +		}
> +		homa_rpc_hold(rpc);
> +		result = homa_wait_private(rpc, nonblocking);
> +		if (result != 0) {
> +			homa_sock_set_msg(hsk, "error while waiting for private RPC to complete");

[Severity: Medium]
What keeps a second thread from completing the same private RPC
while the first one is still copying? homa_interest_init_private()
rejects a second sleeping waiter. However, homa_copy_to_user()
dequeues the skbs from rpc->msgin.packets and drops the RPC lock
while it copies.

Suppose a second recvmsg() with the same control.id arrives in that
window and takes the lock. homa_wait_private() sees
bytes_remaining == 0 and an empty msgin.packets queue, so it treats
the message as complete. That thread hands bpage_offsets to user
space, clears rpc->msgin.num_bpages and calls homa_rpc_end(), while
the first thread is still writing into those bpages.

User space can then release the bpages with HOMAIOCRELEASE or the
next recvmsg(). They can then be handed to another RPC, whose data is
overwritten by the stale copy.

homa_pool_get_buffer() also computes rpc->msgin.num_bpages - 1
without the lock. Once num_bpages is 0 this wraps to UINT_MAX, and the
clamp to rpc->msgin.length - offset is skipped for the last bpage.

The writes stay within the application's own receive region. Still,
should there be a flag (or similar) marking a copy in progress, so
that completion isn't reported until the copy is done?

[Severity: Medium]
Should homa_sock_set_msg() be skipped when homa_wait_private() or
homa_wait_shared() fails with -EAGAIN or -EINTR? Both are normal
results: -EAGAIN comes back on every MSG_DONTWAIT call that finds
nothing ready, and -EINTR when a signal arrives.

The uAPI comment for error_msg in struct homa_info says it is not
updated for obvious return values such as EINTR or EWOULDBLOCK.
However, a non-blocking drain loop will overwrite whatever diagnostic
the application wanted to fetch with HOMAIOCINFO.

error_msg also lives in the part of struct homa_sock that homa_sock.h
describes as (almost) never modified. It sits next to fields such as
homa, hnet, buffer_pool, port and is_server, which
homa_dispatch_pkts() reads in softirq. Writing error_msg on every
-EAGAIN keeps bouncing that cache line between receiving threads and
the softirq CPUs.

The homa_wait_shared() error path below has the same issue.

> +			control.id = 0;
> +			goto done;
> +		}
> +	} else {
> +		rpc = homa_wait_shared(hsk, nonblocking);
> +		if (IS_ERR(rpc)) {
> +			/* If we get here, it means there was an error that
> +			 * prevented us from finding an RPC to return. Errors
> +			 * in the RPC itself are handled below.
> +			 */
> +			homa_sock_set_msg(hsk, "error while waiting for shared RPC to complete");
> +			result = PTR_ERR(rpc);
> +			rpc = NULL;
> +			goto done;
> +		}
> +	}
> +	if (rpc->error) {
> +		homa_sock_set_msg(hsk, "RPC failed");
> +		result = rpc->error;
> +	} else {
> +		result = rpc->msgin.length;
> +	}
> +
> +	/* Collect result information. */
> +	control.id = rpc->id;
> +	control.completion_cookie = rpc->completion_cookie;
> +	if (likely(result > 0)) {
> +		control.num_bpages = rpc->msgin.num_bpages;
> +		memcpy(control.bpage_offsets, rpc->msgin.bpage_offsets,
> +		       sizeof(rpc->msgin.bpage_offsets));
> +	}
> +	/* Multishot recvmsg leaves msg_name NULL when namelen is 0. */
> +	if (msg->msg_name) {
> +		if (sk->sk_family == AF_INET6) {
> +			DECLARE_SOCKADDR(struct sockaddr_in6 *, in6,
> +					 msg->msg_name);
> +
> +			memset(in6, 0, sizeof(*in6));
> +			in6->sin6_family = AF_INET6;
> +			in6->sin6_port = htons(rpc->dport);
> +			in6->sin6_addr = rpc->route->peer->addr;
> +			msg->msg_namelen = sizeof(*in6);
> +		} else {
> +			DECLARE_SOCKADDR(struct sockaddr_in *, in4,
> +					 msg->msg_name);
> +
> +			memset(in4, 0, sizeof(*in4));
> +			in4->sin_family = AF_INET;
> +			in4->sin_port = htons(rpc->dport);
> +			in4->sin_addr.s_addr = ipv6_to_ipv4(rpc->route->peer->addr);
> +			msg->msg_namelen = sizeof(*in4);
> +		}
> +	}
> +
> +	if (result < 0) {
> +		homa_rpc_end(rpc);
> +	} else {
> +		/* This indicates that the application now owns the buffers, so
> +		 * they won't be freed in homa_rpc_end.
> +		 */
> +		rpc->msgin.num_bpages = 0;
> +		if (homa_is_client(rpc->id)) {
> +			homa_route_add_ack(rpc);
> +			homa_rpc_end(rpc);
> +		} else {
> +			rpc->state = RPC_IN_SERVICE;
> +		}
> +	}
> +
> +done:
> +	/* Note: must release the RPC lock before calling homa_rpc_reap
> +	 * or copying results to user space.
> +	 */
> +	if (rpc) {
> +		homa_rpc_put(rpc);
> +
> +		/* Locked by homa_rpc_find_client or homa_wait_shared. */
> +		homa_rpc_unlock(rpc);
> +	}
> +
> +	while (test_bit(HOMA_SOCK_NOSPACE, &hsk->flags)) {
> +		/* There are tasks waiting for tx memory, so reap
> +		 * immediately.
> +		 */
> +		if (!homa_rpc_reap(hsk))
> +			break;
> +	}
> +
> +	if (unlikely(copy_to_user(msg->msg_control_user,
> +				  &control, sizeof(control)))) {
> +		homa_sock_set_msg(hsk, "couldn't update homa_recvmsg_args argument to recvmsg: read-only?");
> +		result = -EFAULT;
> +	}
> +
> +	return result;
> +}
> +
> +/**
> + * homa_hash() - Not needed for Homa.
> + * @sk:    Socket for the operation
> + * Return: ??
> + */
> +int homa_hash(struct sock *sk)
> +{
> +	return 0;
> +}
> +
> +/**
> + * homa_unhash() - Not needed for Homa.
> + * @sk:    Socket for the operation
> + */
> +void homa_unhash(struct sock *sk)
> +{
> +}
> +
> +/**
> + * homa_softirq() - This function is invoked at SoftIRQ level to handle
> + * incoming packets.
> + * @skb:   The incoming packet.
> + * Return: Always 0
> + */
> +int homa_softirq(struct sk_buff *skb)
> +{
> +	struct sk_buff *packets, *other_pkts, *next;
> +	struct sk_buff **prev_link, **other_link;
> +	enum skb_drop_reason reason;
> +	struct homa_common_hdr *h;
> +	int header_offset;
> +
> +	/* skb may actually contain many distinct packets, linked through
> +	 * skb_shinfo(skb)->frag_list by the Homa GRO mechanism. Make a
> +	 * pass through the list to process all of the short packets,
> +	 * leaving the longer packets in the list. Also, perform various
> +	 * prep/cleanup/error checking functions.
> +	 */
> +	skb->next = skb_shinfo(skb)->frag_list;
> +	skb_shinfo(skb)->frag_list = NULL;
> +	packets = skb;
> +	prev_link = &packets;
> +	for (skb = packets; skb; skb = next) {
> +		next = skb->next;
> +
> +		/* It's possible that the IP header hasn't been removed yet
> +		 * (this happens for GRO packets on the frag_list, since they
> +		 * aren't handled explicitly by IP). If that's the case,
> +		 * strip the IP header here.
> +		 */
> +		header_offset = skb_transport_header(skb) - skb->data;
> +		if (header_offset)
> +			__skb_pull(skb, header_offset);
> +
> +		if (!homa_make_header_avl(skb)) {
> +			reason = SKB_DROP_REASON_PKT_TOO_SMALL;
> +			goto discard;
> +		}
> +		h = (struct homa_common_hdr *)skb_transport_header(skb);
> +
> +		/* Process the packet now if it is a control packet or
> +		 * if it contains an entire short message.
> +		 */
> +		if (h->type != DATA || ntohl(((struct homa_data_hdr *)h)
> +				->msg_length) < 1400) {
> +			*prev_link = skb->next;
> +			skb->next = NULL;
> +			homa_dispatch_pkts(skb);
> +		} else {
> +			prev_link = &skb->next;
> +		}
> +		continue;
> +
> +discard:
> +		*prev_link = skb->next;
> +		kfree_skb_reason(skb, reason);
> +	}
> +
> +	/* Now process the longer packets. Each iteration of this loop
> +	 * collects all of the packets for a particular RPC and dispatches
> +	 * them (batching the packets for an RPC allows more efficient
> +	 * generation of grants).
> +	 */
> +	while (packets) {
> +		struct in6_addr saddr, saddr2;
> +		struct homa_common_hdr *h2;
> +		struct sk_buff *skb2;
> +
> +		skb = packets;
> +		prev_link = &skb->next;
> +		saddr = skb_canonical_ipv6_saddr(skb);
> +		other_pkts = NULL;
> +		other_link = &other_pkts;
> +		h = (struct homa_common_hdr *)skb->data;
> +		for (skb2 = skb->next; skb2; skb2 = next) {
> +			next = skb2->next;
> +			h2 = (struct homa_common_hdr *)skb2->data;
> +			if (h2->sender_id == h->sender_id) {
> +				saddr2 = skb_canonical_ipv6_saddr(skb2);
> +				if (ipv6_addr_equal(&saddr, &saddr2)) {
> +					*prev_link = skb2;
> +					prev_link = &skb2->next;
> +					continue;
> +				}
> +			}
> +			*other_link = skb2;
> +			other_link = &skb2->next;
> +		}
> +		*prev_link = NULL;
> +		*other_link = NULL;
> +		homa_dispatch_pkts(packets);
> +		packets = other_pkts;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * homa_err_handler_v4() - Invoked by IP to handle an incoming error
> + * packet, such as ICMP UNREACHABLE.
> + * @skb:    The incoming packet; skb->data points to the byte just after
> + *          the ICMP header (the first byte of the embedded packet IP header).
> + * @skb:   The incoming packet.
> + * @info:  Information about the error that occurred?
> + *
> + * Return: zero, or a negative errno if the error couldn't be handled here.
> + */
> +int homa_err_handler_v4(struct sk_buff *skb, u32 info)
> +{
> +	struct homa_net *hnet = homa_net(dev_net(skb->dev));
> +	const struct icmphdr *icmp = icmp_hdr(skb);
> +	struct in6_addr daddr;
> +	int type = icmp->type;
> +	int code = icmp->code;
> +	struct iphdr *iph;
> +	int error = 0;
> +	int port = 0;
> +
> +	iph = (struct iphdr *)(skb->data);
> +	ipv6_addr_set_v4mapped(iph->daddr, &daddr);
> +	if (type == ICMP_DEST_UNREACH && code == ICMP_PORT_UNREACH) {
> +		struct homa_common_hdr *h = (struct homa_common_hdr *)(skb->data
> +				+ iph->ihl * 4);
> +
> +		port = ntohs(h->dport);
> +		error = -ENOTCONN;
> +	} else if (type == ICMP_DEST_UNREACH) {
> +		if (code == ICMP_PROT_UNREACH)
> +			error = -EPROTONOSUPPORT;
> +		else
> +			error = -EHOSTUNREACH;
> +	} else {
> +		pr_notice("%s invoked with info %x, ICMP type %d, ICMP code %d\n",
> +			  __func__, info, type, code);
> +	}
> +	if (error != 0)
> +		homa_abort_rpcs(hnet, &daddr, port, error);
> +	return 0;
> +}
> +
> +/**
> + * homa_err_handler_v6() - Invoked by IP to handle an incoming error
> + * packet, such as ICMP UNREACHABLE.
> + * @skb:    The incoming packet; skb->data points to the byte just after
> + *          the ICMP header (the first byte of the embedded packet IP header).
> + * @opt:    Not used.
> + * @type:   Type of ICMP packet.
> + * @code:   Additional information about the error.
> + * @offset: Total length of IPv6 header, including any extension headers.
> + * @info:   Information about the error that occurred?
> + *
> + * Return: zero, or a negative errno if the error couldn't be handled here.
> + */
> +int homa_err_handler_v6(struct sk_buff *skb, struct inet6_skb_parm *opt,
> +			u8 type,  u8 code,  int offset,  __be32 info)
> +{
> +	const struct ipv6hdr *iph = (const struct ipv6hdr *)skb->data;
> +	struct homa_net *hnet = homa_net(dev_net(skb->dev));
> +	int error = 0;
> +	int port = 0;
> +
> +	if (type == ICMPV6_DEST_UNREACH && code == ICMPV6_PORT_UNREACH) {
> +		const struct homa_common_hdr *h;
> +
> +		h = (struct homa_common_hdr *)(skb->data + offset);
> +		port = ntohs(h->dport);
> +		error = -ENOTCONN;
> +	} else if (type == ICMPV6_DEST_UNREACH && code == ICMPV6_ADDR_UNREACH) {
> +		error = -EHOSTUNREACH;
> +	} else if (type == ICMPV6_PARAMPROB && code == ICMPV6_UNK_NEXTHDR) {
> +		error = -EPROTONOSUPPORT;
> +	}
> +	if (error != 0)
> +		homa_abort_rpcs(hnet, &iph->daddr, port, error);
> +	return 0;
> +}
> +
> +/**
> + * homa_poll() - Invoked by Linux as part of implementing select, poll,
> + * epoll, etc.
> + * @file:  Open file that is participating in a poll, select, etc.
> + * @sock:  A Homa socket, associated with @file.
> + * @wait:  This table will be registered with the socket, so that it
> + *         is notified when the socket's ready state changes.
> + *
> + * Return: A mask of bits such as EPOLLIN, which indicate the current
> + *         state of the socket.
> + */
> +__poll_t homa_poll(struct file *file, struct socket *sock,
> +		   struct poll_table_struct *wait)
> +{
> +	struct homa_sock *hsk = homa_sk(sock->sk);
> +	__poll_t mask;
> +
> +	mask = 0;
> +	sock_poll_wait(file, sock, wait);
> +	if (homa_sock_wmem_avl(hsk)) {
> +		mask |= EPOLLOUT | EPOLLWRNORM;
> +	} else {
> +		set_bit(HOMA_SOCK_NOSPACE, &hsk->flags);
> +		sk_set_bit(SOCKWQ_ASYNC_NOSPACE, &hsk->sock);

[Severity: Medium]
Does this need a second homa_sock_wmem_avl() check after the bits are
set? homa_rpc_reap() can free memory on another CPU between the first
check and set_bit()/sk_set_bit(). In that case
homa_sock_write_space() finds HOMA_SOCK_NOSPACE clear and
sock_wake_async() finds SOCKWQ_ASYNC_NOSPACE clear. Neither bit is
cleared and no POLL_OUT signal is sent.

homa_poll() then sets both bits and returns without EPOLLOUT, even
though space is available. Blocking pollers are still woken through
the wait queue registered by sock_poll_wait(), but FASYNC users miss
the transition.

HOMA_SOCK_NOSPACE also stays set, so homa_recvmsg() and
homa_dispatch_pkts() keep reaping aggressively until some later reap
calls homa_sock_write_space() again.

tcp_poll() closes this window with smp_mb__after_atomic() followed by
a second writability check. Would the same pattern work here?

> +	}
> +
> +	/* These flags mimic what datagram_poll does when sk_shutdown is
> +	 * SHUTDOWN_MASK.
> +	 */
> +	if (hsk->shutdown)
> +		mask |= EPOLLIN | EPOLLRDNORM | EPOLLRDHUP | EPOLLHUP;
> +
> +	if (!list_empty(&hsk->ready_rpcs))
> +		mask |= EPOLLIN | EPOLLRDNORM;
> +	return mask;
> +}
> +
> +/**
> + * homa_hrtimer() - This function is invoked by the hrtimer mechanism to
> + * wake up the timer thread. Runs at IRQ level.
> + * @timer:   The timer that triggered; not used.
> + *
> + * Return:   Always HRTIMER_NORESTART.
> + */
> +enum hrtimer_restart homa_hrtimer(struct hrtimer *timer)
> +{
> +	wake_up_process(timer_kthread);
> +	return HRTIMER_NORESTART;
> +}
> +
> +/**
> + * homa_timer_main() - Top-level function for the timer thread.
> + * @transport:  Pointer to struct homa.
> + *
> + * Return:         Always 0.
> + */
> +int homa_timer_main(void *transport)
> +{
> +	struct homa *homa = (struct homa *)transport;
> +	ktime_t tick_interval;
> +	u64 nsec;
> +
> +	hrtimer_setup(&hrtimer, homa_hrtimer, CLOCK_MONOTONIC,
> +		      HRTIMER_MODE_REL);
> +	nsec = 1000000;                   /* 1 ms */
> +	tick_interval = ns_to_ktime(nsec);
> +	while (1) {
> +		set_current_state(TASK_UNINTERRUPTIBLE);
> +		if (!kthread_should_stop()) {
> +			hrtimer_start(&hrtimer, tick_interval,
> +				      HRTIMER_MODE_REL);
> +			schedule();
> +		}
> +		__set_current_state(TASK_RUNNING);
> +		if (kthread_should_stop())
> +			break;
> +		homa_timer(homa);
> +	}
> +	hrtimer_cancel(&hrtimer);
> +	return 0;
> +}
> +
> +/**
> + * homa_make_header_avl() - Invokes pskb_may_pull to make sure that all the
> + * Homa header information for a packet is in the linear part of the skb
> + * where it can be addressed using skb_transport_header. Also verifies that
> + * the packet is long enough to contain a complete header for the Homa
> + * packet type.
> + * @skb:     Packet for which header is needed.
> + * Return:   True for success; false means pskb_may_pull failed, or the
> + *           packet didn't contain a complete header.
> + */
> +bool homa_make_header_avl(struct sk_buff *skb)
> +{
> +	struct homa_common_hdr *h;
> +	int header_offset;
> +	int pull_length;
> +	int header_avl;
> +
> +	header_offset = skb_transport_header(skb) - skb->data;
> +	pull_length = header_offset + HOMA_MAX_HEADER;
> +	if (pull_length > skb->len)
> +		pull_length = skb->len;
> +	if (!pskb_may_pull(skb, pull_length))
> +		return false;
> +
> +	header_avl = skb->len - header_offset;
> +	h = (struct homa_common_hdr *)skb_transport_header(skb);
> +	if (unlikely(header_avl < sizeof(struct homa_common_hdr) ||
> +		     h->type < DATA || h->type > MAX_OP ||
> +		     header_avl < header_lengths[h->type - DATA]))
> +		return false;
> +	return true;
> +}
> +
> +MODULE_LICENSE("Dual BSD/GPL");
> +MODULE_AUTHOR("John Ousterhout <ouster@cs.stanford.edu>");
> +MODULE_DESCRIPTION("Homa transport protocol");
> +MODULE_VERSION("1.0");
> +
> +/* Arrange for this module to be loaded automatically when a Homa socket is
> + * opened. Apparently symbols don't work in the macros below, so must use
> + * numeric values for IPPROTO_HOMA (146) and SOCK_DGRAM(2).
> + */
> +MODULE_ALIAS_NET_PF_PROTO_TYPE(PF_INET, 146, 2);
> +MODULE_ALIAS_NET_PF_PROTO_TYPE(PF_INET6, 146, 2);

[Severity: High]
Does this grouping also need to compare dport? skb2 is put in the
same batch as skb whenever sender_id and the source address match,
but homa_dispatch_pkts() looks up hsk with homa_sock_find() using
only the first skb's dport. It then feeds every skb in the list to
that socket and to the RPC it finds there.

The sender_id of a server RPC is chosen by the remote peer, so a peer
can send DATA packets with the same sender_id to two different local
ports. When several of them reach this loop together on frag_list,
packets addressed to the second port get added to an RPC on the
first port's socket, which may belong to a different user. They are
also accepted even if nothing is bound to the port they were sent to.

Should the batching predicate also require h2->dport == h->dport?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215214635.67984-1-ouster%40cs.stanford.edu
