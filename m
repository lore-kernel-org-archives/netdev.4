Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571824;
	b=cqMrDACh1ZXK4KH6Z7bBuD+VBCpP2XRr6zF6vyjnTNFyr8Wyx71N5qWol0REvMbHWZgX
	 xk7CHgnZSv4YqmcTZVj4zL7PAymxh+tEnhSn4kcSn4S5uIBu3SED47k1UnwFoe3qA7b7M
	 JHq7rpwEXejrLzaU5u/2Ce1WrsQWtSdcz495ITmNO0N5+APkrumTEHEKHh9WYeLxdYopI
	 N3HJHztLS+7ud7xNONNPUZSp9q77NlkjY7uG10WupUFvrVrur1Tj9X+WDvMxmEWNp9Hev
	 T0suCcUr02skkT3XbVHnCNfVSUdDPCayYO0FZ++yg8WYMF3VLliQ1Ajhv2EI90h0JZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571824;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/yp3jKLBgwOGjKdog+9RErKT2zni46h+C/8Sq57FeDg=;
	b=LOCPlq/Q9X9O+XerzQ/UZHWRjs7phEOYvs5GMQ4ITmI3QulbvRS/QfG6D+/rJM0Cg7gd
	 /sLrQneTa5W+fL2xU5sohmlgYW43No1H2wvrYXcRE0YbeRqM2v5WLYShW7iHSxmgSN/oC
	 zDEUCIOOZoNRtbbkS42wVZzmDn5BCL/hSK2I8T+gepU8mHQ3ypN021lOhNxTy0v0kZUR1
	 iiK5u4QljGVEOLdsQhPQHp0aurwF12HE0W4hsUad/+WwYWtGj5RHc35aH5Bk9JnqHZV10
	 VTHHXssM4/dPYHfG8cJ9vGTvfEQwdwAy7r/FbUrp5qBDMchWMdDvQd5L4FsctApJv4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WA77TiGo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B764606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 19:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WA77TiGo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0D61F000D9;
	Tue, 29 Dec 2026 19:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571823;
	bh=/yp3jKLBgwOGjKdog+9RErKT2zni46h+C/8Sq57FeDg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WA77TiGo+7wxAGXEVcz84JZC1DmF98I+q1LiojW23RlUD9YK+lO64Bu8rKdhcnmwc
	 vnqcpFt0suSLrn58QjxYq/lFEqUETXvBaQameuJx0M49NEc7hTfZKh8RUi/IdW0B3/
	 jZd5XN6a9Veaxlt/JYUZjINJhHdNSzWIPR/X+rRyxs5+sYJ3/cICo1PNNcLyGZfjmC
	 8vMfdSKBbYysrmsgq54FaJClBDKvvY09fQx2PiJ549MoVUNyXxBOATVdbovr61dECj
	 BQedHbSIijVv3lkNJI7SG0yGmahfUCJQBtFnPq0NNLyqDBokRYmVFoalGbijeEoWK8
	 XYm6qA+mwubbQ==
Subject: Re: [PATCH net] net: 802: fix out-of-bounds write in GARP/MRP PDUs
 with a tiny MTU
From: netdev-bot+sashiko@kernel.org
To: love09010224@uos.ac.kr
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org
Date: Tue, 29 Dec 2026 19:17:02 +0000
Message-ID: <179857182278.2435140.9055446637017083270@kernel.org>
In-Reply-To: <20261225190436.809863-1-love09010224@uos.ac.kr>
References: <20261225190436.809863-1-love09010224@uos.ac.kr>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix only applies a lower bound to dev->mtu, so the out-of-
  bounds write it claims to close is still reachable when dev->mtu has…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  garp_pdu_init() and mrp_pdu_init() use dev->mtu only as an allocation…
- [Medium] This problem wasn't introduced by this patch, but
  mrp_pdu_append_vecattr_event() commits a VectorAttribute header…
- [Medium] This problem wasn't introduced by this patch, but
  garp_attr_event() ignores the return value of garp_pdu_append_attr()…

--

net: 802: fix out-of-bounds write in GARP/MRP PDUs with a tiny MTU

This commit makes garp_pdu_init() and mrp_pdu_init() allocate at least
ETH_ZLEN bytes on top of the link-layer headroom, so that a VLAN device with
a tiny MTU still has room for one attribute. It also reads
LL_RESERVED_SPACE() only once, so the reserved headroom cannot exceed what
was allocated.

> diff --git a/net/802/garp.c b/net/802/garp.c
> index de6b96bd425ac..2dafd164fe2d5 100644
> --- a/net/802/garp.c
> +++ b/net/802/garp.c
> @@ -219,18 +219,20 @@ static void garp_attr_destroy_all(struct garp_applicant *app)
>  
>  static int garp_pdu_init(struct garp_applicant *app)
>  {
> +	int hlen = LL_RESERVED_SPACE(app->dev);
>  	struct sk_buff *skb;
>  	struct garp_pdu_hdr *gp;
>  
>  #define LLC_RESERVE	sizeof(struct llc_pdu_un)
> -	skb = alloc_skb(app->dev->mtu + LL_RESERVED_SPACE(app->dev),
> +	/* A tiny MTU must still leave room for one attribute. */
> +	skb = alloc_skb(max(READ_ONCE(app->dev->mtu), ETH_ZLEN) + hlen,
>  			GFP_ATOMIC);

[Severity: High]
Can the size passed to alloc_skb() still wrap here, and in the same
expression in mrp_pdu_init() in net/802/mrp.c, when dev->mtu is just below
2^32?

The max() only applies a lower bound, and a VLAN on top of a macsec device
appears able to end up with such an MTU. macsec_setup() in
drivers/net/macsec.c allows a macsec MTU of 0:

	dev->min_mtu = 0;

and vlan_newlink() in net/8021q/vlan_netlink.c then does an unsigned
subtraction, storing the result unchecked when IFLA_MTU is absent:

	max_mtu = netif_reduces_vlan_mtu(real_dev) ? real_dev->mtu - VLAN_HLEN :
						     real_dev->mtu;
	if (!tb[IFLA_MTU])
		dev->mtu = max_mtu;

With a macsec MTU of 0 to 3, the VLAN gets an MTU of 0xfffffffc to
0xffffffff. The register_netdevice() path does not seem to check this
against max_mtu.

If a second VLAN with the GVRP or MVRP flag is stacked on that VLAN, app->dev
is the device with the wrapped MTU:

	max(0xfffffffc, ETH_ZLEN) + hlen == hlen - 4

If the headroom fills the slab object, wouldn't skb_reserve() and
__skb_put() again move skb->tail past skb->end? skb_tailroom() would then be
negative, and the append helpers would write over skb_shared_info as
described in the commit message.

The commit message says "Always leave at least ETH_ZLEN bytes for the PDU",
which doesn't seem to hold in this case. This comes from reading the code and
was not reproduced at runtime.

Would it make sense to also apply an upper bound, for example clamping the
MTU to ETH_ZLEN..ETH_MAX_MTU before adding hlen, or to fix the underflow in
vlan_newlink() alongside this patch?

>  	if (!skb)
>  		return -ENOMEM;

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but is the Leave
message lost for good when garp_pdu_init() returns -ENOMEM here?

garp_pdu_append_attr() passes the error up, but garp_attr_event() in
net/802/garp.c ignores it in the leave case and then frees the attribute:

	case GARP_ACTION_S_LEAVE_EMPTY:
		garp_pdu_append_attr(app, attr, GARP_LEAVE_EMPTY);
		/* As a pure applicant, sending a leave message implies that
		 * the attribute was unregistered and can be destroyed. */
		garp_attr_destroy(app, attr);
		return;

If app->pdu is NULL and the GFP_ATOMIC allocation fails, nothing is queued
and no attribute is left for a later timer run to retry.

The GARP_ACTION_S_JOIN_IN case returns on failure in order to retry, and so
does MRP_TX_ACTION_S_LV in mrp_attr_event(). Should this case do the same?

>  
>  	skb->dev = app->dev;
>  	skb->protocol = htons(ETH_P_802_2);
> -	skb_reserve(skb, LL_RESERVED_SPACE(app->dev) + LLC_RESERVE);
> +	skb_reserve(skb, hlen + LLC_RESERVE);

[Severity: Medium]
This isn't a bug introduced by this patch, but can GARP and MRP queue PDUs
larger than the device MTU?

garp_pdu_init() and mrp_pdu_init() use dev->mtu only as an allocation size.
The split decision in garp_pdu_append_attr() depends on skb_tailroom():

	len = sizeof(*ga) + attr->dlen;
	if (skb_tailroom(app->pdu) < len)
		goto queue;

The same applies to mrp_pdu_append_msg_hdr(), mrp_pdu_append_vecattr_hdr()
and mrp_pdu_append_vecattr_event() in net/802/mrp.c.

__alloc_skb() places skb_shared_info at the end of the rounded slab object,
so skb_tailroom() includes the rounding slack. With an MTU of 1500 and an
hlen of 16 on a typical x86_64 build, about 1712 bytes remain after the
headroom. Roughly 375 or more registered VLAN IDs would then give a GVRP PDU
over 1500 bytes before the split check fires.

igmpv3_newpack() in net/ipv4/igmp.c and the MLD code in net/ipv6/mcast.c cap
the payload right after reserving the headroom:

	skb_reserve(skb, hlen);
	skb_tailroom_reserve(skb, mtu, tlen);

Could the GARP and MRP init functions do something similar?

[ ... ]

> diff --git a/net/802/mrp.c b/net/802/mrp.c
> index 160a3b14569cb..2d7a1d8678ac5 100644
> --- a/net/802/mrp.c
> +++ b/net/802/mrp.c
> @@ -308,17 +308,19 @@ static void mrp_attr_destroy_all(struct mrp_applicant *app)
>  
>  static int mrp_pdu_init(struct mrp_applicant *app)
>  {
> +	int hlen = LL_RESERVED_SPACE(app->dev);
>  	struct sk_buff *skb;
>  	struct mrp_pdu_hdr *ph;
>  
> -	skb = alloc_skb(app->dev->mtu + LL_RESERVED_SPACE(app->dev),
> +	/* A tiny MTU must still leave room for one attribute. */
> +	skb = alloc_skb(max(READ_ONCE(app->dev->mtu), ETH_ZLEN) + hlen,
>  			GFP_ATOMIC);

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but what happens
when a PDU built in this buffer has exactly enough room left for a
VectorAttribute header and none for its event byte?

mrp_pdu_append_vecattr_hdr() in net/802/mrp.c only checks for the header and
the first value, which is 4 bytes for MVRP:

	if (skb_tailroom(app->pdu) < sizeof(*vah) + attrlen)
		return -1;
	vah = __skb_put(app->pdu, sizeof(*vah) + attrlen);
	put_unaligned(0, &vah->lenflags);

If exactly 4 bytes remain, this succeeds and uses all of them. The next check
in mrp_pdu_append_vecattr_event() then fails, and the header is not rolled
back:

	if (!pos) {
		if (skb_tailroom(app->pdu) < sizeof(u8))
			goto queue;

mrp_pdu_queue() ignores the return values of its mrp_pdu_append_end_mark()
calls, which also fail because no tailroom is left.

Does this send a PDU that ends in a zero-length VectorAttribute with no end
marks? With an MTU of 1500 and an hlen of 16 on a typical x86_64 build, 341
non-consecutive VLAN IDs would leave exactly 4 bytes, and the next one would
trigger it.

The attribute itself is retried in a new PDU through goto again, so only the
PDU at the split point is malformed. Could mrp_pdu_append_vecattr_hdr() also
require room for the event byte before adding the header?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225190436.809863-1-love09010224%40uos.ac.kr
