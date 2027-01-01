Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787959;
	b=AY7fnDU0j2gdHi9V7+41dMkdRRM8P65ebiZn95EWrmq8prPnhZ8dy2Jav/n4mWbQfKy6
	 0S3B/f6u/hIvaXsLR+BFaELWVhTk+BJ9pmJEFRA2uNgIboIOvIlo7spDtjW2mdJLepsCE
	 nej7X6K5s2ETSPP1rKzIDmS3ChmWIgclT6nPiLd/pIhJYgyGoL2Bf6Bol8oG98QiXY+Wu
	 BvneLaF2/We0MohttxrRyYBk5im6TZOxw7aMRvsywuxYhS25/0hpJPYhVVIxzRiG7tSPi
	 KlsvnOjfuV+wnx+8+R1Bzr3yfMhI8Acb2wSJ/s3mLhrIR1hukXF9IZlfIbPPGjZukDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787959;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=37Z877lGIIjQoXMZBHvAqaGFbdtRNSUTVsUhGIln0qg=;
	b=31KG+roOwOQQEzJDCsCP7K1XZIF7QFNl2QhUfuCJSTXEuD4nInsUH/LLVVLPuLo78ouW
	 kPuSWsHDj6wbgIctfxqUn5rIsgNcsi9CMbE/KbL4irVckOYch+mNtvLMYBYX/u88OxyDw
	 s0NN9RztNAgaGwcbUj6zEQfHab1bM6yjZnKXYS3exHEBcoLezdtZLOJWxTKNXYSJsACAF
	 sTaMg1LfS6K4QGECPjvtSc0TKdVLpDfl47xwn7EPJkTiawrfvauc15zEVuD8MH0KZmzNR
	 Ylij/XJrVuxxeoCeUqId+0VwRqf52ii2vRx1lb6RIAhpDm+oLI7EkFJuU/nP02YELZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRs56ADo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BED606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 07:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRs56ADo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3A01F000CA;
	Fri,  1 Jan 2027 07:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798787959;
	bh=37Z877lGIIjQoXMZBHvAqaGFbdtRNSUTVsUhGIln0qg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MRs56ADoP0OrPe9w+B/t4UhQXRNJUhL3w8HOBRqv+rUYjIir7A1AGbrPDU/ZyLzK7
	 q6jvYeG5RiuTKZZ+KE0lFBEK3AhUFwS0EglbicJrbrG3q9ojYrLCL+hBLvWXpj2qrC
	 qYxkhW4k8eCGeIfie18JBKTQGc6EAiyKE9WIBu1/yYlLvKRP9F396EjRzFlAJuMxmN
	 b6v6bUU3+OHiDUbY7oN9vktLw1zNEqc/RGeUEzfqC16TTkElcmPVrrYRKGUO85Ecg4
	 5vgeBd/wHi1qdOh70DP30oah2f+W5dEY6mC25RziKoG/TW4bD5wqwk+DH6aV/Fc/Hd
	 e1SRuYW7jpRog==
Subject: Re: [PATCH net v2] net: 802: fix out-of-bounds write in GARP/MRP PDUs
From: netdev-bot+sashiko@kernel.org
To: love09010224@uos.ac.kr
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 zhaoyz24@mails.tsinghua.edu.cn, netdev@vger.kernel.org
Date: Fri, 01 Jan 2027 07:19:18 +0000
Message-ID: <179878795863.2435140.932871542908007925@kernel.org>
In-Reply-To: <20261230041733.1521823-1-love09010224@uos.ac.kr>
References: <20261230041733.1521823-1-love09010224@uos.ac.kr>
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

Critical: 0 · High: 1 · Medium: 0 (4) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The commit message names the unchecked `real_dev->mtu -
  VLAN_HLEN` in vlan_newlink() (net/8021q/vlan_netlink.c:181) as the…
- [Low] The commit message claims an unprivileged trigger but leaves out
  two preconditions needed to assess it.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  garp_pdu_init() allows GARP PDUs that are too long for an 802.3 length…
- [Medium] This problem wasn't introduced by this patch, but
  garp_pdu_init() and mrp_pdu_init() use the MTU only as an allocation…
- [Medium] This problem wasn't introduced by this patch, but the headroom
  reserved in mrp_pdu_init() can exceed what the 16-bit skb header…
- [Medium] This problem wasn't introduced by this patch, but
  garp_attr_event() loses a leave notification when garp_pdu_init()…
- [Low] This problem wasn't introduced by this patch, but
  mrp_pdu_append_vecattr_event() can queue a PDU that ends in an…

--

net: 802: fix out-of-bounds write in GARP/MRP PDUs

This commit clamps the MTU used to size GARP and MRP PDU buffers to
ETH_ZLEN..ETH_MAX_MTU, so that a tiny or wrapped dev->mtu no longer leaves
the skb without room for the PDU. It also reads LL_RESERVED_SPACE() only once
in garp_pdu_init() and mrp_pdu_init(), so the reserved headroom matches what
was allocated.

> garp_pdu_init() and mrp_pdu_init() allocate dev->mtu bytes on top of
> LL_RESERVED_SPACE() and then reserve the headroom, but dev->mtu can be
> almost anything. A VLAN device accepts an MTU of 0, in which case only the
> rounding done by the slab allocator leaves room for the PDU. A VLAN on top
> of a macsec device with an MTU below VLAN_HLEN gets an MTU close to 2^32,
> because vlan_newlink() subtracts VLAN_HLEN without a check. The size then
> wraps around to slightly less than the headroom.
>
> If the headroom fills the slab object on its own, reserving it and adding
> the PDU header moves skb->tail past skb->end. From then on skb_tailroom()

[ ... ]

> skb_release_data() then follows the overwritten skb_shared_info and the
> kernel panics. An unprivileged user can trigger this from a user and
> network namespace.

[Severity: Low]
This isn't a bug in the code, but could the commit message spell out two more
preconditions for the unprivileged trigger?

The applicant is attached to the lower device, not to the VLAN that enables
GVRP or MVRP. For example, in net/8021q/vlan_mvrp.c:vlan_mvrp_request_join():

	return mrp_request_join(vlan->real_dev, &vlan_mrp_app,
				&vlan_id, sizeof(vlan_id), MVRP_ATTR_VID);

vlan_gvrp_request_join() in net/8021q/vlan_gvrp.c passes vlan->real_dev in
the same way. So a VLAN with an MTU of 0, or a VLAN on top of macsec, seems to
be affected only when a second VLAN with GVRP or MVRP enabled is stacked on
top of it.

The message also says the headroom must fill the slab object on its own, but
not which device configuration produces that headroom.

Would a sentence on the stacked topology and on the source of the large
needed_headroom be possible, so that the exposure can be judged without the
private reproducer?

> diff --git a/net/802/garp.c b/net/802/garp.c
> index de6b96bd425ac..9f42a9efb1f6b 100644
> --- a/net/802/garp.c
> +++ b/net/802/garp.c
> @@ -219,18 +219,23 @@ static void garp_attr_destroy_all(struct garp_applicant *app)
>  
>  static int garp_pdu_init(struct garp_applicant *app)
>  {
> +	int hlen = LL_RESERVED_SPACE(app->dev);
>  	struct sk_buff *skb;
>  	struct garp_pdu_hdr *gp;
> +	unsigned int mtu;
>  
>  #define LLC_RESERVE	sizeof(struct llc_pdu_un)
> -	skb = alloc_skb(app->dev->mtu + LL_RESERVED_SPACE(app->dev),
> -			GFP_ATOMIC);
> +	/* A tiny MTU must still leave room for one attribute, and a huge
> +	 * one must not make the size wrap around.
> +	 */
> +	mtu = clamp(READ_ONCE(app->dev->mtu), ETH_ZLEN, ETH_MAX_MTU);

[Severity: High]
Should the wrapped MTU also be prevented where it is created? The clamp closes
the out-of-bounds write in garp_pdu_init() and mrp_pdu_init(), but the
subtraction named in the commit message is unchanged in
net/8021q/vlan_netlink.c:vlan_newlink():

	max_mtu = netif_reduces_vlan_mtu(real_dev) ? real_dev->mtu - VLAN_HLEN :
						     real_dev->mtu;
	if (!tb[IFLA_MTU])
		dev->mtu = max_mtu;

A VLAN created without IFLA_MTU on a macsec device with an MTU of 0..3 still
registers with dev->mtu between 0xfffffffc and 0xffffffff, and other users of
dev->mtu see that value.

One of them is net/ipv6/mcast.c:mld_newpack():

	size = min_t(int, mtu, PAGE_SIZE / 2) + hlen + tlen;
	skb = alloc_skb(size, GFP_KERNEL);

Here the wrapped MTU becomes -4..-1 after the int cast, so the skb is
allocated with less than hlen + tlen bytes and no room for the headers.

If the headroom nearly fills the skb head object, can this path then hit
skb_over_panic()?

mld_newpack()
  skb_reserve(skb, hlen)
  ip6_mc_hdr()
    skb_put(skb, sizeof(struct ipv6hdr))

As an example, assume x86_64 with a 320-byte aligned skb_shared_info, hlen of
688 and tlen of 16. The size is then 700, the object has 704 usable bytes, and
only 16 bytes remain for the 40-byte IPv6 header.

The headroom looks selectable through rtnetlink, since netkit_new_link() in
drivers/net/netkit.c accepts any u16 value for IFLA_NETKIT_HEADROOM, and
macsec and VLAN devices on top inherit it. This path comes from reading the
code and was not reproduced.

vlan_dev_change_mtu() in net/8021q/vlan_dev.c has the same unchecked
subtraction, which makes its upper bound check ineffective when the macsec MTU
is below VLAN_HLEN:

	if (netif_reduces_vlan_mtu(real_dev))
		max_mtu -= VLAN_HLEN;
	if (max_mtu < new_mtu)
		return -ERANGE;

Could both places reject or saturate the subtraction when real_dev->mtu is
below VLAN_HLEN? That would not raise the minimum VLAN MTU, so the concern in
the commit message about rejecting working configurations would not seem to
apply. The lower clamp here would still be needed for an MTU of 0.

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
garp_pdu_init() in net/802/garp.c lead to PDUs that are too long for an 802.3
length field?

The upper bound here is ETH_MAX_MTU, and garp_pdu_append_attr() stops only
when skb_tailroom() runs out. The length is then written without a range
check:

garp_pdu_queue()
  llc_mac_hdr_init()
    eth_header()
      eth->h_proto = htons(len);

Once the LLC length reaches ETH_P_802_3_MIN (1536), receivers interpret the
field as an EtherType and do not hand the frame to LLC, so the registrations
in it are lost.

This takes about 382 GVRP VLAN IDs in one PDU on one real device. It also
seems possible at an MTU of 1500, because slab rounding leaves about 1.7 KB of
tailroom.

Would limiting the GARP PDU length to ETH_DATA_LEN cover both the wrap-around
and the 802.3 format?

> +	skb = alloc_skb(mtu + hlen, GFP_ATOMIC);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
GARP and MRP PDUs grow past dev->mtu?

Both garp_pdu_init() in net/802/garp.c and mrp_pdu_init() in net/802/mrp.c use
the MTU only as an allocation size. The append helpers start a new PDU only
when the tailroom is exhausted, for example in garp_pdu_append_attr():

	len = sizeof(*ga) + attr->dlen;
	if (skb_tailroom(app->pdu) < len)
		goto queue;

mrp_pdu_append_vecattr_hdr() and mrp_pdu_append_vecattr_event() rely on
skb_tailroom() in the same way. __alloc_skb() exposes the slab rounding as
tailroom, so the split happens at the end of the slab object and not at the
MTU. garp_queue_xmit() and mrp_queue_xmit() then send the frame without a
length check.

At an MTU of 1500 this takes about 374 GVRP VLAN IDs, or about 300
non-consecutive MVRP VLAN IDs, in one PDU. Receivers that enforce the MTU
would drop the frame.

For GVRP, an attribute that has been appended twice reaches the QA state and
is not sent again until a received PDU changes its state.

Could the excess be reserved with skb_tailroom_reserve() and the helpers check
skb_availroom(), or could the PDU length be compared with the clamped mtu?

>  	if (!skb)
>  		return -ENOMEM;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but is a
leave notification lost when this allocation fails?

garp_attr_event() in net/802/garp.c ignores the result of
garp_pdu_append_attr() for GARP_ACTION_S_LEAVE_EMPTY and destroys the
attribute anyway:

	case GARP_ACTION_S_LEAVE_EMPTY:
		garp_pdu_append_attr(app, attr, GARP_LEAVE_EMPTY);
		/* As a pure applicant, sending a leave message implies that
		 * the attribute was unregistered and can be destroyed. */
		garp_attr_destroy(app, attr);
		return;

If app->pdu is NULL and alloc_skb() with GFP_ATOMIC fails in garp_pdu_init(),
no leave message is sent. Later transmit events cannot retry because the
attribute is gone, so the peer may keep forwarding the VLAN.

The join path in the same function and the leave path in mrp_attr_event() both
return early on failure so that the next event retries. Should this case do
the same?

[ ... ]

> diff --git a/net/802/mrp.c b/net/802/mrp.c
> index 160a3b14569cb..6f010304e73d2 100644
> --- a/net/802/mrp.c
> +++ b/net/802/mrp.c
> @@ -308,17 +308,22 @@ static void mrp_attr_destroy_all(struct mrp_applicant *app)
>  
>  static int mrp_pdu_init(struct mrp_applicant *app)
>  {
> +	int hlen = LL_RESERVED_SPACE(app->dev);
>  	struct sk_buff *skb;
>  	struct mrp_pdu_hdr *ph;
> +	unsigned int mtu;
>  
> -	skb = alloc_skb(app->dev->mtu + LL_RESERVED_SPACE(app->dev),
> -			GFP_ATOMIC);
> +	/* A tiny MTU must still leave room for one attribute, and a huge
> +	 * one must not make the size wrap around.
> +	 */
> +	mtu = clamp(READ_ONCE(app->dev->mtu), ETH_ZLEN, ETH_MAX_MTU);
> +	skb = alloc_skb(mtu + hlen, GFP_ATOMIC);

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but can
mrp_pdu_append_vecattr_event() in net/802/mrp.c queue a PDU that ends in an
incomplete VectorAttribute once this buffer fills up?

mrp_pdu_append_vecattr_hdr() checks for the vector header and the first value,
but not for the mandatory first event byte:

	if (skb_tailroom(app->pdu) < sizeof(*vah) + attrlen)
		return -1;

If exactly 4 bytes are left when a non-consecutive VLAN ID is added, the
header is appended with lenflags set to 0. The next check in
mrp_pdu_append_vecattr_event() then fails:

	if (!pos) {
		if (skb_tailroom(app->pdu) < sizeof(u8))
			goto queue;

mrp_pdu_queue() ignores the failure of both end marks, so the PDU ends with
00 00 followed by the VLAN ID. A receiver reads the zero header as an end mark
and the leftover VLAN ID as the start of another message.

The attribute itself is still sent, because the goto again path appends it to
a fresh PDU.

Could the check cover the header, the first value and one event byte before
anything is appended?

>  	if (!skb)
>  		return -ENOMEM;
>  
>  	skb->dev = app->dev;
>  	skb->protocol = app->app->pkttype.type;
> -	skb_reserve(skb, LL_RESERVED_SPACE(app->dev));
> +	skb_reserve(skb, hlen);
>  	skb_reset_network_header(skb);
>  	skb_reset_transport_header(skb);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
hlen in mrp_pdu_init() in net/802/mrp.c exceed what the 16-bit header offsets
can hold?

LL_RESERVED_SPACE() adds two unsigned short fields and rounds up, so it can
return 65536 or more. Both offsets in struct sk_buff are 16 bits wide:

	__u16			transport_header;
	__u16			network_header;

skb_reset_network_header() and skb_reset_transport_header() would then store a
truncated offset, for example 0, and warn once when CONFIG_DEBUG_NET is
enabled. No out-of-bounds access resulting from the truncated offsets was
demonstrated.

This looks reachable with a VLAN using MVRP on a netkit device created with
IFLA_NETKIT_HEADROOM of 65506 or more, since netkit_new_link() in
drivers/net/netkit.c accepts any u16 value. The MTU clamp does not affect it.

Would a limit on needed_headroom where it is configured, similar to
ip_tunnel_limit_headroom(), be the right place to handle this?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230041733.1521823-1-love09010224%40uos.ac.kr
