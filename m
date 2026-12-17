Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465920;
	b=WkRbH0ppuTDZjczoyrFZ3105TVWL3Ztf5XdWo8F28IofiAYH2LQGxksXKJZTBVv02+Xc
	 sZaitqct2D2mRpiB0JmxEYLZyxh1YwrQLDmgajGk5rC6hPW91EMVDRVjKds9plryDLh3L
	 bXBBIZZ8Fi7kcaitBmHJGC56M3V312KVKDMY53OIY9jbzc0+CTUP4bmJY0CNuTBpcR3IJ
	 FzIHRCp+C3vKPugXRGQxtnrLCEz3KXZn142r34bg7MoxrmBnVZh0MSLsMrbhDGR+A1vKU
	 h0ucYXMhCCbBtubT/G0LMg8gnmVcO8YxEfIZPvFpzUY0NN9BU4JPCTSm+c+jic/rIYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465920;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Moq4qcr5SelQsFa7MRuFVHaUWP/qBniQwC7QnHg/Gg4=;
	b=nj52weRkUeFvK9QwEMaOnpSMnZQzj+Gjs5AoiOs/XdhxqDlI2cKS95knFWEOzF6YLC/b
	 Qbb3+8IPgKRiFur2bZ1IuJfWZ2kofwvxtTuP9NeHuBJjbchxhVPCHD4qnWeVKJPuYFfHi
	 NV7liPVQW53q0bcNSUb8RQI5OIjrCwdd6FjKXJMsL15f64lIFaeuheCMv+Q0St95AWmvn
	 EN83SfhEE0YK+Yn7JPErqFHbeYVc4uSlx+S0mlyuAypYEVfJ2+ipPG2HBKdAvbRUBpW0N
	 BN3OYciykYRF4q1K6ekEKvnno7W9Bo1h6Kp42LgMPOQJnh3I0F+/1vBmj7KDaj2yMVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auRkO7Fe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92DA606A31D;
	Thu, 17 Dec 2026 00:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auRkO7Fe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A4B1F01565;
	Thu, 17 Dec 2026 00:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465920;
	bh=Moq4qcr5SelQsFa7MRuFVHaUWP/qBniQwC7QnHg/Gg4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=auRkO7Fes52tAq11A/4SAxBX48fQkG4huKiNbPloBWY6jRv7d46mLqumoDpCZEj7j
	 RilfT2oqujrvvkn+Ut28xIFLnuJCZ6Q6iGnk2JsdAssW19wGQ/AbGU2clOwqS9eRvl
	 CZHg1nd3OiapuByV84SE1ZCFfUBA5DbNsjx4Fc7X1HHgPiHqO/vksvyrLPUQsNEmYV
	 zAoJ9cfjz699mZDv94p6oyvJtDiCgC81V6/w/MM8c8Wktus94ygTwcDQPu4QOzvay9
	 M5Y1OVUMjgJ0JnbqavSj+LH6dlEbS1N1VpOR0FF/DFU3LoeW4B53zVq7vUwwvbRrOR
	 lbq6LNPBKWNAw==
Subject:
 Re: [PATCH net-next v21 07/15] net: homa: create homa_sock.h and homa_sock.c
From: netdev-bot+sashiko@kernel.org
To: ouster@cs.stanford.edu
Cc: netdev@vger.kernel.org, pabeni@redhat.com, edumazet@google.com,
 horms@kernel.org, kuba@kernel.org, skhan@linuxfoundation.org,
 bagasdotme@gmail.com, linux-doc@vger.kernel.org, corbet@lwn.net
Date: Thu, 17 Dec 2026 00:05:19 +0000
Message-ID: <179746591969.3147.14800392464723692868@kernel.org>
In-Reply-To: <20261215214635.67984-8-ouster@cs.stanford.edu>
References: <20261215214635.67984-8-ouster@cs.stanford.edu>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 11 potential
issue(s) to consider.

Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 4 =C2=B7 Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In homa_sock_init() (net/homa/homa_sock.c), `int abort_count;`
  at line 182 is declared without an initializer and is never assigned=E2=80=
=A6
- [Medium] homa_sock_bind() (net/homa/homa_sock.c) accepts any port from
  1 to 32767.
- [Medium] Default (client) ports are handed out strictly in sequence:
  homa_sock_init() (net/homa/homa_sock.c) does `port =3D=E2=80=A6
- [Medium] net/homa: return truncation and signal handling bugs in
  homa_sock_wait_wmem()
- [Medium] net: homa: embedded RPC buckets force costly order-4 slab
  allocations
- [Low] Many kernel-doc comments and other comments in
  net/homa/homa_sock.h and net/homa/homa_sock.c are wrong: (1) struct=E2=80=A6
- [Low] The homa_sock_bind() kernel-doc in net/homa/homa_sock.c says "If
  an error is returned, hsk->error_msg is set." The -EINVAL, -ESHUTDOWN=E2=80=
=A6
- [Low] The struct homa_sock_link doc (net/homa/homa_sock.h) says links
  are separate objects so that "during the transition, multiple of these=E2=
=80=A6
- [Low] Two in-tree descriptions of how active_rpcs may be traversed
  conflict.
- [Low] homa_sock_init() (net/homa/homa_sock.c) says "Do things requiring
  memory allocation before locking the socket, so that GFP_ATOMIC is not=E2=
=80=A6
- [Low] Socket fields that are read locklessly are written with plain
  stores under unrelated locks: - hsk->shutdown is written under=E2=80=A6

--

net: homa: create homa_sock.h and homa_sock.c

This patch adds homa_sock.c and homa_sock.h, which manage the state Homa
keeps for each open socket. That covers the global socket table with
RCU-based lookup and scanning, socket init, default port assignment and
bind, and shutdown and destruction. It also adds tx memory waiting and
wakeup.

> diff --git a/net/homa/homa_sock.c b/net/homa/homa_sock.c
> new file mode 100644
> index 0000000000000..5eb2410f5110f
> --- /dev/null
> +++ b/net/homa/homa_sock.c
> @@ -0,0 +1,628 @@

[ ... ]

> +int homa_sock_init(struct homa_sock *hsk)
> +{
> +	struct homa_pool *buffer_pool;
> +	struct homa_socktab *socktab;
> +	struct homa_sock *other;
> +	struct homa_net *hnet;
> +	struct homa *homa;
> +	int abort_count;
> +	int result =3D 0;
> +	u16 port;
> +	int i;

[ ... ]

> +	/* Pick a default port. Must keep the socktab locked from now
> +	 * until the new socket is added to the socktab, to ensure that
> +	 * no other socket chooses the same port.
> +	 */
> +	spin_lock_bh(&socktab->write_lock);
> +	port =3D hnet->prev_default_port;
> +	while (1) {
> +		port++;
> +		if (port < HOMA_MIN_DEFAULT_PORT)
> +			port =3D HOMA_MIN_DEFAULT_PORT;

[Severity: Medium]
Default client ports are handed out in strict sequence, starting from
hnet->prev_default_port. The homa_sock_bind() kernel-doc says an unbound
socket keeps "its randomly assigned client port", which doesn't match
this code.

RPC ids also come from the sequential next_outgoing_id, so the (peer,
client port, RPC id) tuple that identifies an RPC is easy to predict.
Could that make it easier for an off-path sender to inject forged
responses or control packets into another user's RPCs?

A local user can also tell how many Homa sockets others in the namespace
have created by watching their own port numbers.

Should the default port be randomized, along the lines of RFC 6056? If
not, the kernel-doc should be corrected.

> +		other =3D homa_sock_find(hnet, port);
> +		if (!other)
> +			break;
> +		sock_put(&other->sock);
> +		abort_count--;
> +		if (abort_count <=3D 0) {
> +			spin_unlock_bh(&socktab->write_lock);
> +			result =3D -EADDRNOTAVAIL;
> +			goto error;
> +		}

[Severity: High]
Is abort_count ever initialized? It is declared without an initializer
at the top of homa_sock_init(), and nothing in net/homa/ assigns it. The
first read is this decrement of an uninitialized stack value.

The v21 changelog says this change will "Fix infinite loop potential
possibilty when choosing default port". Without a starting value the
bound doesn't work. Was it meant to start at HOMA_NUM_DEFAULT_PORTS from
include/uapi/linux/homa.h?

CONFIG_INIT_STACK_ALL_ZERO is the default when the compiler supports
it. With it, abort_count starts at 0, so the first collision returns
-EADDRNOTAVAIL even when thousands of default ports are free.

The goto error path also skips this:

	hnet->prev_default_port =3D port;

So every later socket() in the namespace probes the same occupied port
and fails the same way, until the socket holding that port is closed.

Collisions happen naturally once the u16 counter wraps back to
HOMA_MIN_DEFAULT_PORT while a long-lived socket still holds an early
default port. An unprivileged user can also force one by keeping a
socket open and cycling about 32K socket()/close() calls.

With INIT_STACK_NONE, a large garbage value lets this loop run up to
about 2^31 times when the range is exhausted. Each pass drops and
retakes the global socktab->write_lock. A garbage value of INT_MIN
would also make the decrement a signed overflow.

> +		spin_unlock_bh(&socktab->write_lock);
> +		cond_resched();
> +		spin_lock_bh(&socktab->write_lock);
> +	}
> +	result =3D homa_sock_link(hsk, port);

[Severity: Low]
Earlier in homa_sock_init() there is this comment:

	/* Do things requiring memory allocation before locking the socket,
	 * so that GFP_ATOMIC is not needed.
	 */

But homa_sock_link() is called here with socktab->write_lock held, and
it does:

	slink =3D kmalloc_obj(*slink, GFP_ATOMIC | __GFP_ACCOUNT);

Is the comment still accurate? As written, socket() and bind() can fail
with -ENOMEM under memory pressure. A GFP_KERNEL allocation made before
taking the lock would survive that pressure.

Could the homa_sock_link object be allocated before spin_lock_bh() and
passed in?

> +	hnet->prev_default_port =3D port;

[ ... ]

> +/**
> + * homa_sock_link() - Add a socket to the hash table for its socktab,
> + * so that it will be discoverable through homa_sock_find. If the socket
> + * is already linked, the current link will be removed.
> + * @hsk:    Socket to link in; hsk->port will be used to determine
> + *          where the socket is linked in it socktab. Caller must hold
> + *          the lock for the socket's socktab.

[Severity: Low]
This kernel-doc says hsk->port picks the bucket. The code actually uses
the @port argument:

	&socktab->buckets[homa_socktab_bucket(hsk->hnet, port)]

and writes hsk->port only afterwards.

There are several other comment inaccuracies in this patch:

- struct homa_socktab says the table is "managed exclusively by
  homa_socktab.c", but that file doesn't exist.

- homa_socktab_scan.@avail refers to "@links" and "homa_sock_next".
  These are @socks and homa_socktab_next().

- homa_socktab_scan.@hsk still describes per-bucket behavior ("reached
  the end of the current bucket").

- homa_socktab_next() says the reference is released by
  "homa_socktab_end". The function is homa_socktab_end_scan().

- homa_server_rpc_bucket() says "we can use the id directly as hash",
  but the code uses (id >> 1).

- homa_bucket_lock() says @id is "Used only for metrics", but @id is not
  used at all.

- homa_sock_bind() mentions a "randomly assigned client port", but
  ports are assigned sequentially.

- homa_sock_wait_wmem() says "-EWOLDBLOCK". It also says the call blocks
  until usage drops below the limit, but it returns 0 when
  HOMA_SOCK_NOSPACE is cleared even if usage is still over the limit.

- The "Spinlock Implications" section in homa_impl.h says Homa spinlocks
  "disable interrupts", but they use spin_lock_bh().

> + * @port:   Port to use for the socket; if this function succeeds, this
> + *          number will be stored in hsk.
> + *
> + * Return:  0 for success, otherwise a negative errno.
> + */
> +int homa_sock_link(struct homa_sock *hsk, int port)
> +	__must_hold(hsk->homa->socktab->write_lock)
> +{
> +	struct homa_socktab *socktab =3D hsk->homa->socktab;
> +	struct homa_sock_link *slink;
> +
> +	slink =3D kmalloc_obj(*slink, GFP_ATOMIC | __GFP_ACCOUNT);
> +	if (!slink)
> +		return -ENOMEM;
> +	homa_sock_unlink(hsk);
> +	slink->hsk =3D hsk;
> +	slink->sequence =3D socktab->next_sequence;
> +	socktab->next_sequence++;

[Severity: Low]
The struct homa_sock_link comment says links are separate objects so
that "during the transition, multiple of these objects may exist for a
socket so that socktab scans are not disrupted by the change in
position". Does homa_sock_link() actually provide that?

hsk->slink is a single pointer, so homa_sock_unlink() removes the only
existing link and frees it with kfree_rcu(). The new link then goes at
the head of the new bucket with the highest sequence number.

homa_socktab_fill_scan() only takes links where:

	if (slink->sequence < scan->sequence) {

Suppose a concurrent bind() moves the socket into a bucket the scan has
already passed, or into the current bucket. It looks like the scan
would then never return the socket. If the socket moves to a later
bucket, the scan can return it twice.

That contradicts the homa_socktab_start_scan() promise that every
socket present when the scan starts is eventually returned. Scans such
as homa_abort_rpcs() in homa_rpc.c and the timer scan could skip that
socket for one pass.

[ ... ]

> +	rcu_read_lock();
> +	list_for_each_entry_rcu(rpc, &hsk->active_rpcs, active_links) {
> +		homa_rpc_lock(rpc);
> +		homa_rpc_end(rpc);
> +		homa_rpc_unlock(rpc);
> +	}
> +	rcu_read_unlock();

[Severity: Low]
This walks active_rpcs under rcu_read_lock() plus protect_count, without
main_lock. That matches the struct homa_sock comment ("Manipulate with
RCU so timer can access without locking").

The "Lists of RPCs" section of the locking strategy in homa_impl.h says
something different:

	Such code must first lock
	the socket (to protect access to the link pointers) then lock
	individual RPCs on the list.

It doesn't mention RCU at all. Should homa_impl.h be updated to
describe the RCU model that homa_sock_shutdown(), homa_timer and
homa_abort_rpcs() actually use?

[ ... ]

> +int homa_sock_bind(struct homa_net *hnet, struct homa_sock *hsk,
> +		   u16 port)
> +{
> +	struct homa_socktab *socktab =3D hnet->homa->socktab;
> +	struct homa_sock *owner;
> +	int result =3D 0;
> +
> +	if (port =3D=3D 0)
> +		return result;
> +	if (port >=3D HOMA_MIN_DEFAULT_PORT) {
> +		homa_sock_set_msg(hsk, "port number invalid: in the automatically assign=
ed range");
> +		return -EINVAL;
> +	}

[Severity: Medium]
This is the only check on the requested port, so any port from 1 to
HOMA_MIN_DEFAULT_PORT - 1 is accepted. Later in the series, homa_bind()
in homa_plumbing.c calls homa_sock_bind() directly, so the privilege
check in inet_bind() never runs.

Is an inet_port_requires_bind_service() check, or
ns_capable(net->user_ns, CAP_NET_BIND_SERVICE), needed here?

Without one, an unprivileged local user can bind a low Homa server port
(below ip_unprivileged_port_start) before the real service does. They
can then receive requests meant for that service and send forged
responses. TCP, UDP and SCTP enforce this check for AF_INET/AF_INET6
sockets.

If Homa's port space is meant to be exempt from
ip_unprivileged_port_start, could that be documented?

> +	homa_sock_lock(hsk);

[ ... ]

> +	result =3D homa_sock_link(hsk, port);
> +	if (result =3D=3D 0)
> +		hsk->is_server =3D true;

[Severity: Medium]
net/homa: return truncation and signal handling bugs in homa_sock_wait_wmem()

Consequence and blast radius: Localized incorrect errno returns and broken PO=
SIX/Linux SA_RESTART syscall-restart semantics on the caller's own Homa sendm=
sg() calls when TX socket memory is temporarily full. No kernel crash, memory=
 corruption, leak, or cross-user impact occurs.
Actor, privilege, and threat-model boundary: Reachable by any unprivileged lo=
cal user calling sendmsg() (and optionally setsockopt(SO_SNDTIMEO)) on their =
own Homa socket. Does not cross a security boundary under the Linux kernel th=
reat model.
Likelihood, preconditions, and confidence: High confidence directly visible i=
n net/homa/homa_sock.c:560-596, with its caller verified at net/homa/homa_plu=
mbing.c:778 and unchanged through series end commit 30d783bb305850743675846e5=
2c4d25bdbd7eef0. Calibrated as Medium as a localized functional and errno-han=
dling bug on blocking/nonblocking wmem waits.

Code proof (two related defects in homa_sock_wait_wmem() return handling):
1. 64-bit long to 32-bit int truncation: wait_event_interruptible_timeout() (=
include/linux/wait.h:533-541) returns a long remaining jiffies count (0 on ti=
meout, >=3D 1 when the wait condition becomes true, or -ERESTARTSYS on signal=
). sock_set_timeout() (net/core/sock.c:453-458) allows userspace via SO_SNDTI=
MEO to set sk->sk_sndtimeo to any long value up to MAX_SCHEDULE_TIMEOUT (LONG=
_MAX). Because homa_sock_wait_wmem() stores the return value in int result (l=
ines 563 and 583), on 64-bit systems any positive remaining jiffies value who=
se lower 32 bits are zero (such as 0x100000000L, ~49.7 days at HZ=3D1000) tru=
ncates to 0, causing line 593 (if (result =3D=3D 0) return -EWOULDBLOCK;) to =
spuriously fail with -EWOULDBLOCK even though the wait condition succeeded.
2. Unconditional signal_pending(current) check and missing sock_intr_errno(ti=
meo): Lines 591-592 unconditionally check if (signal_pending(current)) return=
 -EINTR; instead of checking result =3D=3D -ERESTARTSYS (with long result) an=
d returning sock_intr_errno(timeo). First, when nonblocking is true (timeo =
=3D=3D 0, passed from homa_sendmsg() for MSG_DONTWAIT) and no memory is avail=
able (result =3D=3D 0), or when TX memory becomes available immediately witho=
ut sleeping (result > 0), a pending signal causes homa_sock_wait_wmem() to er=
roneously return -EINTR instead of -EWOULDBLOCK or 0. Second, when a blocking=
 send without a finite SO_SNDTIMEO (timeo =3D=3D MAX_SCHEDULE_TIMEOUT) is int=
errupted by a signal, returning -EINTR directly instead of sock_intr_errno(ti=
meo) (-ERESTARTSYS when timeo =3D=3D MAX_SCHEDULE_TIMEOUT, include/net/sock.h=
:2804) prevents automatic syscall restart under SA_RESTART.

[Severity: Low]
The homa_sock_bind() kernel-doc says "If an error is returned,
hsk->error_msg is set." The -EINVAL, -ESHUTDOWN and -EADDRINUSE paths
all call homa_sock_set_msg().

When homa_sock_link() fails its GFP_ATOMIC allocation, it returns
-ENOMEM and no message is set. Would HOMAIOCINFO then report a stale
message such as "no error"?

[ ... ]

> +struct homa_sock *homa_sock_find(struct homa_net *hnet, u16 port)
> +{
> +	int bucket =3D homa_socktab_bucket(hnet, port);
> +	struct homa_sock *result =3D NULL;
> +	struct homa_sock_link *slink;
> +	struct homa_sock *hsk;
> +
> +	rcu_read_lock();
> +	hlist_for_each_entry_rcu(slink, &hnet->homa->socktab->buckets[bucket],
> +				 links) {
> +		hsk =3D slink->hsk;
> +		if (hsk && hsk->port =3D=3D port && hsk->hnet =3D=3D hnet &&
> +		    !hsk->shutdown &&
> +		    refcount_inc_not_zero(&hsk->sock.sk_refcnt)) {

[Severity: Low]
homa_sock_find() runs under RCU only, including from softirq packet
receive. It reads hsk->port and hsk->shutdown without a lock, but those
fields are written with plain stores under other locks:

- hsk->shutdown is written under main_lock in homa_sock_shutdown() and
  in the homa_sock_init() error path. It is also read without a lock in
  homa_sock_wait_wmem().

- hsk->port is written in homa_sock_link() under socktab->write_lock.

homa_sock_link() also publishes the new slink with hlist_add_head_rcu()
before it stores hsk->port, inet_num and inet_sport. A concurrent
reader can therefore find the new link while hsk->port still holds the
old value.

Similarly, homa_sock_shutdown() writes hsk->sock.sk_shutdown with a
plain store, while core networking code uses READ_ONCE()/WRITE_ONCE()
for sk_shutdown.

error_msg already uses WRITE_ONCE() to avoid tearing. Should these
fields use READ_ONCE()/WRITE_ONCE() as well? KCSAN will likely report
them as written.

[ ... ]

> diff --git a/net/homa/homa_sock.h b/net/homa/homa_sock.h
> --- /dev/null
> +++ b/net/homa/homa_sock.h
> @@ -0,0 +1,564 @@
> +/* SPDX-License-Identifier: BSD-2-Clause OR GPL-2.0+ */
> +
> +/* This file defines structs and other things related to Homa sockets.  */
> +
> +#ifndef _HOMA_SOCK_H
> +#define _HOMA_SOCK_H
> +
> +/* Forward declarations. */
> +struct homa;
> +struct homa_pool;
> +struct homa_sock;
> +
> +/* Number of hash buckets in a homa_socktab. Must be a power of 2. */
> +#define HOMA_SOCKTAB_BUCKET_BITS 10
> +#define HOMA_SOCKTAB_BUCKETS BIT(HOMA_SOCKTAB_BUCKET_BITS)
> +
> +/**
> + * struct homa_socktab - A hash table that maps from port numbers (either
> + * client or server) to homa_sock objects.
> + *
> + * This table is managed exclusively by homa_socktab.c, using RCU to
> + * minimize synchronization during lookups.
> + */
> +struct homa_socktab {
> +	/**
> +	 * @write_lock: Controls all modifications to this object; not needed
> +	 * for socket lookups (RCU is used instead). Also used to
> +	 * synchronize port allocation.
> +	 */
> +	spinlock_t write_lock;
> +
> +	/**
> +	 * @next_sequence: Next sequence number to assign for a
> +	 * homa_sock_link.
> +	 */
> +	u64 next_sequence;
> +
> +	/**
> +	 * @buckets: Heads of chains for hash table buckets. Chains
> +	 * consist of homa_sock_link objects, in decreasing order of
> +	 * sequence number.
> +	 */
> +	struct hlist_head buckets[HOMA_SOCKTAB_BUCKETS];
> +};
> +
> +/**
> + * struct homa_sock_link - Used to link a socket into a list associated
> + * with a bucket in a homa_socktab. This is a separate dynamically
> + * allocated object because a socket may need to change its position in
> + * the homa_socktab (because its port number changes); during the
> + * transition, multiple of these objects may exist for a socket so that
> + * socktab scans are not disrupted by the change in position. The lifetime
> + * of these objects is managed with RCU.
> + */
> +struct homa_sock_link {
> +	/** @hsk: The socket associated with this link. */
> +	struct homa_sock *hsk;
> +
> +	/**
> +	 * @sequence: Unique sequence number for this struct among all structs
> +	 * in a socktab (smaller means older).
> +	 */
> +	u64 sequence;
> +
> +	/**
> +	 * @links: Links this object into the chain for a bucket in a
> +	 * homa_socktab.
> +	 */
> +	struct hlist_node links;
> +
> +	/** @rcu_head: Used for RCU-based freeing of this object. */
> +	struct rcu_head rcu_head;
> +};
> +
> +/**
> + * struct homa_socktab_scan - Records the state of an iteration over all
> + * the entries in a homa_socktab, in a way that is safe against concurrent
> + * reclamation of sockets.
> + */
> +struct homa_socktab_scan {
> +	/** @socktab: The table that is being scanned. */
> +	struct homa_socktab *socktab;
> +
> +	/**
> +	 * @hsk: Points to the current socket in the iteration, or NULL if
> +	 * we're at the beginning of the iteration or have reached the end of
> +	 * the current bucket. If non-NULL then we are holding a reference
> +	 * to this socket.
> +	 */
> +	struct homa_sock *hsk;
> +
> +	/**
> +	 * @current_bucket: The index of the bucket in socktab->buckets
> +	 * currently being scanned.
> +	 */
> +	int current_bucket;
> +
> +	/**
> +	 * @avail: The first @avail entries in @links are valid and
> +	 * available for homa_sock_next to return.
> +	 */
> +	int avail;
> +
> +	/**
> +	 * @socks: Used to collect a bunch of sockets by scanning hash table
> +	 * bucket chains. Sockets are then returned from here by
> +	 * homa_socktab_next. We own a reference for each of these sockets.
> +	 */
> +#define HOMA_MAX_SCANNED_SOCKS 5
> +	struct homa_sock *socks[HOMA_MAX_SCANNED_SOCKS];
> +
> +	/**
> +	 * @sequence: All homa_sock_links with @sequence numbers >=3D this
> +	 * have already been scanned from @current_bucket.
> +	 */
> +	u64 sequence;
> +};
> +
> +/**
> + * struct homa_rpc_bucket - One bucket in a hash table of RPCs.
> + */
> +
> +struct homa_rpc_bucket {
> +	/**
> +	 * @lock: serves as a lock both for this bucket (e.g., when
> +	 * adding and removing RPCs) and also for all of the RPCs in
> +	 * the bucket. Must be held whenever looking up an RPC in
> +	 * this bucket or manipulating an RPC in the bucket. This approach
> +	 * has the following properties:
> +	 * 1. An RPC can be looked up and locked (a common operation) with
> +	 *    a single lock acquisition.
> +	 * 2. Looking up and locking are atomic: there is no window of
> +	 *    vulnerability where someone else could delete an RPC after
> +	 *    it has been looked up and before it has been locked.
> +	 * 3. The lookup mechanism does not use RCU.  This is important because
> +	 *    RPCs are created rapidly and typically live only a few tens of
> +	 *    microseconds.  As of May 2025 RCU introduces a lag of about
> +	 *    25 ms before objects can be deleted; for RPCs this would result
> +	 *    in hundreds or thousands of RPCs accumulating before RCU allows
> +	 *    them to be deleted.
> +	 * This approach has the disadvantage that RPCs within a bucket share
> +	 * locks and thus may not be able to work concurrently, but there are
> +	 * enough buckets in the table to make such colllisions rare.
> +	 *
> +	 * See "Homa Locking Strategy" in homa_impl.h for more info about
> +	 * locking.
> +	 */
> +	spinlock_t lock;
> +
> +	/**
> +	 * @id: identifier for this bucket, used in error messages etc.
> +	 * It's the index of the bucket within its hash table bucket
> +	 * array, with an additional offset to separate server and
> +	 * client RPCs.
> +	 */
> +	int id;
> +
> +	/** @rpcs: list of RPCs that hash to this bucket. */
> +	struct hlist_head rpcs;
> +};
> +
> +/**
> + * define HOMA_CLIENT_RPC_BUCKETS - Number of buckets in hash tables for
> + * client RPCs. Must be a power of 2.
> + */
> +#define HOMA_CLIENT_RPC_BUCKETS 1024
> +
> +/**
> + * define HOMA_SERVER_RPC_BUCKETS - Number of buckets in hash tables for
> + * server RPCs. Must be a power of 2.
> + */
> +#define HOMA_SERVER_RPC_BUCKETS 1024
> +
> +/**
> + * struct homa_sock - Information about an open socket.
> + */
> +struct homa_sock {
> +	/* Info for other network layers. Note: IPv6 info (struct ipv6_pinfo
> +	 * comes at the very end of the struct, *after* Homa's data, if this
> +	 * socket uses IPv6).
> +	 */
> +	union {
> +		/** @sock: generic socket data; must be the first field. */
> +		struct sock sock;
> +
> +		/**
> +		 * @inet: generic Internet socket data; must also be the
> +		 first field (contains sock as its first member).
> +		 */
> +		struct inet_sock inet;
> +	};
> +
> +	/**
> +	 * @homa: Overall state about the Homa implementation. NULL
> +	 * means this socket was never initialized or has been deleted.
> +	 */
> +	struct homa *homa;
> +
> +	/**
> +	 * @hnet: Overall state specific to the network namespace for
> +	 * this socket.
> +	 */
> +	struct homa_net *hnet;
> +
> +	/**
> +	 * @buffer_pool: used to allocate buffer space for incoming messages.
> +	 * Storage is dynamically allocated.
> +	 */
> +	struct homa_pool *buffer_pool;
> +
> +	/**
> +	 * @saved_destruct: The value of sock.sk_destruct (e.g.
> +	 * inet_sock_destruct) before Homa replaced it with
> +	 * homa_sock_destruct; homa_sock_destruct must invoke it.
> +	 */
> +	void (*saved_destruct)(struct sock *sk);
> +
> +	/**
> +	 * @port: Port number: identifies this socket uniquely among all
> +	 * those on this node.
> +	 */
> +	u16 port;
> +
> +	/**
> +	 * @is_server: True means that this socket can act as both client
> +	 * and server; false means the socket is client-only.
> +	 */
> +	bool is_server;
> +
> +	/**
> +	 * @shutdown: True means the socket is no longer usable (either
> +	 * shutdown has already been invoked, or the socket was never
> +	 * properly initialized). Note: can't use the SOCK_DEAD flag for
> +	 * this because that flag doesn't get set until much later in the
> +	 * process of closing a socket.
> +	 */
> +	bool shutdown;
> +
> +	/**
> +	 * @ip_header_length: Length of IP headers for this socket (depends
> +	 * on IPv4 vs. IPv6).
> +	 */
> +	int ip_header_length;
> +
> +	/** @slink: Links this socket into a homa_socktab bucket. */
> +	struct homa_sock_link *slink;
> +
> +	/**
> +	 * @error_msg: Static string giving human-readable information about
> +	 * the reason for the last error returned by a Homa kernel call.
> +	 * Applications can fetch this with the HOMAIOCINFO ioctl to figure
> +	 * out why a call failed. This field is intentionally unsynchronized:
> +	 * if errors occur concurrently in different threads, the last
> +	 * writer wins. However, all accesses must use READ_ONCE/WRITE_ONCE
> +	 * (set it with homa_sock_set_msg) so that the compiler cannot tear
> +	 * the pointer into multiple smaller loads or stores.
> +	 */
> +	char *error_msg;
> +
> +	/* Information above is (almost) never modified; start a new
> +	 * cache line below for info that is modified frequently.
> +	 */
> +
> +	/**
> +	 * @main_lock: Synchronizes access to most of the fields of the socket,
> +	 * such as @active_rpcs, @dead_rpcs, @dead_frags, or @shutdown. A
> +	 * few fields have been split off under @recv_lock in order to reduce
> +	 * contention for this lock. This lock is used in place of sk->sk_lock
> +	 * because it's used differently (it's always used as a simple
> +	 * spin lock).  See "Homa Locking Strategy" in homa_impl.h
> +	 * for more on Homa's synchronization strategy.
> +	 */
> +	spinlock_t main_lock ____cacheline_aligned_in_smp;
> +
> +	/**
> +	 * @protect_count: counts the number of calls to homa_protect_rpcs
> +	 * for which there have not yet been calls to homa_unprotect_rpcs.
> +	 */
> +	atomic_t protect_count;
> +
> +	/**
> +	 * @flags: Additional state information: an OR'ed combination of
> +	 * various single-bit flags. See below for definitions. Must be
> +	 * manipulated with test_bit etc. because some of the manipulations
> +	 * occur without holding @main_lock.
> +	 */
> +	unsigned long flags;
> +
> +	/* Valid bit numbers for @flags:
> +	 * HOMA_SOCK_NOSPACE -     Nonzero means that a thread has found tx
> +	 *                         memory unavailable and memory has not become
> +	 *                         available since then. It is not safe to
> +	 *                         use this flag to decide whether to wake up
> +	 *                         waiting threads (there is a race between a
> +	 *                         thread wanting memory and one freeing it).
> +	 *                         Used instead of SOCK_NOSPACE in
> +	 *                         @sock.sk_socket->flags because sk_socket can
> +	 *                         become NULL while Homa is still using the
> +	 *                         socket.
> +	 */
> +#define HOMA_SOCK_NOSPACE        0
> +
> +	/**
> +	 * @active_rpcs: List of all existing RPCs related to this socket,
> +	 * including both client and server RPCs. This list isn't strictly
> +	 * needed, since RPCs are already in one of the hash tables below,
> +	 * but it's more efficient for homa_timer to have this list
> +	 * (so it doesn't have to scan large numbers of hash buckets).
> +	 * The list is sorted, with the oldest RPC first. Manipulate with
> +	 * RCU so timer can access without locking.
> +	 */
> +	struct list_head active_rpcs;
> +
> +	/**
> +	 * @dead_rpcs: Contains RPCs for which homa_rpc_end has been
> +	 * called, but which have not yet been reaped by homa_rpc_reap.
> +	 */
> +	struct list_head dead_rpcs;
> +
> +	/**
> +	 * @dead_frags: An estimate of the amount of memory tied up in
> +	 * RPCs that are dead but have not yet been reaped. The sum of
> +	 * rpc->msgout.num_frags + 1 for all of the dead RPCs (the 1 accounts
> +	 * for the RPC itself). Used to detect when the reaper is lagging
> +	 * behind. See "RPC Reaping Strategy" in homa_rpc_reap code for
> +	 * deetails.
> +	 */
> +	u64 dead_frags;
> +
> +	/**
> +	 * @recv_lock: Must be held when accessing @ready_rpcs or @interests.
> +	 * Separate from @main_lock to reduce contention. If both locks are
> +	 * needed, @main_lock must be acquired first.
> +	 */
> +	spinlock_t recv_lock ____cacheline_aligned_in_smp;
> +
> +	/**
> +	 * @ready_rpcs: List of all RPCs that are ready for attention from
> +	 * an application thread.
> +	 */
> +	struct list_head ready_rpcs;
> +
> +	/**
> +	 * @interests: List of threads that are currently waiting for
> +	 * incoming messages via homa_wait_shared.
> +	 */
> +	struct list_head interests;
> +
> +	/**
> +	 * @client_rpc_buckets: Hash table for fast lookup of client RPCs.
> +	 * Modifications are synchronized with bucket locks, not
> +	 * the socket lock.
> +	 */
> +	struct homa_rpc_bucket client_rpc_buckets[HOMA_CLIENT_RPC_BUCKETS];
> +
> +	/**
> +	 * @server_rpc_buckets: Hash table for fast lookup of server RPCs.
> +	 * Modifications are synchronized with bucket locks, not
> +	 * the socket lock.
> +	 */
> +	struct homa_rpc_bucket server_rpc_buckets[HOMA_SERVER_RPC_BUCKETS];
> +};
> +
> +/**
> + * struct homa_v6_sock - For IPv6, additional IPv6-specific information
> + * is present in the socket struct after Homa-specific information.
> + */
> +struct homa_v6_sock {
> +	/** @homa: All socket info except for IPv6-specific stuff. */
> +	struct homa_sock homa;
> +
> +	/** @inet6: Socket info specific to IPv6. */
> +	struct ipv6_pinfo inet6;
> +};
> +
> +int                homa_sock_bind(struct homa_net *hnet, struct homa_sock =
*hsk,
> +				  u16 port);
> +void               homa_sock_destroy(struct sock *sk);
> +void               homa_sock_destruct(struct sock *sk);
> +void               homa_socktab_fill_scan(struct homa_socktab_scan *scan);
> +struct homa_sock  *homa_sock_find(struct homa_net *hnet, u16 port);
> +int                homa_sock_init(struct homa_sock *hsk);
> +int                homa_sock_link(struct homa_sock *hsk, int port);
> +void               homa_sock_shutdown(struct homa_sock *hsk);
> +void               homa_sock_unlink(struct homa_sock *hsk);
> +int                homa_sock_wait_wmem(struct homa_sock *hsk, int nonblock=
ing);
> +void               homa_sock_write_space(struct sock *sk);
> +void               homa_socktab_destroy(struct homa_socktab *socktab,
> +					struct homa_net *hnet);
> +void               homa_socktab_end_scan(struct homa_socktab_scan *scan);
> +void               homa_socktab_init(struct homa_socktab *socktab);
> +struct homa_sock  *homa_socktab_next(struct homa_socktab_scan *scan);
> +struct homa_sock  *homa_socktab_start_scan(struct homa_socktab *socktab,
> +					   struct homa_socktab_scan *scan);
> +
> +/**
> + * homa_sock_lock() - Acquire the main_lock for a socket.
> + * @hsk:     Socket to lock.
> + */
> +static inline void homa_sock_lock(struct homa_sock *hsk)
> +	__acquires(hsk->main_lock)
> +{
> +	spin_lock_bh(&hsk->main_lock);
> +}
> +
> +/**
> + * homa_sock_recv_lock() - Acquire the recv_lock for a socket.
> + * @hsk:     Socket whose recv_lock should be acquired.
> + */
> +static inline void homa_sock_recv_lock(struct homa_sock *hsk)
> +	__acquires(hsk->recv_lock)
> +{
> +	spin_lock_bh(&hsk->recv_lock);
> +}
> +
> +/**
> + * homa_sock_unlock() - Release the main_lock for a socket.
> + * @hsk:   Socket to lock.
> + */
> +static inline void homa_sock_unlock(struct homa_sock *hsk)
> +	__releases(hsk->main_lock)
> +{
> +	spin_unlock_bh(&hsk->main_lock);
> +}
> +
> +/**
> + * homa_sock_recv_unlock() - Release the recv_lock for a socket.
> + * @hsk:   Socket whose recv_lock should be released.
> + */
> +static inline void homa_sock_recv_unlock(struct homa_sock *hsk)
> +	__releases(hsk->recv_lock)
> +{
> +	spin_unlock_bh(&hsk->recv_lock);
> +}
> +
> +/**
> + * homa_socktab_bucket() - Compute the bucket number in a homa_socktab
> + * that will contain a particular socket.
> + * @hnet:   Network namespace of the desired socket.
> + * @port:   Port number of the socket.
> + *
> + * Return:  The index of the bucket in which a socket matching @hnet and
> + *          @port will be found (if it exists).
> + */
> +static inline int homa_socktab_bucket(struct homa_net *hnet, u16 port)
> +{
> +	return hash_32((uintptr_t)hnet ^ port, HOMA_SOCKTAB_BUCKET_BITS);
> +}
> +
> +/**
> + * homa_client_rpc_bucket() - Find the bucket containing a given
> + * client RPC.
> + * @hsk:      Socket associated with the RPC.
> + * @id:       Id of the desired RPC.
> + *
> + * Return:    The bucket in which this RPC will appear, if the RPC exists.
> + */
> +static inline struct homa_rpc_bucket
> +		*homa_client_rpc_bucket(struct homa_sock *hsk, u64 id)
> +{
> +	/* We can use a really simple hash function here because RPC ids
> +	 * are allocated sequentially.
> +	 */
> +	return &hsk->client_rpc_buckets[(id >> 1) &
> +	       (HOMA_CLIENT_RPC_BUCKETS - 1)];
> +}
> +
> +/**
> + * homa_server_rpc_bucket() - Find the bucket containing a given
> + * server RPC.
> + * @hsk:         Socket associated with the RPC.
> + * @id:          Id of the desired RPC.
> + *
> + * Return:    The bucket in which this RPC will appear, if the RPC exists.
> + */
> +static inline struct homa_rpc_bucket
> +		*homa_server_rpc_bucket(struct homa_sock *hsk, u64 id)
> +{
> +	/* Each client allocates RPC ids sequentially, so they will
> +	 * naturally distribute themselves across the hash space.
> +	 * Thus we can use the id directly as hash.
> +	 */
> +	return &hsk->server_rpc_buckets[(id >> 1)
> +			& (HOMA_SERVER_RPC_BUCKETS - 1)];
> +}
> +
> +/**
> + * homa_bucket_lock() - Acquire the lock for an RPC hash table bucket.
> + * @bucket:    Bucket to lock.
> + * @id:        Id of the RPC on whose behalf the bucket is being locked.
> + *             Used only for metrics.
> + */
> +static inline void homa_bucket_lock(struct homa_rpc_bucket *bucket, u64 id)
> +	__acquires(bucket->lock)
> +{
> +	spin_lock_bh(&bucket->lock);
> +}
> +
> +/**
> + * homa_bucket_unlock() - Release the lock for an RPC hash table bucket.
> + * @bucket:   Bucket to unlock.
> + * @id:       ID of the RPC that was using the lock.
> + */
> +static inline void homa_bucket_unlock(struct homa_rpc_bucket *bucket, u64 =
id)
> +	__releases(bucket->lock)
> +{
> +	spin_unlock_bh(&bucket->lock);
> +}
> +
> +static inline struct homa_sock *homa_sk(const struct sock *sk)
> +{
> +	return (struct homa_sock *)sk;
> +}
> +
> +/**
> + * homa_sock_wmem_avl() - Returns true if the socket is within its limit
> + * for output memory usage. False means that no new messages should be sent
> + * until memory is freed.
> + * @hsk:   Socket of interest.
> + * Return: See above.
> + */
> +static inline bool homa_sock_wmem_avl(struct homa_sock *hsk)
> +{
> +	return refcount_read(&hsk->sock.sk_wmem_alloc) < hsk->sock.sk_sndbuf;
> +}
> +
> +/**
> + * homa_sock_kzalloc() - Allocate zeroed memory with GFP_ATOMIC, charging =
it
> + * to the memory cgroup of a socket (if the socket has one).
> + * @hsk:   Socket whose memory cgroup should be charged.
> + * @size:  Number of bytes to allocate.
> + * Return: The new memory, or NULL if it couldn't be allocated.
> + */
> +static inline void *homa_sock_kzalloc(struct homa_sock *hsk, size_t size)
> +{
> +	struct mem_cgroup *memcg, *old;
> +	void *result;
> +
> +	memcg =3D mem_cgroup_from_sk(&hsk->sock);
> +	if (!memcg)
> +		return kzalloc(size, GFP_ATOMIC);
> +
> +	/* Callers may run in softirq context, where current is unrelated
> +	 * to @hsk, so the memcg must be specified explicitly.
> +	 */
> +	old =3D set_active_memcg(memcg);
> +	result =3D kzalloc(size, GFP_ATOMIC | __GFP_ACCOUNT);
> +	set_active_memcg(old);
> +	return result;
> +}
> +
> +/**
> + * homa_sock_set_msg() - Record information about the most recent error
> + * on a socket, for retrieval by applications via HOMAIOCINFO.
> + * @hsk:     Socket on which the error occurred.
> + * @msg:     Human-readable description of the error. Must be a static
> + *           string.
> + */
> +static inline void homa_sock_set_msg(struct homa_sock *hsk, char *msg)
> +{
> +	WRITE_ONCE(hsk->error_msg, msg);
> +}
> +
> +#endif /* _HOMA_SOCK_H */

[Severity: Medium]
net: homa: embedded RPC buckets force costly order-4 slab allocations

Consequence and blast radius: Every Homa socket allocation requires a physica=
lly contiguous order-4 (64 KiB) slab page on 64-bit production builds (and or=
der-6 / 256 KiB under CONFIG_LOCKDEP or CONFIG_DEBUG_SPINLOCK), exceeding PAG=
E_ALLOC_COSTLY_ORDER (3), wasting roughly 30 KiB (~47%) of internal slab memo=
ry per socket, and causing compaction/reclaim latency stalls or -ENOMEM failu=
res on socket() under memory fragmentation. Actor, privilege, and threat-mode=
l boundary: Reachable by any unprivileged local user calling socket(AF_INET/A=
F_INET6, SOCK_DGRAM, IPPROTO_HOMA), though bounded by memcg accounting (SLAB_=
ACCOUNT) and file descriptor limits so this is a regular resource/allocation =
defect rather than a security vulnerability. Likelihood and preconditions: Tr=
iggered deterministically on every Homa socket creation, with fragmentation-i=
nduced stalls or allocation failures occurring under normal long-running memo=
ry pressure, verified unchanged through the final series commit 30d783bb30585=
0743675846e52c4d25bdbd7eef0.

1. struct homa_sock (net/homa/homa_sock.h:354-361) embeds client_rpc_buckets[=
1024] and server_rpc_buckets[1024] directly by value (2048 * 16 bytes =3D 32,=
768 bytes alone on 64-bit production builds). Together with struct inet_sock,=
 Homa fields, cacheline alignment padding, and struct ipv6_pinfo in struct ho=
ma_v6_sock, the object size exceeds 32 KiB (~34 KiB).
2. homa_prot.obj_size =3D sizeof(struct homa_sock) and homav6_prot.obj_size =
=3D sizeof(struct homa_v6_sock) are passed to proto_register() (net/homa/homa=
_plumbing.c:96, 112, 220, 227), which calls kmem_cache_create() with prot->ob=
j_size (net/core/sock.c:4368). Because size > 32 KiB exceeds slub_max_order (=
default PAGE_ALLOC_COSTLY_ORDER =3D 3), calculate_order() in mm/slub.c:7799-7=
812 falls back to get_order(size) =3D 4 (64 KiB contiguous allocation per sin=
gle socket, or order-6 under CONFIG_LOCKDEP).
3. homa_sock_init() (net/homa/homa_sock.c:219-232) also initializes all 2048 =
spinlocks on every socket creation even for client-only sockets that never us=
e server_rpc_buckets. Allocating the bucket tables separately with kvcalloc()=
 (and lazily allocating server_rpc_buckets on bind/SO_HOMA_SERVER) keeps stru=
ct homa_sock well below one page.

--=20
Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patchset/=
20261215214635.67984-1-ouster%40cs.stanford.edu
