Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197623;
	b=BnYdBQ+oTFDWSV/EuWVMLY14LaEiFV/V75/OgO2v7H7Md8zcVpp3WDK1XcYHx9oeqnaA
	 kgzcxmcW9X764DHl4UwcbA5bWPdq3BxyGEZJVvfByDN/6RCC91TeTE3Ok12t2nH5Byi/n
	 9L5GrAO9H1rTKY50IwsaLoUMM6ZzYJattx7jMfnO1Ix2gIx+UHcqTqsmx7qojpQ1msH9k
	 OpEtJrbW/D5a4JpfDeP+m005A6b0XIlI9O5EA/2YcqLXvpqBzVPsiZWaIsar2XZ6QJsrq
	 GOVC3iYgISu5a2u2zyxRVmzl3QTApcS9ZWB1zbxWbc1kczGuIwlcH7CqgxsymI/6j4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197623;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yv7bU4CbWDLM/rPECPhnfFOI1Gts0MHgTNm3/iZ2Jdk=;
	b=E1EjeTnXFvasYKd5RyEPd02GECcQGN59L82RFK8oGbHKRWBuSg35KCIHbHKuos70frNY
	 /uKIIGIbI6YtyvdZN0Eo7+U8qgf2Aqrpww3oS7XRu2Wj6oYYDxuCgAvRwO26c8/JjObxu
	 8QHZVrQyZ5KjWImIO2VAIXF1RBdyUyRYuJKe9wU/2AxI+TkjD6DFKh9DyqCnUIU5Z6tGQ
	 l+fE3UM2m9R7fMtDPPcFmsFcoOOpWcNEq35RuK5Xolc8tPEs6ohYa/rptQ9yO3ZsUVaJC
	 a83+qoeQG8FXANbZEEJnE2iTs/ZrNSILU5CvJR2talE6X/HdL/cRUQtCLuig9XN8eXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoannJ9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD05A606A324
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 11:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoannJ9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F1B1F000D9;
	Fri, 25 Dec 2026 11:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798197623;
	bh=yv7bU4CbWDLM/rPECPhnfFOI1Gts0MHgTNm3/iZ2Jdk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BoannJ9dMNtizpeF1EGOc1ShVsJsUlCTuqcxEHMf31NGOQxKWfI58jBYBgZwv5ZUF
	 tSY5MhH1KVP9/UV7CScHFHNw64AEGNAaPqQOt8zkQsKB/Vq6RfsoIxdNiYQNKeY7ug
	 /pgq+hft9QrS2CBAZOgiMO2cFit4WcC/jQ6USytAeNK7dMfQyAv3tfHXsHmkh4axbB
	 uKBHJjWDFrQLX/SZrpW9TA0iRKWh2pAQJKR9SGNNqMS5Tisj7oGxOwfXtjOZjKbsLh
	 podqq5XG1ikfMSm1TWv6w3vcj+fbmjDWhgH5rZKkgHOo98NRR6LN2IFZCgvQxBmsfd
	 6+ku3bM3CHsBQ==
Subject: Re: [PATCH net] mctp: bound incomplete reassembly memory per socket
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org
Date: Fri, 25 Dec 2026 11:20:22 +0000
Message-ID: <179819762237.179043.6060627099770873825@kernel.org>
In-Reply-To: <20261223051740.632451-1-shawnq1@163.com>
References: <20261223051740.632451-1-shawnq1@163.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 11 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 2 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Undisclosed functional regression: the new cap in
  mctp_reasm_mem_charge() (net/mctp/route.c) applies to a single in-…
- [High] When a continuation or EOM fragment fails the new budget check
  in mctp_frag_queue() (net/mctp/route.c:458), only that fragment is…
- [High] The patch puts every reassembly on a socket under one shared
  budget, but reassembly state on manually allocated tags…
- [Medium] mctp_test_route_input_sk_reasm_rcvbuf() in
  net/mctp/test/route-test.c never sets an initial sk_rcvbuf.
- [Medium] mctp: disjoint reasm_mem and sk_rmem_alloc allow 2x sk_rcvbuf
  per socket
- [Low] mctp_test_route_input_sk_reasm_rcvbuf() says it verifies that
  'Incomplete reassembly must stay within the socket receive-buffer…
- [Low] The loop in mctp_test_route_input_sk_reasm_rcvbuf() is commented
  'One incomplete SOM for each valid source EID and tag', but it starts…
- [Low] mctp_test_route_input_sk_reasm_rcvbuf() can pass when the
  implementation undercharges retained reassemblies.
- [Low] Fatal KUNIT_ASSERT_* failures in
  mctp_test_route_input_sk_reasm_rcvbuf() (net/mctp/test/route-test.c)…
- [Low] mctp_test_route_input_sk_reasm_rcvbuf() sums key->reasm_mem under
  keys_lock, drops the lock, and then compares the sum with a later…
- [Low] mctp_test_route_input_sk_reasm_rcvbuf() reads key->reasm_head,
  key->reasm_head->truesize and key->reasm_mem while holding only the…

--

mctp: bound incomplete reassembly memory per socket

This patch charges each MCTP reassembly key and its skb truesize to a new
per-socket counter capped by sk_rcvbuf. Fragments that would exceed the cap
are dropped with -ENOBUFS, and the charge is released when the reassembly key
is cleared. A KUnit test for the limit is added to the mctp-route suite.

> diff --git a/net/mctp/route.c b/net/mctp/route.c
> index c86fb68396e2a..4261331494884 100644
> --- a/net/mctp/route.c
> +++ b/net/mctp/route.c

[ ... ]

> @@ -384,10 +385,44 @@ static void mctp_skb_set_flow(struct sk_buff *skb, struct mctp_sk_key *key) {}
>  static void mctp_flow_prepare_output(struct sk_buff *skb, struct mctp_dev *dev) {}
>  #endif
>  
> +static bool mctp_reasm_mem_charge(struct mctp_sk_key *key, unsigned long size)
> +{
> +	struct mctp_sock *msk = container_of(key->sk, struct mctp_sock, sk);
> +	long limit = READ_ONCE(key->sk->sk_rcvbuf);
> +	long old = atomic_long_read(&msk->reasm_mem);
> +	long prev;
> +
> +	if (limit <= 0 || size > limit)
> +		return false;
> +
> +	for (;;) {
> +		if (old > limit - size)
> +			return false;

[Severity: Medium]
Does this actually keep a socket within its configured receive buffer?

mctp_reasm_mem_charge() (net/mctp/route.c) compares only msk->reasm_mem
with sk_rcvbuf, while __sock_queue_rcv_skb() compares only
sk->sk_rmem_alloc with the same sk_rcvbuf. Neither check sees the
other's usage, so a socket whose reader has stalled can hold about one
sk_rcvbuf of queued messages plus another full sk_rcvbuf of incomplete
reassemblies, or roughly twice the configured limit.

The total is still bounded, but the commit message gives sk_rcvbuf as
the cap. The reassembly part is also not included in sk_rmem_alloc, so
it doesn't show up in SO_MEMINFO or other standard socket memory
reporting.

This also means there is no backpressure from a full receive queue.
mctp_frag_queue() keeps accepting fragments when sk_rmem_alloc is
already at sk_rcvbuf, and unless the reader drains the queue in the
meantime, the whole message is then dropped by sock_queue_rcv_skb() when
the EOM arrives. The updated mctp_test_route_input_sk_fail_frag() relies
on this: it sets sk_rmem_alloc to sk_rcvbuf, and the final fragment is
still charged and linked before delivery fails.

Should the charge take sk_rmem_alloc into account as well, or should
reassembly memory be charged to sk_rmem_alloc directly? Simply adding
the two together would further reduce the largest message that can be
reassembled while other data is queued, so that would need some care.

If separate budgets are intended, could the commit message and the
reasm_mem comment in struct mctp_sock say that the combined limit is
about 2 * sk_rcvbuf?

[Severity: High]
Does this check in mctp_reasm_mem_charge() (net/mctp/route.c) also limit the
size of a single valid message on an otherwise idle socket?

The commit message figures give 832 bytes of truesize per small skb. With the
default sk_rcvbuf of 212,992 bytes, that allows about 255 fragments. On a
base-MTU link with 64 payload bytes per packet, this is roughly 16 KB of
payload before mctp_frag_queue() returns -ENOBUFS.

Previously, mctp_frag_queue() only applied the message length limit:

static const unsigned int mctp_message_maxlen = 64 * 1024;

and __sock_queue_rcv_skb() only tests the memory already queued:

	if (atomic_read(&sk->sk_rmem_alloc) >= READ_ONCE(sk->sk_rcvbuf)) {

so a 64 KB message (about 1,024 fragments, or roughly 850 KB of truesize) was
accepted on an idle socket.

mctp-serial fixes its MTU at 68, so small fragments can't be avoided there.

For mctp-usb, mctp_usblib_rx_complete() delivers packets as skb_clone()s which
each carry the full buffer truesize. Would the same buffer then be charged
once per packet, lowering the limit further?

The new drop path also doesn't call sk_drops_inc(), so the receiver gets no
indication of the loss.

Could one message always be allowed to progress up to mctp_message_maxlen, or
could this use the same "already over limit" test as socket queueing? If the
new limit is intended, could the commit message say that the maximum
receivable message size now depends on SO_RCVBUF, fragment size and driver
buffer truesize?

[Severity: High]
Can one stalled reassembly on a manually allocated tag now block fragmented
receive for the whole socket?

All keys on a socket draw from msk->reasm_mem, with no per-key share and no
eviction. Keys created through SIOCMCTPALLOCTAG are skipped by the expiry
timer in net/mctp/af_mctp.c:

mctp_sk_expire_keys() {
	...
		if (key->manual_alloc)
			continue;
	...
}

If a peer, or a sender spoofing its EID, sends a SOM on such a tag followed by
about 254 one-byte continuation fragments and no EOM, the default sk_rcvbuf
budget is used up while the payload stays far below mctp_message_maxlen.

Other fragmented messages for that socket, from any peer or tag, would then
fail with -ENOBUFS in mctp_frag_queue(). The charge stays until a new SOM or a
completing EOM is accepted on that tag, the tag is dropped, or the socket is
closed.

Before this patch, a stalled reassembly on a manual tag did not affect other
peers or tags.

A shorter variant seems possible on ordinary bound sockets, where about 223
incomplete SOMs with varied source EIDs or tags would hold the budget for the
6 second key lifetime, and this can be repeated.

Should partial reassemblies on manual keys have a timeout, or should stalled
reassemblies be evicted when the budget runs out?

> +		prev = atomic_long_cmpxchg(&msk->reasm_mem, old, old + size);
> +		if (prev == old)
> +			break;
> +		old = prev;
> +	}
> +
> +	key->reasm_mem += size;
> +	return true;
> +}

[ ... ]

> @@ -415,6 +455,10 @@ static int mctp_frag_queue(struct mctp_sk_key *key, struct sk_buff *skb)
>  
>  	if (key->reasm_head->len + skb->len > mctp_message_maxlen)
>  		goto err_free;
> +	if (!mctp_reasm_mem_charge(key, skb->truesize)) {
> +		rc = -ENOBUFS;
> +		goto err_free;
> +	}

[Severity: High]
What happens to the rest of the reassembly when a continuation or EOM fragment
fails this charge in mctp_frag_queue() (net/mctp/route.c)?

The err_free path only frees the incoming skb. The caller then skips
__mctp_key_done_in():

mctp_dst_input() {
	...
		if (rc)
			goto out_unlock;
	...
}

so reasm_head, its frag_list, last_seq and the full reasm_mem charge all stay
on a key that is still valid. This also applies when the rejected fragment is
the EOM that would have released the charge.

The dead message then holds the shared budget, blocking other fragmented
messages on the socket until the 6 second key expiry. On a manual_alloc key it
isn't expired at all. The next fragmented message on the same tag is dropped
with -EEXIST because reasm_head is still set.

Can this also deliver a message with missing data? MCTP_HDR_SEQ_MASK is only
two bits wide, so if fragment N is dropped here:

  fragment N       charge fails, last_seq is unchanged
  N+1 to N+3       this_seq != exp_seq, dropped with -EINVAL
                   another message completes or expires, freeing budget
  fragment N+4     this_seq == exp_seq, charge succeeds, linked after N-1
  in-sequence EOM  message is queued to the socket without an error

The sequence wrap for fragments lost on the wire existed before this patch,
but this adds a local, load-dependent drop that leads into it.

Should this failure discard and uncharge the whole reassembly, for example via
__mctp_key_done_in()?

[ ... ]

> diff --git a/net/mctp/test/route-test.c b/net/mctp/test/route-test.c
> index 4a08c2a97eb3d..7ccabf653e876 100644
> --- a/net/mctp/test/route-test.c
> +++ b/net/mctp/test/route-test.c

[ ... ]

> @@ -808,6 +811,100 @@ static void mctp_test_route_input_sk_fail_frag(struct kunit *test)
>  	__mctp_route_test_fini(test, dev, &dst, sock);
>  }
>  
> +/* Incomplete reassembly must stay within the socket receive-buffer budget. */
> +static void mctp_test_route_input_sk_reasm_rcvbuf(struct kunit *test)
> +{

[ ... ]

> +	/* One incomplete SOM for each valid source EID and tag. */
> +	for (src = 1; src < MCTP_ADDR_ANY; src++) {

[Severity: Low]
This isn't a runtime problem, but is the comment in
mctp_test_route_input_sk_reasm_rcvbuf() (net/mctp/test/route-test.c) accurate?
The loop starts at EID 1, while include/net/mctp.h has:

mctp_address_unicast() {
	return eid >= 8 && eid < 255;
}

mctp_pkttype_receive() drops packets whose source is neither unicast nor null,
so sources 1 to 7 can't arrive from a device. The test only reaches them by
calling mctp_dst_input() directly.

The 254 * 8 bound and the completion packet, which uses source EID 1, rely on
the same range. Should these start at 8?

> +		for (tag = 0; tag <= MCTP_HDR_TAG_MASK; tag++) {
> +			struct mctp_hdr hdr = RX_HDR(1, src, 8,
> +						     FL_S | FL_TO | tag);
> +			struct sk_buff *skb;
> +
> +			skb = mctp_test_create_skb(&hdr, 1);
> +			KUNIT_ASSERT_NOT_ERR_OR_NULL(test, skb);

[Severity: Low]
If this assertion, or one of the later KUNIT_ASSERT_* checks in
mctp_test_route_input_sk_reasm_rcvbuf() (net/mctp/test/route-test.c), fails,
does the test leak the bound socket, the mctp_dst device reference and the
registered test network device?

A fatal assertion ends the test thread, and the only calls to sock_release(),
mctp_dst_release() and mctp_test_destroy_dev() are at the end of the function.
Neither this test nor __mctp_route_test_init() registers KUnit cleanup
actions.

The leaked socket would stay bound to EID 8, type 0 in init_net, so later
tests using the same fixture could fail in kernel_bind() with -EADDRINUSE.

Other tests in this file share this weakness, but could the new one use
kunit_add_action_or_reset(), as is done elsewhere in the file for device
cleanup?

> +			mctp_test_skb_set_dev(skb, dev);
> +
> +			rc = mctp_dst_input(&dst, skb);
> +			if (rc == -ENOBUFS) {
> +				nr_dropped++;
> +				continue;
> +			}
> +			KUNIT_ASSERT_EQ(test, rc, 0);
> +		}
> +	}
> +
> +	spin_lock_irqsave(&mns->keys_lock, flags);
> +	hlist_for_each_entry(key, &mns->keys, hlist) {
> +		if (key->sk != sock->sk || !key->reasm_head)
> +			continue;
> +		nr_keys++;
> +		bytes += key->reasm_head->truesize;
> +		charged += key->reasm_mem;

[Severity: Low]
Should this loop in mctp_test_route_input_sk_reasm_rcvbuf()
(net/mctp/test/route-test.c) take key->lock before reading key->reasm_head,
its truesize and key->reasm_mem?

The struct mctp_sk_key documentation in include/net/mctp.h says the reasm data
is protected by the individual key->lock. mctp_lookup_key() drops keys_lock
while keeping key->lock held, so keys_lock alone doesn't exclude a concurrent
receive from changing or releasing the reassembly.

The test sends no concurrent input itself. However, its socket is bound in
init_net with MCTP_NET_ANY, so a continuation fragment arriving on another
MCTP device with a local route for EID 8 could match it during this walk.

> +	}
> +	spin_unlock_irqrestore(&mns->keys_lock, flags);
> +
> +	kunit_info(test, "%u incomplete messages retain %lu bytes; %u rejected",
> +		   nr_keys, bytes, nr_dropped);
> +	KUNIT_EXPECT_GT(test, nr_keys, 0U);
> +	KUNIT_EXPECT_LT(test, nr_keys, (unsigned int)(254 * 8));
> +	KUNIT_EXPECT_GT(test, nr_dropped, 0U);

[Severity: Medium]
Will these expectations in mctp_test_route_input_sk_reasm_rcvbuf()
(net/mctp/test/route-test.c) fail when net.core.rmem_default has been raised?

The test doesn't set sk_rcvbuf before the fill loop, so the socket inherits
the writable sysctl through sock_init_data_uid():

	sk->sk_rcvbuf		=	READ_ONCE(sysctl_rmem_default);

The 2,032 first fragments charge about 1.9 MB in total on the reported
configuration. With a default of 4 MB, for example, every fragment fits, so
nr_keys equals 254 * 8 and nr_dropped is 0 even though the accounting is
correct.

Could the test set an explicit sk_rcvbuf before the loop?

> +	KUNIT_EXPECT_LE(test, charged, (unsigned long)sock->sk->sk_rcvbuf);
> +	KUNIT_EXPECT_EQ(test, charged,
> +			(unsigned long)atomic_long_read(&msk->reasm_mem));

[Severity: Low]
Can these checks in mctp_test_route_input_sk_reasm_rcvbuf()
(net/mctp/test/route-test.c) detect an undercharge?

key->reasm_mem and msk->reasm_mem are both updated from the same size argument
in mctp_reasm_mem_charge(), so they agree even if that size is wrong. The
independently measured value in bytes is only printed by kunit_info().

For example, if sizeof(*key) were dropped from the first-fragment charge, 256
keys would be admitted instead of 223 and all of the checks would still pass.

Would it make sense to also check that charged equals
bytes + nr_keys * sizeof(*key)?

[Severity: Low]
Could the msk->key_expiry timer make this comparison in
mctp_test_route_input_sk_reasm_rcvbuf() (net/mctp/test/route-test.c) fail
spuriously?

The sum in charged is taken under keys_lock, but msk->reasm_mem is read after
the lock is dropped. If 6 seconds or more have passed since the first SOM, for
example on a heavily loaded debug or emulated kernel, this can happen in
between:

mctp_sk_expire_keys()
  __mctp_key_remove()
    mctp_key_reasm_uncharge()

The EOM step further down also assumes that the oldest key (EID 1, tag 0) is
still present. If it has expired, mctp_dst_input() returns -ENOENT and
KUNIT_ASSERT_EQ(test, rc, 0) fires.

Could msk->reasm_mem be read inside the locked section, and the timer held off
or the key's expiry extended for the EOM step?

> +	KUNIT_EXPECT_EQ(test, atomic_read(&sock->sk->sk_rmem_alloc), 0);
> +
> +	/* A complete message releases its reassembly charge. */
> +	{
> +		struct mctp_hdr hdr = RX_HDR(1, 1, 8,
> +					     FL_E | FL_TO |
> +					     (1 << MCTP_HDR_SEQ_SHIFT));
> +		struct sk_buff *skb;
> +
> +		lock_sock(sock->sk);
> +		WRITE_ONCE(sock->sk->sk_rcvbuf,
> +			   2 * READ_ONCE(sock->sk->sk_rcvbuf));
> +		release_sock(sock->sk);

[Severity: Low]
Is the continuation-fragment charge in mctp_frag_queue() (net/mctp/route.c)
ever tested at the limit?

The fill loop in mctp_test_route_input_sk_reasm_rcvbuf() sends only SOM
packets with distinct source and tag values, so every -ENOBUFS comes from the
first-fragment charge. The only continuation sent is the EOM below, and
sk_rcvbuf is doubled here just before it, so that charge can't be rejected.

If this check were removed from mctp_frag_queue():

	if (!mctp_reasm_mem_charge(key, skb->truesize)) {
		rc = -ENOBUFS;
		goto err_free;
	}

the new tests would still pass, including the reasm_mem check added to
mctp_test_route_input_sk_reasm().

Could a case be added that sends one SOM followed by middle fragments until
-ENOBUFS is returned?

> +
> +		skb = mctp_test_create_skb(&hdr, 1);
> +		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, skb);
> +		mctp_test_skb_set_dev(skb, dev);
> +
> +		rc = mctp_dst_input(&dst, skb);
> +		KUNIT_ASSERT_EQ(test, rc, 0);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223051740.632451-1-shawnq1%40163.com
