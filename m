Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543646;
	b=jTl8RHMXeRCi3lZmU6f32EasQEbSt2RTLfA/gSfni5zJVDHPzGno0V/AqVwT+tnMAN9F
	 6rdB9j5K2w6qvTu1KVfA+V4MkYINjx49X8GaA61S0BDxzlNcpEaxJpV+Cg0E72+e6dYZ4
	 R9RQuu8SvdBOOO8jOivxc22eIpyVTLdUX0EZTx4B7AB+6iZ2hbjnjTI1EKKGg2XmGd3HW
	 p2VGaA93zRmR0/8TUpED4twZirN0cXd92OXYllV/TfQ3Ms+gTmXUdgwxK2eo7qW6DzPEa
	 pXEcPD/4WUKMyfKCBh0+EuSLnCkbiF8633BKeadwH7DUFqh5j+YIX81FijygqL157/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543646;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FOJhzW89THVZaisAwTpDR61NQmwm+TT0vRDcaTBpa/E=;
	b=TXXXc0vgHijhL61mUXVTdq666cSUVtygHy+njV5+GMABfpMdvMgCkhTUFhZCsG7NOd/9
	 UTJLTBX/G9LNcbPgqu+V2LTKFw3x66Hbz+oDTZgITjFmsibZzJ509qi8TxD86/vkEQw68
	 8Wg/KAwLs1vpPSTFiEEVaAJjxsOEMkMAB1z7p90Jo6zfZt5VanCtmslX658H9XAn9jgYq
	 xVN/XyfcfQxUg/YNVx+hQUYwvpk/X9apENVToi0unphLs5ba5GMOuX+n8NmAYcfUwDVmL
	 shUyu4qap8xgcZd/fovMvb2yW0q7Nrn3PPv2DoD40YS06AH+rjcZ8vgrUFv4Df80r5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cdua5npH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1A9606A31D;
	Thu, 17 Dec 2026 21:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cdua5npH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44B731F000D9;
	Thu, 17 Dec 2026 21:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543646;
	bh=FOJhzW89THVZaisAwTpDR61NQmwm+TT0vRDcaTBpa/E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Cdua5npH6OFMOM6itnIVlc/4nRKBS1Y5hq6+57Yug6ww8/tw2QT+lQIL1oYBwF2oV
	 7YVrLr1ZuwfFI9hKecC1s/hlObJ+i9q5HTEH8Ys5/INTS03qqzny+iuBJjJMzx8za8
	 Qfcq9ZoSHU6FFu+fKruloxZNfurzI7PDsYl2QX+LFJ24sfWJA+lJtC1LzLvxMGHazh
	 vdQTzxuUBBOmkw1LQc96PnL6pBVxYHbcp/jfKuXYnAcbbgNW20xnLANyAz6uVShUbd
	 v88hKDFyUPtuP96cXFvzCN53Bho8bXCVh75P3vWBScK7fnrTW/+yqCyPXWVNekJAhD
	 H6vEkCB/fOeYA==
Subject: Re: [PATCH net-next v3 2/2] net: kcm: document transmit memory budget
From: netdev-bot+sashiko@kernel.org
To: zihanx@nebusec.ai
Cc: netdev@vger.kernel.org, linux-doc@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 kuniyu@google.com, rjethwani@purestorage.com, brauner@kernel.org,
 runyu.xiao@seu.edu.cn, leitao@debian.org, jiayuan.chen@shopee.com,
 zirajs7@gmail.com, tom@herbertland.com, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, vega@nebusec.ai,
 kuba@kernel.org
Date: Thu, 17 Dec 2026 21:40:44 +0000
Message-ID: <179754364485.3147.15443306378234957551@kernel.org>
In-Reply-To: <83ffdfbca6430c6622045f78792339dd589e399b.1796951967.git.zihanx@nebusec.ai>
References: <83ffdfbca6430c6622045f78792339dd589e399b.1796951967.git.zihanx@nebusec.ai>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: kcm: missing kcm_push() before waiting in kcm_sendmsg()
  head loop
- [Medium] Neither commit in the series says that KCM transmit behaviour
  visible to userspace has changed.
- [Medium] The new kcm.rst text says that lowering the live SO_SNDBUF can
  stop appends or discard an unfinished SOCK_DGRAM message, and that…
- [Medium] The new kcm.rst text (lines 106-110) says the budget
  conservatively charges 'backing memory retained by page fragments' and…
- [Medium] net: kcm: double memory charge on coalescing and same-folio
  fragments
- [Low] The new paragraph (Documentation/networking/kcm.rst:105-111) does
  not say which socket's buffer sets the budget.

--

net: kcm: document transmit memory budget

This commit adds two paragraphs to Documentation/networking/kcm.rst. They
describe the per-message SO_SNDBUF transmit budget added by the preceding
commit "net: kcm: account retained message memory". The text covers what
is charged to the budget, when EMSGSIZE is returned, and how a later
SO_SNDBUF change affects a message that is already being built.

> Document the per-message SO_SNDBUF budget used while KCM builds and
> queues a message.

[Severity: Medium]
Should this commit, or the preceding one, say that this budget is a new
restriction that userspace can see?

At baseline, kcm_sendmsg() only checked sk_stream_memory_free() when a
send started. Otherwise it waited in sk_stream_wait_memory(). Nothing
capped a KCM message at sk_sndbuf.

After the series, kcm_sendmsg() does this:

	sndbuf = READ_ONCE(sk->sk_sndbuf);
	if (msg_data_left(msg) > sndbuf) {
		err = -EMSGSIZE;
		goto out_error;
	}

It also fails when head->truesize > sk_sndbuf - msg_data_left(msg). With
default buffers (sk_sndbuf around 208 KiB), a 256 KiB KCM datagram used
to succeed and now fails with EMSGSIZE.

kcm_pfrag_backing_charge() also charges each new message for the whole
page frag:

	/* The retained reference pins the whole page-frag allocation. */
	return pfrag->size - len;

For an order-3 frag that is 32 KiB. With SO_SNDBUF at about 16 KiB or
less, every non-splice send fails this check in kcm_sendmsg(), even a
1-byte send:

	if (padding > msg_space || copy > msg_space - padding) {
		err = -EMSGSIZE;
		goto out_error;
	}

At default settings, only about sk_sndbuf / 32 KiB small messages can be
queued at once.

The preceding commit's message only talks about charging retained backing
and exact truesize admission. It still carries "Fixes: ab7ac4eb9832", so
it is a stable candidate. This commit has no Fixes: or stable linkage, and
its message does not say the behaviour is new.

Would a stable backport ship new EMSGSIZE failures, for workloads that
used to succeed, without telling backporters or users?

> diff --git a/Documentation/networking/kcm.rst b/Documentation/networking/kcm.rst
> index 07778f29211c4..208b7303ddb76 100644
> --- a/Documentation/networking/kcm.rst
> +++ b/Documentation/networking/kcm.rst
> @@ -102,6 +102,21 @@ greater than this limit a corresponding error (EMSGSIZE) is posted on the TCP
>  socket. The BPF program may also enforce a maximum messages size and report an
>  error when it is exceeded.
>  
> +On transmit, each KCM message has a memory budget derived from the socket's
> +SO_SNDBUF when construction starts. The budget accounts for payload bytes,

[Severity: Low]
Which socket does "the socket's SO_SNDBUF" refer to here?

This paragraph sits in the TCP socket management subsection. It comes
right after text saying that the receive limit comes from the receive
socket buffer on the attached TCP socket (SO_RCVBUF). In that context it
reads as the attached TCP socket's SO_SNDBUF.

The code only uses the KCM socket's own buffer. In kcm_sendmsg(), sk is
sock->sk, which is the KCM socket:

	sndbuf = READ_ONCE(sk->sk_sndbuf);

That value is stored in kcm_tx_msg(head)->sndbuf. The TCP socket's
SO_SNDBUF is never read.

The budget is also compared against sk_sndbuf, which setsockopt() stores
as twice the requested value. Relative to the value the user set, the
limit can be almost twice what "SO_SNDBUF" suggests.

Could the text name the KCM socket explicitly and mention the doubling?

> +skb metadata, and conservatively charged backing memory retained by page
> +fragments. Consequently, the payload limit can be smaller than SO_SNDBUF;
> +small SO_SNDBUF values can reject a small payload when the required backing
> +allocation does not fit.

[Severity: Medium]
This says the backing charge comes from page fragments and only matters
for small SO_SNDBUF values. Is that also true for the MSG_SPLICE_PAGES
path?

For splice(), sendfile() or vmsplice() into a KCM socket,
kcm_splice_from_iter() calls kcm_page_backing_charge(). For the first page
of a folio that is not already in the message, it charges the whole folio:

	/* A page reference pins the entire folio, regardless of @len. */
	return folio_size(folio) - len;

It then checks:

	if (txm->wmem_charge > txm->sndbuf ||
	    charge > txm->sndbuf - txm->wmem_charge) {
		err = -EMSGSIZE;
		goto revert;
	}

kcm_sendmsg() then sends that error to out_error.

Large folios charge 2 MiB or more. Examples are 2 MiB page cache folios on
large-folio filesystems and vmspliced THP anonymous memory. Without
SO_SNDBUFFORCE, sk_sndbuf is capped at 2 * wmem_max, which is 425984 bytes
by default.

Would every such splice then fail with EMSGSIZE, for any payload length
(even 1 byte) and any SO_SNDBUF setting? At baseline,
skb_splice_from_iter() charged only the copied bytes, and these splices
worked.

Should the documentation cover this case, or should the folio-sized
splice charge be revisited?

> +Backing shared by separate messages may be charged to each message.
> +
> +Increasing SO_SNDBUF does not enlarge an already-started message. Lowering
> +the live SO_SNDBUF can prevent further appends; an unfinished SOCK_DGRAM
> +message can be discarded, while SOCK_SEQPACKET preserves its partial-message
> +semantics. An impossible message budget can return EMSGSIZE. Temporary
> +socket-wide write-space exhaustion follows the normal blocking or EAGAIN
> +semantics, and SOCK_SEQPACKET can return a partial byte count after progress.

[Severity: High]
Does the blocking or EAGAIN behaviour described here hold when earlier
messages were queued with MSG_BATCH?

When a message completes with MSG_BATCH set, kcm_sendmsg() leaves it on
sk->sk_write_queue and only does:

	if (msg->msg_flags & MSG_BATCH) {
		kcm->tx_wait_more = true;

It does not call kcm_write_msgs(), reserve a psock or queue tx_work.
sendmmsg() sets MSG_BATCH on every message but the last, so this is the
normal batching path.

At baseline, kcm_sendmsg() called kcm_push(kcm) before each wait, so
batched messages were flushed before the sender slept. The rewritten
head loop waits without it in three places:

- the alloc_skb() failure path (kcm_wait_memory(..., true))
- the sk_stream_wspace() < skb_charge path
  (kcm_wait_memory(..., false))
- the kcm_wmem_charge() failure path (sk_stream_wait_memory())

If the batched messages leave less than head->truesize of write space,
the next message frees head and sleeps in kcm_wait_memory(). At that
point:

- no psock has been reserved for this KCM socket
- the socket is not on mux->kcm_tx_waiters
- tx_work is not queued
- kcm->tx_mutex is held across kcm_sendmsg()

Nothing will drain sk_write_queue or call sk_write_space().

A blocking sendmsg() or sendmmsg() then sleeps until a signal or
SO_SNDTIMEO, holding tx_mutex and blocking every other sender on the
socket. With MSG_DONTWAIT the call returns -EAGAIN, even though
flushing the batch would have freed the space.

Should these wait paths call kcm_push(kcm) before sleeping, as the
baseline code did?

[Severity: Medium]
Does this accounting charge the same bytes twice within one message?

In kcm_sendmsg(), the first append from a fresh page frag (!merge)
charges the unused tail of the frag up front:

	padding = kcm_pfrag_backing_charge(head, pfrag, copy);
	...
	if (padding &&
	    !kcm_wmem_charge(sk, txm, padding))
		goto wait_for_memory;

skb_copy_to_page_nocache() then charges copy through
sk_wmem_queued_add() and sk_mem_charge(), and txm->wmem_charge += copy
follows. padding + copy equals pfrag->size, so the whole frag is
already charged to the message.

The next append may coalesce into that frag (merge is true). Examples
are a follow-up MSG_MORE send on SOCK_DGRAM, or a SOCK_SEQPACKET send
without MSG_EOR. The same code then charges copy again through
skb_copy_to_page_nocache() and txm->wmem_charge. Those bytes were
already covered by padding. The same happens for a non-coalescing
fragment where kcm_pfrag_backing_charge() returns 0. A 32 KiB frag can
end up charged at close to 64 KiB.

kcm_splice_from_iter() has the same pattern:

	charge = part;
	if (!skb_can_coalesce(skb, i, page, off)) {
		...
		charge = kcm_page_backing_charge(head, page, part);
		charge += part;
	}

The first segment of a folio charges folio_size(folio). A later segment
that coalesces into the same page still charges part. A segment from
another subpage of the same folio gets 0 from kcm_page_backing_charge()
but still adds part. In both cases the bytes are charged on top of a
folio that is already fully charged.

Nothing leaks, because kcm_wmem_uncharge_msg() returns
txm->wmem_charge. But a message that fits well within the budget
described here can fail with EMSGSIZE, or wait for write space it does
not need. The text only says that backing shared by separate messages
may be charged more than once. It does not mention double counting
inside a single message.

Should the merge and same-folio paths avoid charging bytes that the
earlier backing charge already covered? Or, if this is intended, should
the documentation say so?

[Severity: Medium]
Is this accurate when the kernel lowers the live sk_sndbuf, rather than
the user?

In kcm_sendmsg(), a failed page frag refill does this:

	if (!sk_page_frag_refill(sk, pfrag))
		goto wait_for_memory;

On failure, sk_page_frag_refill() does:

	if (!sk->sk_bypass_prot_mem)
		sk_enter_memory_pressure(sk);

	sk_stream_moderate_sndbuf(sk);

	return false;

For sockets that never set SO_SNDBUF (no SOCK_SNDBUF_LOCK),
sk_stream_moderate_sndbuf() writes:

	val = min(sk->sk_sndbuf, sk->sk_wmem_queued >> 1);
	...
	WRITE_ONCE(sk->sk_sndbuf, max_t(u32, val, SOCK_MIN_SNDBUF));

Then wait_for_memory in kcm_sendmsg() does:

	/* sndbuf can shrink while page-frag allocation moderates it. */
	if (!head ? min_space > READ_ONCE(sk->sk_sndbuf) :
	    kcm_tx_msg(head)->wmem_charge > READ_ONCE(sk->sk_sndbuf) || ...) {
		err = -EMSGSIZE;
		goto out_error;

The check at the top of the send loop does the same. It fires whenever the
message being built is more than half of sk_wmem_queued. That is the usual
case when nothing else is queued, because the first fragment already
charges about 32 KiB.

out_error then frees the SOCK_DGRAM message:

	} else {
		if (head)
			kcm_wmem_uncharge_msg(sk, head);
		kfree_skb(head);
		kcm->seq_skb = NULL;
	}

Nothing in net/kcm writes sk_sndbuf back, so the lowered value stays
until the user calls setsockopt(SO_SNDBUF). If it ends up below about
33 KiB, every later non-splice send that needs a fresh 32 KiB frag fails
with EMSGSIZE.

Can a transient allocation failure, rather than a user SO_SNDBUF change,
discard a message and leave the socket unable to send from then on?

The text above says temporary write-space exhaustion leads to blocking or
EAGAIN. At baseline, the same refill failure waited in
sk_stream_wait_memory() and retried.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796951967.git.zihanx%40nebusec.ai
