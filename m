Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543644;
	b=y9WzL8z6BUUemS4rteSxgin1pDGwuvQsCHV/Zafl6mCSKI1qHoNuzY0pcQtkb3/DrxIj
	 fBmWaDNeU8IIYvZ+ViOglLZs1nVguOtf0ERszcibC6XGfSf7qBFqMKPJhu6gt9h4Hq4h7
	 doWLFfyz5FEnu7cCXTe/9MFpgNcksCxSI8Nna64jAm2yYduLBmpTnVkDs86rDkd0woCzp
	 rbp+Q5j4JAZRsgNVHmC90wD+GgxaoVj4vo8t3tccAtkatnlI5vk3mQTNW9hT5eX0OLGJg
	 D9uFqRjTXijSMiU/HY2jI4o1KwUsqCBJLeVr31d4lAoN77ZFYRLhcGMHqXwzin4ymmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543644;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vgwpg5N3QamJC2TZ6xHvO/8VbvzRnOQADQsiPNz0wdg=;
	b=NFubyCWcsEUVEASLhENgCspNH6yw2OD91hjhySVlE/T1qyyS6wi55tCeVQsZDbv/5ypJ
	 oL81GdWhlQUNOi+3LIXULCR2Ph82hqche+e9pNBpwwoXI+wQAiOCwQqjg/+gujAwfj26y
	 Pv7JVZ+M7xLHN9015PpqLaKn1gzCBABv/0a/ZPcmzr5c/QodVYMzjxlgImZsaCJnixBNS
	 sPsW0G6qWC7uu7WlBcOqZFfjxNG279JHjRPcQAOa3eqjtx9ga3dDmc9rNCDoy5rS7HIQU
	 T2zHsLCW4K6DsRhw2UGDo+/ko/G4xuB8s35iuIEHe0YKvNPP+Uh+sdzTia0794D+bzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ostpD6QR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCBA606A31D;
	Thu, 17 Dec 2026 21:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ostpD6QR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991731F000D9;
	Thu, 17 Dec 2026 21:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543644;
	bh=vgwpg5N3QamJC2TZ6xHvO/8VbvzRnOQADQsiPNz0wdg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ostpD6QRBBMWAp1C1s3JGiKl4bvhBwA6r+QWF/Msgd9rxZO+av8VEhNt33gnsV0BC
	 E7qLB+3S1P/0H1IfWIUirUpcdz5j0ntIwoNuRLdj3azCb5FLVcW6+hjYwhabU8id4H
	 4zgh4ZG5Ey0pw/PqjcaFuQTDoZiFPM9fPq/u0WhI6WRBOazA0gocqftuqKsZK1ZkWW
	 OBgD0Q7EvR24rJToTV3GtMySmfzFA6IzpNT7HIhCfu4yquVXw8uxkTW2nABJGKFucx
	 NMCz/D+FPU6ne0EZRpa5SK5LR3U+N17gJVo2cQDbCEYxJOmPJNZiVPE022GC+5jzgd
	 Olbv5O90KG9FQ==
Subject: Re: [PATCH net-next v3 1/2] net: kcm: account retained message memory
From: netdev-bot+sashiko@kernel.org
To: zihanx@nebusec.ai
Cc: netdev@vger.kernel.org, linux-doc@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 kuniyu@google.com, rjethwani@purestorage.com, brauner@kernel.org,
 runyu.xiao@seu.edu.cn, leitao@debian.org, jiayuan.chen@shopee.com,
 zirajs7@gmail.com, tom@herbertland.com, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, vega@nebusec.ai,
 kuba@kernel.org
Date: Thu, 17 Dec 2026 21:40:43 +0000
Message-ID: <179754364317.3147.17659239976190102817@kernel.org>
In-Reply-To: <554bbafac5b3828dbff07e512a24fdb52f30a1c4.1796951967.git.zihanx@nebusec.ai>
References: <554bbafac5b3828dbff07e512a24fdb52f30a1c4.1796951967.git.zihanx@nebusec.ai>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 4 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] When a new message's head skb cannot be charged, kcm_sendmsg()
  goes to sleep without calling kcm_push() first, so messages queued…
- [High] In kcm_wait_memory() (net/kcm/kcmsock.c:975-980), `err =
  -sock_error(sk);` negates a value that is already negative.
- [High] kcm_skb_has_folio() (net/kcm/kcmsock.c:57-75) takes quadratic
  time in the number of frag_list skbs.
- [High] net: kcm: double-charging same-folio fragments in kcm_sendmsg()
- [Medium] On the non-splice path, kcm_sendmsg() charges the whole pfrag
  allocation for the first chunk on a page: padding + copy ==…
- [Medium] Splicing data from a large folio into KCM (splice()/sendfile()
  with MSG_SPLICE_PAGES) charges the whole folio for the first page…
- [Medium] net: kcm: commit message omits user-visible EMSGSIZE and
  sndbuf changes
- [Low] The new charging helpers call sk_wmem_schedule(), sk_mem_charge()
  and sk_mem_uncharge(), but kcm_proto (net/kcm/kcmsock.c:1993-1997)…
- [Low] The commit message for "net: kcm: account retained message
  memory" does not describe the bug or its impact, and it leaves out…

--

net: kcm: account retained message memory

This patch charges skb metadata and page backing for KCM messages under
construction against sk_wmem_queued, bounded by the sndbuf captured when
the message starts, and uncharges on send, error and release paths. It
also replaces skb_splice_from_iter() with a page-at-a-time
kcm_splice_from_iter(), and sk_stream_wait_memory() with a private
kcm_wait_memory().

Link: https://bugtracker.nebusec.ai/f/12034

> Charge retained page backing and skb metadata while constructing KCM
> messages, and release the charge on send and error paths.

[Severity: Low]
Could the commit message describe the bug being fixed and its impact?

Before this patch, a continued seq_skb in kcm_sendmsg() jumped straight
to start. The copy loop only checked sk_page_frag_refill() and
sk_wmem_schedule(), and sk_wmem_schedule() is a no-op for KCM. An
unprivileged user could therefore build an unbounded, unaccounted
message.

The patch also makes several changes that the message does not mention:

  - skb_splice_from_iter() is replaced with kcm_splice_from_iter()
  - splice now honours sysctl_max_skb_frags
  - kcm_wait_memory() is added as a private variant of
    sk_stream_wait_memory(), with new EMSGSIZE exits and different backoff
  - uncharge handling changes in kcm_write_msgs() and kcm_release()

The follow-up patch "net: kcm: document transmit memory budget" documents
the new EMSGSIZE semantics. The DoS impact and the helper replacements are
still undescribed, which makes it harder for stable backporters to judge
the risk.

> diff --git a/net/kcm/kcmsock.c b/net/kcm/kcmsock.c
> index ca789812124e8..bbb5fdf4a15db 100644
> --- a/net/kcm/kcmsock.c
> +++ b/net/kcm/kcmsock.c

[ ... ]

> @@ -50,6 +53,195 @@ static inline struct kcm_tx_msg *kcm_tx_msg(struct sk_buff *skb)
>  	return (struct kcm_tx_msg *)skb->cb;
>  }
>  
> +/* Return true when @head already retains a fragment from @folio. */
> +static bool kcm_skb_has_folio(const struct sk_buff *head,
> +			      const struct folio *folio)
> +{
> +	const struct sk_buff *skb, *frag;
> +	int i;
> +
> +	for (skb = head; skb; skb = skb->next) {
> +		for (i = 0; i < skb_shinfo(skb)->nr_frags; i++)
> +			if (page_folio(skb_frag_page(&skb_shinfo(skb)->frags[i])) ==
> +			    folio)
> +				return true;
> +
> +		skb_walk_frags(skb, frag)
> +			if (kcm_skb_has_folio(frag, folio))
> +				return true;
> +	}
> +
> +	return false;
> +}

[Severity: High]
Is this walk quadratic in the number of frag_list skbs?

kcm_alloc_frag_skb() chains frag skbs as head->frag_list -> F1 -> F2 ...
through ->next. When this is called on head, skb_walk_frags(head) visits
each Fj and recurses into kcm_skb_has_folio(Fj). The outer loop of that
call then walks Fj, Fj+1, ... Fk again through skb->next.

A miss therefore costs k(k+1)/2 skb visits. Each visit scans up to
MAX_SKB_FRAGS (or sysctl_max_skb_frags) frags with page_folio().

The walk runs on every non-coalescing append, from
kcm_page_backing_charge() in the splice path and from
kcm_pfrag_backing_charge() in the copy path. It holds lock_sock() and
kcm->tx_mutex and never calls cond_resched().

On the splice path userspace can make k large cheaply. 1-byte,
non-adjacent segments from a folio already in the message cost 1 byte
each, plus about one skb truesize per 17 frags. After that, each segment
from a new folio forces a full miss walk.

With the default wmem_max this is milliseconds per miss. With a tuned
wmem_max of 16MB or more, k can reach tens of thousands. Can this cause
soft lockups or RCU stalls on non-preemptible kernels? kcm_create() has no
capability check, so an unprivileged user can trigger it.

> +
> +static size_t kcm_page_backing_charge(const struct sk_buff *head,
> +				      struct page *page, size_t len)
> +{
> +	struct folio *folio = page_folio(page);
> +
> +	if (kcm_skb_has_folio(head, folio))
> +		return 0;
> +
> +	/* A page reference pins the entire folio, regardless of @len. */
> +	return folio_size(folio) - len;
> +}

[Severity: Medium]
What happens when splice() or sendfile() gives KCM a subpage of a large
folio? kcm_splice_from_iter() computes:

	charge = kcm_page_backing_charge(head, page, part);
	charge += part;

That charge equals folio_size(folio). The function then fails hard:

	if (txm->wmem_charge > txm->sndbuf ||
	    charge > txm->sndbuf - txm->wmem_charge) {
		err = -EMSGSIZE;
		goto revert;
	}

filemap_splice_read() hands out subpages of page cache folios (XFS, ext4
with large folios, tmpfs huge=always). vmsplice of anonymous THP behaves
the same way.

With a 2MB folio the charge is larger than any sndbuf an unprivileged
user can set (2 * wmem_max, about 425984 by default). Every splice into
AF_KCM from such data would then fail with EMSGSIZE:

  sendfile(kcm_fd, file_fd)
    splice_to_socket()
      kcm_sendmsg(MSG_SPLICE_PAGES)
        kcm_splice_from_iter()

Folios of 64KB to 512KB also sharply limit each message. The dedup only
applies within one message, so every message pays for the whole folio
again.

The follow-up patch "net: kcm: document transmit memory budget" mentions
conservative backing charges in general. It does not say that splice from
large-folio files becomes impossible. Is that intended?

[ ... ]

> +static bool kcm_wmem_charge(struct sock *sk, struct kcm_tx_msg *txm,
> +			    size_t charge)
> +{
> +	int space = sk_stream_wspace(sk);
> +
> +	if (txm->wmem_charge < 0 || charge > INT_MAX ||
> +	    charge > INT_MAX - txm->wmem_charge ||
> +	    space < 0 || charge > (size_t)space ||
> +	    txm->wmem_charge > txm->sndbuf ||
> +	    charge > txm->sndbuf - txm->wmem_charge ||
> +	    !sk_wmem_schedule(sk, (int)charge))
> +		return false;
> +
> +	sk_wmem_queued_add(sk, (int)charge);
> +	sk_mem_charge(sk, (int)charge);

[Severity: Low]
Do sk_wmem_schedule() and sk_mem_charge() do anything for KCM? kcm_proto
does not set memory_allocated:

static struct proto kcm_proto = {
	.name	= "KCM",
	.owner	= THIS_MODULE,
	.obj_size = sizeof(struct kcm_sock),
};

So sk_has_account() is false. sk_wmem_schedule() always returns true, and
sk_mem_charge() and sk_mem_uncharge() do nothing.

That makes the !sk_wmem_schedule() term here unreachable. The same goes
for this new branch in the copy path of kcm_sendmsg():

	if (!sk_wmem_schedule(sk, copy)) {
		if (padding)
			kcm_wmem_uncharge(sk, txm, padding);
		goto wait_for_memory;
	}

The only real effect is the sk_wmem_queued adjustment, which is checked
against sk_sndbuf. Nothing is charged to the protocol or to memcg.

The new struct comment ("Payload, skb metadata and conservative page
backing charge") and the subject ("account retained message memory")
read as if real memory accounting happens. Could the wording be adjusted,
or the dead branches dropped?

[ ... ]

> @@ -750,12 +942,119 @@ static void kcm_push(struct kcm_sock *kcm)

[ ... ]

> +/* Wait for space without sleeping forever if sndbuf shrinks below head. */
> +static int kcm_wait_memory(struct sock *sk, long *timeo_p,
> +			   struct sk_buff *head, size_t min_space,
> +			   bool memory_failure)
> +{

[ ... ]

> +	add_wait_queue(sk_sleep(sk), &wait);
> +	while (1) {
> +		int space = sk_stream_wspace(sk);
> +		size_t sndbuf = READ_ONCE(sk->sk_sndbuf);
> +
> +		sk_set_bit(SOCKWQ_ASYNC_NOSPACE, sk);
> +
> +		if (READ_ONCE(sk->sk_err)) {
> +			err = -sock_error(sk);
> +			if (!err)
> +				err = -EPIPE;
> +			goto out;
> +		}

[Severity: High]
Does this return a positive errno? sock_error() already returns a
negative value:

	err = xchg(&sk->sk_err, 0);
	return -err;

So -sock_error(sk) becomes, for example, +EPIPE (32), and the !err check
does not catch it.

kcm_sendmsg() then goes to out_error. On SOCK_DGRAM, or SOCK_SEQPACKET
with copied == 0, it frees the message. sk_stream_error() only rewrites
-EPIPE, so sendmsg() returns 32 as if 32 bytes had been sent. The socket
error has also been consumed by the xchg() and is never reported.

kcm->sk.sk_err can be set by report_csk_error() from kcm_tx_work() while
a sender sleeps here, because sk_wait_event() drops the socket lock. This
is less likely in practice because kcm_write_msgs() only returns a
negative value on its WARN paths.

In-kernel callers trust the positive return. splice_to_socket() does
"spliced += ret; len -= ret;" and then consumes ret bytes from the pipe
ring. If the bvec held fewer bytes, can it walk past pipe->head and call
pipe_buf_release() on a buffer whose ops are NULL?

The old sk_stream_wait_memory() returned -EPIPE in this case.

[ ... ]

> @@ -767,35 +1066,80 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)

[ ... ]

>  	if (msg_data_left(msg)) {
> -		/* New message, alloc head skb */
> -		head = alloc_skb(0, sk->sk_allocation);
> -		while (!head) {
> -			kcm_push(kcm);
> -			err = sk_stream_wait_memory(sk, &timeo);
> +		for (;;) {
> +			int space;
> +
> +			head = alloc_skb(0, sk->sk_allocation);
> +			if (!head) {
> +				err = kcm_wait_memory(sk, &timeo, NULL,
> +						      SKB_TRUESIZE(0), true);
> +				if (err)
> +					goto out_error;
> +				continue;
> +			}
> +

[ ... ]

> +			space = sk_stream_wspace(sk);
> +			if (space >= 0 && (size_t)space >= skb_charge)
> +				goto charge_head;
> +
> +			kfree_skb(head);
> +			head = NULL;
> +			err = kcm_wait_memory(sk, &timeo, NULL, skb_charge, false);
>  			if (err)
>  				goto out_error;
> +			continue;
>  
> -			head = alloc_skb(0, sk->sk_allocation);
> +charge_head:
> +			kcm_tx_msg(head)->sndbuf = sndbuf;
> +			kcm_tx_msg(head)->wmem_charge = 0;
> +			if (kcm_wmem_charge(sk, kcm_tx_msg(head), skb_charge))
> +				break;
> +
> +			kfree_skb(head);
> +			head = NULL;
> +			err = sk_stream_wait_memory(sk, &timeo);
> +			if (err)
> +				goto out_error;
>  		}

[Severity: High]
Does this charge the same folio twice within one message?

The commit message says "Avoid charging a folio repeatedly within
one message". In practice, every fragment after the first one from a
folio has its payload charged again, on top of a backing charge that
already covered it.

iov_iter_extract_pages() is called with maxpages = 1, so a splice of
a multi-page folio arrives one subpage at a time. On the first
subpage, kcm_page_backing_charge() returns folio_size(folio) - part,
and adding part makes the charge the whole folio.

On each later subpage of the same folio, skb_can_coalesce() is false
because the struct page differs. kcm_skb_has_folio() now returns
true, so the backing charge is 0, but charge += part still adds the
payload a second time. Coalesced sub-page splices hit the same thing
through charge = part.

For a 128KB folio the message is charged 131072 + 31 * 4096 = 258048
bytes for 128KB of retained memory. That is already more than the
default sndbuf of 212992, so kcm_splice_from_iter() returns EMSGSIZE.

The copy path in kcm_sendmsg() has the same shape. The first
non-merging write into a pfrag charges padding = pfrag->size - copy
through kcm_wmem_charge(). It also charges copy through
skb_copy_to_page_nocache() and txm->wmem_charge += copy, which makes
pfrag->size in total.

Two kinds of later write charge copy again:

  - a write that coalesces into the same pfrag (merge == true), for
    example a MSG_MORE or non-EOR continuation
  - a write that lands in the same folio after a frag_list rollover,
    where kcm_pfrag_backing_charge() returns 0

One 32KB pfrag can therefore be charged close to 64KB against
txm->sndbuf and sk_wmem_queued.

Everything is uncharged symmetrically, so nothing leaks. But messages
that fit in sndbuf fail with EMSGSIZE, or wait for space they do not
need.

Was the intent that the backing charge reserves the unused remainder
of the folio? In that case, bytes later placed into that remainder
should consume the reservation instead of being added on top. If so,
it looks like the padding charged per folio needs to be tracked, so
that later fragments can be netted against it.

[Severity: High]
Can this sleep forever when earlier messages were queued with MSG_BATCH?

The removed code always called kcm_push(kcm) before
sk_stream_wait_memory(). The new loop calls kcm_wait_memory() directly.
The fallback after a failed kcm_wmem_charge() also calls
sk_stream_wait_memory() without a push.

sendmmsg() sets MSG_BATCH on every message except the last. For those
messages the eor path in kcm_sendmsg() only does this:

	if (msg->msg_flags & MSG_BATCH) {
		kcm->tx_wait_more = true;

No psock is reserved, so psock_write_space() never queues tx_work. The
kcm is not on mux->kcm_tx_waiters either, so psock_now_avail() will not
queue it. The space held by the batched messages is only released by
kcm_wmem_uncharge_msg() inside kcm_write_msgs(), and nothing calls it.

Each batched message charges the head truesize plus a full 32KB pfrag
page. If SO_SNDBUF is sized so that these leave less than one head
truesize free, kcm_stream_has_space() can never become true. Variable-size
traffic can reach the same state.

With the default sk_sndtimeo of MAX_SCHEDULE_TIMEOUT, the task sleeps
until a signal arrives. It holds kcm->tx_mutex the whole time, so every
other sender on the socket blocks in mutex_lock(). This is reachable by
unprivileged users.

Should both waits here be preceded by kcm_push(kcm), as before?

[ ... ]

> @@ -809,65 +1153,129 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)

[ ... ]

>  		} else {
> -			copy = min_t(int, msg_data_left(msg),
> +			size_t padding = 0;
> +
> +			copy = min_t(size_t, msg_data_left(msg),
>  				     pfrag->size - pfrag->offset);
> -			if (!sk_wmem_schedule(sk, copy))
> +			if (!merge) {
> +				padding = kcm_pfrag_backing_charge(head, pfrag, copy);
> +				if (padding > msg_space || copy > msg_space - padding) {
> +					err = -EMSGSIZE;
> +					goto out_error;
> +				}

[Severity: Medium]
Can one transient sk_page_frag_refill() failure make every later non-splice
send on this socket fail with EMSGSIZE?

For the first chunk on a new pfrag page, padding + copy equals
pfrag->size. That is 32KB, or PAGE_SIZE on the order-0 fallback, even for
a 1-byte write.

When sk_page_frag_refill() fails, it calls sk_stream_moderate_sndbuf():

	val = min(sk->sk_sndbuf, sk->sk_wmem_queued >> 1);
	...
	WRITE_ONCE(sk->sk_sndbuf, max_t(u32, val, SOCK_MIN_SNDBUF));

On an idle socket this leaves sk_sndbuf at about 4608 bytes. Nothing in
net/kcm writes sk_sndbuf again; it stays that way unless userspace sets
SO_SNDBUF, and moderation is skipped only when SOCK_SNDBUF_LOCK is set.

msg_space is then about 4608 minus the head truesize, which is below
4096. Every later non-splice sendmsg, and any pending seq_skb
continuation, then gets EMSGSIZE from one of three places. The first is
this padding check. The second is the loop-top check:

		if (txm->wmem_charge >= txm->sndbuf ||
		    txm->wmem_charge >= READ_ONCE(sk->sk_sndbuf)) {
			err = -EMSGSIZE;
			goto out_error;
		}

The third is the set of checks under wait_for_memory.

Before this patch, moderation only made sk_stream_memory_free() block
until the queue drained, and the socket then recovered.

The follow-up patch "net: kcm: document transmit memory budget" covers
small SO_SNDBUF values set by the user. It does not cover this
kernel-internal moderation after a transient allocation failure. Should
this case wait rather than fail permanently?

[ ... ]

> @@ -767,35 +1066,80 @@ static int kcm_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
>  	/* Per tcp_sendmsg this should be in poll */
>  	sk_clear_bit(SOCKWQ_ASYNC_NOSPACE, sk);
>  
> -	if (sk->sk_err)
> -		goto out_error;
> -
>  	if (kcm->seq_skb) {
>  		/* Previously opened message */
>  		head = kcm->seq_skb;
>  		skb = kcm_tx_msg(head)->last_skb;
> -		goto start;
> +		sndbuf = kcm_tx_msg(head)->sndbuf;
>  	}
>  
> -	/* Call the sk_stream functions to manage the sndbuf mem. */
> -	if (!sk_stream_memory_free(sk)) {
> -		kcm_push(kcm);
> -		sk_set_nospace(sk);
> -		err = sk_stream_wait_memory(sk, &timeo);
> -		if (err)
> +	if (sk->sk_err)
> +		goto out_error;
> +
> +	if (head) {
> +		struct kcm_tx_msg *txm = kcm_tx_msg(head);
> +
> +		/* Do not let a message grow beyond its original sndbuf limit. */
> +		if (msg_data_left(msg) &&
> +		    (txm->wmem_charge > sndbuf ||
> +		     msg_data_left(msg) > sndbuf - txm->wmem_charge)) {
> +			err = -EMSGSIZE;
>  			goto out_error;
> +		}
> +		goto start;
> +	}
> +
> +	sndbuf = READ_ONCE(sk->sk_sndbuf);
> +	if (msg_data_left(msg) > sndbuf) {
> +		err = -EMSGSIZE;
> +		goto out_error;
>  	}
>  
>  	if (msg_data_left(msg)) {
> -		/* New message, alloc head skb */
> -		head = alloc_skb(0, sk->sk_allocation);
> -		while (!head) {
> -			kcm_push(kcm);
> -			err = sk_stream_wait_memory(sk, &timeo);
> +		for (;;) {
> +			int space;
> +
> +			head = alloc_skb(0, sk->sk_allocation);
> +			if (!head) {
> +				err = kcm_wait_memory(sk, &timeo, NULL,
> +						      SKB_TRUESIZE(0), true);
> +				if (err)
> +					goto out_error;
> +				continue;
> +			}
> +
> +			sndbuf = READ_ONCE(sk->sk_sndbuf);
> +			skb_charge = head->truesize;
> +			if (msg_data_left(msg) > sndbuf ||
> +			    skb_charge > sndbuf - msg_data_left(msg)) {
> +				kfree_skb(head);
> +				head = NULL;
> +				err = -EMSGSIZE;
> +				goto out_error;
> +			}
> +
> +			space = sk_stream_wspace(sk);
> +			if (space >= 0 && (size_t)space >= skb_charge)
> +				goto charge_head;
> +
> +			kfree_skb(head);
> +			head = NULL;
> +			err = kcm_wait_memory(sk, &timeo, NULL, skb_charge, false);
>  			if (err)
>  				goto out_error;
> +			continue;
>  
> -			head = alloc_skb(0, sk->sk_allocation);
> +charge_head:
> +			kcm_tx_msg(head)->sndbuf = sndbuf;
> +			kcm_tx_msg(head)->wmem_charge = 0;
> +			if (kcm_wmem_charge(sk, kcm_tx_msg(head), skb_charge))
> +				break;
> +
> +			kfree_skb(head);
> +			head = NULL;
> +			err = sk_stream_wait_memory(sk, &timeo);
> +			if (err)
> +				goto out_error;
>  		}
>  
>  		skb = head;

[Severity: Medium]
Could the commit message describe what changes for applications
calling sendmsg() on AF_KCM?

As far as I can tell, kcm_sendmsg() never returned EMSGSIZE to
userspace before this patch. An EMSGSIZE from skb_splice_from_iter()
was turned into a wait. After this patch:

  - a new message larger than sk_sndbuf fails at once with EMSGSIZE
  - the sndbuf seen at message start is saved in txm->sndbuf, and a
    continuation (MSG_MORE on SOCK_DGRAM, no MSG_EOR on
    SOCK_SEQPACKET) that would grow the message past it fails with
    EMSGSIZE
  - wait_for_space, wait_for_memory and kcm_wait_memory() return
    EMSGSIZE instead of blocking when the live sk_sndbuf drops below
    what the pending message still needs
  - on SOCK_DGRAM such a failure discards the whole pending message,
    while SOCK_SEQPACKET keeps it open and may return a partial count

The changelog only describes the internal charging. The patch carries
a Fixes: tag, so it is likely to be backported to stable on its own,
without the follow-up "net: kcm: document transmit memory budget"
patch. The changelog is therefore where backporters and users will
learn that existing applications can start seeing EMSGSIZE.

I believe the v2 review also asked for the following to be spelled
out here:

  - the new per-message limit
  - the EMSGSIZE cases
  - the blocking and EAGAIN behaviour
  - the SOCK_DGRAM versus SOCK_SEQPACKET difference

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796951967.git.zihanx%40nebusec.ai
