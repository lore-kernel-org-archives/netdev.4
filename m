Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777687;
	b=xBaCVmDvLKHRT3NoUe04XSxLDDZsg8WBzSiC9Nn0zaNsxH9gBC0QR4CHQwTic2kyiLML
	 A1uFKDYj4IfmanJweEcpXQ7rtgu8etCkgWFDucxRf340Qvlr4XWfBZMb3TvOPKqNZ4O8I
	 WlR4C2VJZdG/4vBJNRdxbJmqOiNM5KI5gO1TwTHoFuyo5zMhZKuHGldU2Bi+eL0SrRWB+
	 d3h6KTKhAYyLHgRwTf4jMX1eatXLutIoCR6xU+A1dilS9MQXmuvumTd6NZ/ZSFfDB+xey
	 M7FsKYF0eKtb1BtMXE7wefs2ZRW81DZGtJRIrEWD2IBcJY1n5jz84kpdeoNj6r8hcvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777687;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/grpF6oFYL+j1ZPMAdjutndES70h5j3L2MJbRqsVyKA=;
	b=Dc3NQlth72IhNib4YNKJrlJNjs3mvLbnunGpTEhj6gZx0ZwNcrktP+kqw2cBhwWiiM5E
	 IeDoEsVzcQ9Q5/sRh5pOZpGeF4aJo29HOJlqcjMQIOu2ZwAhceM6dVDlSLUCneIfB0DRF
	 IZoLSolclc1sXQhmxVg3/ayjRCBKF+vpLevEfdjNXt+faGd+hBRXEsYdPM/LXPv4r7q2p
	 imJOmx1hxVFgc0VAuasczrWMpTDMxL44ZT8yJuDxs0NWUA4TWrjkfvK+e81wv1yklucJb
	 pGVHdBowGYxrXpx+AwYffNo1FxAijG1hh0gTjnV+MSNq71n3yZq4gXg/l0BdDyQtd+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiqaoZT1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3154D606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 14:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiqaoZT1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DA051F000D9;
	Sun, 20 Dec 2026 14:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797777686;
	bh=/grpF6oFYL+j1ZPMAdjutndES70h5j3L2MJbRqsVyKA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=oiqaoZT15MuX7QPcX1F7G7qgIUnlxeDu+C0n40mpoJpBHJtGNXEwNirXqMcWeL526
	 hNOnY4eI9y4edkFrWZNXCq0HPLVVt+qTq+H5NpYizsq4D9QV96seas7MNCFfCP6cYC
	 M1pHJ+V79k9LZkRcW4TRPlVnad06eUPvuS2Wmw0ZCjEd3TZ0F6khzDgI6QY9sq5XZa
	 9RWsNSlQnBrqkmCKh+IJfozNt3nEaS9eFA6RDqOvrd0aVtnS5Yo6P0pPugDoB6ofvb
	 K+OLvRHdGCFI3+8XrJtO/+0HqWcQcDGDIrFrTnSA5eGKmt8MdKETGtMfWAICbc1zzj
	 1MNEygMNQhwbg==
Subject: Re: [PATCH net] tipc: reject undersized user message headers
From: netdev-bot+sashiko@kernel.org
To: n0ps1edzz@gmail.com
Cc: netdev@vger.kernel.org, jmaloy@redhat.com, tung.quang.nguyen@est.tech,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, tipc-discussion@lists.sourceforge.net
Date: Sun, 20 Dec 2026 14:41:25 +0000
Message-ID: <179777768578.3147.6607932673023323435@kernel.org>
In-Reply-To: <20261216135157.1709-1-n0ps1edzz@gmail.com>
References: <20261216135157.1709-1-n0ps1edzz@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new per-type minimum header check in tipc_msg_validate()
  (net/tipc/msg.c) has no cases for the TIPC communication-group data…
- [Medium] The commit message of "tipc: reject undersized user message
  headers" has three problems.

--

tipc: reject undersized user message headers

This patch brings back a per-message-type minimum header size check for
data messages in tipc_msg_validate(). The check was lost when
link_recv_buf_validate() was folded into it. A data message is rejected
when its advertised header is shorter than the minimum for its type.

> This prevents NAMED, MCAST, and group messages from reaching later users
> with headers too short to contain the fields those users read.

[Severity: Medium]
Is this accurate for group messages? As noted below in the diff, the
group data types fall into the default case and get
min_hsz = MAX_H_SIZE. Every valid 44 byte group header is therefore
rejected.

The patch carries a Cc: stable tag. Could the changelog describe the
concrete impact? For example:

  - which fields are read past the advertised header (such as
    msg_nametype() and msg_nameinst() for NAMED messages)
  - whether those reads can go past skb->len
  - what the visible effect is

The text points to an unnamed "historical report". It also says the
test "does not reproduce or validate the historical disclosure claim".

> OpenAI Codex reviewed the historical report and helped refresh the patch
> on the recorded current base.  The author directed that their DCO sign-off
> be added to the resulting change.

This wording suggests the tool added the Signed-off-by.
Documentation/process/coding-assistants.rst says AI agents must not add
Signed-off-by tags, because only humans can certify the Developer
Certificate of Origin. It also says the human submitter adds their own
Signed-off-by tag.

Could this be reworded so it's clear the submitter added their own
Signed-off-by?

The checkpatch, W=1 and test notes in the following paragraph also look
like they belong below the --- line.

> diff --git a/net/tipc/msg.c b/net/tipc/msg.c
> index 39dfd33c8eecc..963f049f3afaa 100644
> --- a/net/tipc/msg.c
> +++ b/net/tipc/msg.c
> @@ -296,6 +296,30 @@ bool tipc_msg_validate(struct sk_buff **_skb)
>  	if (unlikely(msg_version(hdr) != TIPC_VERSION))
>  		return false;
>  
> +	if (msg_isdata(hdr)) {
> +		u32 min_hsz;
> +
> +		switch (msg_type(hdr)) {
> +		case TIPC_CONN_MSG:
> +			min_hsz = SHORT_H_SIZE;
> +			break;
> +		case TIPC_MCAST_MSG:
> +			min_hsz = MCAST_H_SIZE;
> +			break;
> +		case TIPC_NAMED_MSG:
> +			min_hsz = NAMED_H_SIZE;
> +			break;
> +		case TIPC_DIRECT_MSG:
> +			min_hsz = BASIC_H_SIZE;
> +			break;
> +		default:
> +			min_hsz = MAX_H_SIZE;
> +			break;
> +		}
> +		if (unlikely(hsz < min_hsz))
> +			return false;
> +	}

[Severity: High]
Does this reject every valid communication group message?

The four group types have no case here, so they get
min_hsz = MAX_H_SIZE (60). These are TIPC_GRP_MEMBER_EVT,
TIPC_GRP_BCAST_MSG, TIPC_GRP_MCAST_MSG and TIPC_GRP_UCAST_MSG (types
4-7). All of them are built with a 44 byte header:

net/tipc/msg.h:
#define GROUP_H_SIZE              44	/* Group payload message */

net/tipc/socket.c:tipc_send_group_msg() {
    ...
	msg_set_type(hdr, TIPC_GRP_UCAST_MSG);
	msg_set_hdr_sz(hdr, GROUP_H_SIZE);
    ...
}

tipc_send_group_bcast() also sets GROUP_H_SIZE. tipc_group_create_event()
passes GROUP_H_SIZE to tipc_msg_create() for TIPC_GRP_MEMBER_EVT.

These messages carry the socket importance in msg_user, so msg_isdata()
is true. The check 44 < 60 then fails.

The MAX_H_SIZE default seems to come from the old link_recv_buf_validate()
table that cf2157f88a5a removed in 2015. At that time, group messaging
did not yet use types 4-7.

On the receiving node, unfragmented group packets are discarded in
tipc_rcv() before link sequence handling:

	if (unlikely(!tipc_msg_validate(&skb)))
		goto discard;

These packets are never acked, so wouldn't the sender keep retransmitting
them?

Group messages larger than the MTU take a different path. The reassembled
buffer fails validation in tipc_link_input()->tipc_buf_append(), whose err
path clears *headbuf. tipc_link_input() then does:

	} else if (!*reasm_skb && !link_is_bc_rcvlink(l)) {
		pr_warn_ratelimited("Unable to build fragment list\n");
		return tipc_link_fsm_evt(l, LINK_FAILURE_EVT);

Could one large group sendmsg() from an unprivileged user then reset the
unicast link for all TIPC traffic between the two nodes?

Bundled group messages would also be dropped silently in
tipc_msg_extract(), and decrypted ones in tipc_crypto_rcv_complete().

Would explicit cases for the TIPC_GRP_* types with
min_hsz = GROUP_H_SIZE fix this?

> +
>  	msz = msg_size(hdr);
>  	if (unlikely(msz < hsz))
>  		return false;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216135157.1709-1-n0ps1edzz%40gmail.com
