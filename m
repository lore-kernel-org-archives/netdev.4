Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393396;
	b=B07/Nz33WE1jg/SDKepwlIGaLcCrj+P/k7ICJOIChYq4EAJEESmTImmIaanUfRyPrmzg
	 4wMHRYPhyqZTrb/fxFN00lIeV3gxlt3zs+tu7hSWRBNfs8PuebSE9x46ZNDhPgWcYEmKV
	 NNvWI5DKj1ZOlBy5V2qaF0S3QoXqhiEl2+1wG30+ukdLbNdNyZLEPo8SKDqOiKJvgj1oT
	 DqoVCPvHSpDM/1P2AAwiYRVNL53RWjHk8ZNlszhHDD/mDb6btm5gDgwRlr224KuHvo8HS
	 xPUuP0DtceM4k13LThYZPyyM3fL5ct2Dcd5o3QmSVeT6fvnckK6sd9nVt08hVge87lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393396;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Akx3TRSGPCKHFDo/eE0VFg6I8lCAwgMM804ZWyovsJo=;
	b=u3tl+huTcucSQWFzK9R9CBrLsnLBTyqGydbPlvQjT8sZ3uQ2rH25PklaMoeOawSDSmrq
	 vwNeLKSieTW9xUV56elCKub6AN+kzmmXnK1yacUk8Z3QWL62UtshE+t4c1UELbsP+eoRX
	 qq7m3g9fZkFjsaE9GQXPZ9W9qLr7rmtFMnULEdVB7lyEPLCvc6lLQOmJxiubNdIAPKt8k
	 e22TugKdGxohwys8m5ZPOQeWS736dJ4N1HzRWf+M4GL4nJKXLAiyPZT3sJq+4gKcy7FPA
	 3whtAP/1+JcRwPFzYYj5t9HWH1MzsoYs4P+9W278iNFo75KVQeR5nMK7xGnQjSdmx9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIxQ0rwn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E7D606A31F
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 03:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIxQ0rwn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CF2D1F00936;
	Wed, 16 Dec 2026 03:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393396;
	bh=Akx3TRSGPCKHFDo/eE0VFg6I8lCAwgMM804ZWyovsJo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RIxQ0rwnQZXcorkJ856hRYAV1GaHQ50HOYiz05uqn2dK2mo/xl7BMFsZO8mUtXs46
	 xT0BaPpQVIVL4yqwokEtnoXIN/sHFfNVrwphefEtp7SQOyPZF9RQR4Ht6JwgKeiAAx
	 VGSIGXCDTDAQ//KdCZ+pasPSihByM3zjmZ7gmWPU4NzokTwDZlNnKmDh4fotyhl8Eo
	 GOj4f9miFy1ROeNB3jB+WhzQB4GHKQ7qKHAn4NAb6BRXcJ8tndfGySneNNXzd5QvRN
	 NACE8tIv5zlvjLosFX7M/IXQ2ws5QMGG4d33eTa+JFEmtlL+P81F6yp2bJVLFNpbSI
	 9DZrR9It19T+A==
Subject:
 Re: [PATCH net] tipc: bind decrypted per-node packets to sender identity
From: netdev-bot+sashiko@kernel.org
To: Jeremy.Jean@oss.cyber.gouv.fr
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, stable@kernel.org
Date: Wed, 16 Dec 2026 03:56:34 +0000
Message-ID: <179739339494.3136.15435908547414462447@kernel.org>
In-Reply-To: <20261213135409.3851810-2-Jeremy.Jean@oss.cyber.gouv.fr>
References: <20261213135409.3851810-2-Jeremy.Jean@oss.cyber.gouv.fr>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new sender-binding check in tipc_crypto_rcv_complete()
  (net/tipc/crypto.c:1976) only runs when `aead->mode == PER_NODE_KEY`.
- [Medium] The patch adds a check to tipc_data_input()
  (net/tipc/link.c:1250-1255) that reads TIPC_SKB_CB(skb)->decrypted…
- [Medium] For PER_NODE_KEY LINK_CONFIG (discovery) packets, the new
  check in tipc_crypto_rcv_complete() (net/tipc/crypto.c:1977-1983) only…
- [Low] On transmit, tipc_ehdr_build() (net/tipc/crypto.c:1077-1088) sets
  ehdr->user = LINK_CONFIG and fills ehdr->id exactly when the inner…

--

tipc: bind decrypted per-node packets to sender identity

The commit adds a check to tipc_crypto_rcv_complete(). For PER_NODE_KEY
traffic, it compares the authenticated outer encryption header identity
(ehdr->addr, or ehdr->id for LINK_CONFIG) with the inner TIPC header
after decryption. It also adds a check to tipc_data_input() that drops
decrypted messages whose prevnode does not match the link peer, which
covers reassembled fragments.

> diff --git a/net/tipc/crypto.c b/net/tipc/crypto.c
> index ef08524ce2ca4..6d8099d770115 100644
> --- a/net/tipc/crypto.c
> +++ b/net/tipc/crypto.c

[ ... ]

> @@ -1968,6 +1970,22 @@ static void tipc_crypto_rcv_complete(struct net *net, struct tipc_aead *aead,
>  		goto free_skb;
>  	}
>  
> +	/* A per-node key authenticates one sender, not arbitrary node headers. */
> +	ehdr = (struct tipc_ehdr *)skb_network_header(*skb);
> +	hdr = buf_msg(*skb);
> +	if (aead->mode == PER_NODE_KEY) {

[Severity: High]
Can a peer skip this check by picking a mode other than PER_NODE_KEY for
its own session key?

tipc_crypto_key_rcv() takes the mode of a received session key directly
from the peer's KEY_DISTR message:

net/tipc/crypto.c:tipc_crypto_key_rcv() {
    ...
	rx->key_gen = key_gen;
	rx->skey_mode = msg_key_mode(hdr);
	rx->skey = skey;
    ...
}

Nothing validates it on the way through tipc_crypto_work_rx() ->
tipc_crypto_key_init(rx, rx->skey, rx->skey_mode, false) ->
tipc_aead_init(), which just stores tmp->mode = mode.

Here is one possible sequence:

1. Peer C sends a valid KEY_DISTR with prevnode == ehdr->addr == C, so it
   passes both new checks. It sets msg_key_mode to CLUSTER_KEY, or to any
   other 4-bit value.

2. C uses that key to encrypt a packet with ehdr->addr = C and inner
   prevnode = A.

3. tipc_rcv() picks rx(C) from ehdr->addr and decryption succeeds. Since
   aead->mode != PER_NODE_KEY, the comparison here is skipped and
   decrypted = 1 is set.

4. tipc_rcv() then picks the node from the inner header:

	/* Locate neighboring node that sent packet */
	n = tipc_node_find(net, msg_prevnode(hdr));

   The new tipc_data_input() check therefore compares prevnode with A's
   own link address, and it always passes.

5. A MSG_CRYPTO/KEY_DISTR then reaches tipc_crypto_msg_rcv(), which does:

	rx = tipc_node_crypto_rx_by_addr(net, msg_prevnode(hdr));

   This installs an RX key chosen by C for node A.

Isn't this the same impersonation the commit message describes?

One option is to apply the ehdr->addr vs msg_prevnode() check to every
RX context key. tipc_ehdr_build() always sets ehdr->addr from the
sender's own address for non LINK_CONFIG traffic. Another option is to
reject or force the mode of received session keys in
tipc_crypto_key_rcv().

> +		if (ehdr->user == LINK_CONFIG) {
> +			if (msg_user(hdr) != LINK_CONFIG ||
> +			    msg_data_sz(hdr) < NODE_ID_LEN ||
> +			    skb_copy_bits(*skb, msg_hdr_sz(hdr), peer_id,
> +					  NODE_ID_LEN) ||
> +			    memcmp(ehdr->id, peer_id, NODE_ID_LEN))
> +				goto free_skb;

[Severity: Medium]
This ties the payload node id to ehdr->id, but is the inner
msg_prevnode() checked anywhere for LINK_CONFIG?

tipc_disc_rcv() takes the peer address from prevnode:

net/tipc/discover.c:tipc_disc_rcv() {
    ...
	u32 src = msg_prevnode(hdr);
    ...
	if (caps & TIPC_NODE_ID128)
		memcpy(peer_id, msg_node_id(hdr), NODE_ID_LEN);
	else
		sprintf(peer_id, "%x", src);
    ...
	tipc_node_check_dest(net, src, peer_id, b, caps, signature, pnet_hash,
			     &maddr, &respond, &dupl_addr);
    ...
}

tipc_node_create() then looks up the node by address before id:

	n = tipc_node_find(net, addr) ?:
		tipc_node_find_by_id(net, peer_id);

So peer X, using only its own per-node key, can send a discovery message
with ehdr->id == payload id == X and an inner prevnode equal to Y's
address. This check passes. The receiver then updates node Y's record and
overwrites its capabilities, peer hash mix and signature with X's values.

If Y's link on that bearer is not up, tipc_node_check_dest() takes this
branch:

	} else if (!sign_match && !addr_match && !link_up) {
		...
		n->signature = signature;
		accept_addr = true;

It then copies X's media address into Y's link entry and resets the link.

Should the LINK_CONFIG case also check that msg_prevnode() belongs to the
authenticated sender?

> +		} else if (ntohl(ehdr->addr) != msg_prevnode(hdr)) {

[Severity: Low]
The code above enforces one direction: if ehdr->user == LINK_CONFIG, the
inner message must be LINK_CONFIG. Is the reverse direction enforced?
tipc_ehdr_build() sets ehdr->user = LINK_CONFIG and fills ehdr->id only
when the inner user is LINK_CONFIG.

A packet with ehdr->user != LINK_CONFIG that carries an inner LINK_CONFIG
gets only this ehdr->addr vs msg_prevnode() comparison. tipc_rcv()
dispatches on the inner header:

	if (unlikely(msg_non_seq(hdr))) {
		if (unlikely(usr == LINK_CONFIG))
			return tipc_disc_rcv(net, skb, b);

As a result, tipc_disc_rcv() copies peer_id from the unchecked payload
when caps include TIPC_NODE_ID128.

Because prevnode is bound to ehdr->addr, this only affects the sender's
own records: the link name built in tipc_link_create(), and the id
comparison in tipc_node_try_addr().

Would rejecting an inner LINK_CONFIG unless ehdr->user == LINK_CONFIG
match the TX side invariant?

> +			goto free_skb;
> +		}
> +	}

[ ... ]

> diff --git a/net/tipc/link.c b/net/tipc/link.c
> index ce6739d6cbba6..2c76dea6d6f15 100644
> --- a/net/tipc/link.c
> +++ b/net/tipc/link.c
> @@ -1247,6 +1247,13 @@ static bool tipc_data_input(struct tipc_link *l, struct sk_buff *skb,
>  	struct sk_buff_head *mc_inputq = l->bc_rcvlink->inputq;
>  	struct tipc_msg *hdr = buf_msg(skb);
>  
> +	if (unlikely(TIPC_SKB_CB(skb)->decrypted &&
> +		     msg_prevnode(hdr) != l->addr)) {

[Severity: Medium]
Does this build with CONFIG_TIPC_CRYPTO=n? In struct tipc_skb_cb, the
decrypted bit is declared only under the ifdef:

net/tipc/msg.h:
		struct {
			u8 validated:1;
#ifdef CONFIG_TIPC_CRYPTO
			u8 encrypted:1;
			u8 decrypted:1;
    ...
#endif

TIPC_CRYPTO is a separate optional bool. With CONFIG_TIPC=y or m and
CONFIG_TIPC_CRYPTO=n, this looks like it fails with "struct tipc_skb_cb
has no member named 'decrypted'".

The other users of ->decrypted are guarded: the MSG_CRYPTO case later in
this function and the check in tipc_rcv() both sit inside #ifdef
CONFIG_TIPC_CRYPTO. The patch is also tagged Cc: stable, so the build
break would reach the stable trees.

> +		pr_warn_ratelimited("Dropping encrypted message with invalid source\n");
> +		kfree_skb(skb);
> +		return true;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213135409.3851810-2-Jeremy.Jean%40oss.cyber.gouv.fr
