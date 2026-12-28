Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461131;
	b=tE3agE3L6B5/zfGXX0qoJpJYQY2m4+we3tMZzoRElDF3iamaFLA0XMBbax5Lj939R/Sp
	 MMm93Rk5unrSt/kTuLettpqXQjppLyjQWc78Aw4xzuEhYcnTqnl/jTaFLcwnlzBr6kCFy
	 yRt97a08tqCn+5Z+9hxvutjoDFaXbh8xRrY+Xe0TTJeRzZ8b07sS/+kB0mpGrKukH/Wl4
	 4RqEEguRzyAsIlXYZ4toMrE3t4A9iKD1hFk68qjQ+ku9mn4ycU6fwEKclzHW4QLhQFkUB
	 uVqJg8VMkWpMmNrGr8WKXSzguB6jJIpXUwOmVUR5EKglL7gQ0jwaek6E+3mc/Bb8Mtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461131;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kdmquPEPiDrrCcvbTifsVq0kNeHCz1evKooiwrvvCmc=;
	b=eTn3AYEV+OJP7qf8ukT8M/ve02UJ6pD8/vR2ZpMAj2mcLMAnwSptKs05HpAwY+uoV1WW
	 W0VY5IEsf4jJRrK77ulnR74S//kGwInj3IChFZRKq2RXcwjMyjJynN7QlIkeR65ncCh4U
	 WFmCatPHJZxBd1AkM2/rEXjYKzJPkqzm9NyvEmbaGFl1vd7a81ZiR9XEd1xGH6oOuIgyL
	 vvnZ2rjGTiMuh5HPxpvK+Qb5VKA9V3mhCGisb+mcNU2kiAgGPztzT4eSGY/4FivRmsU4V
	 lI/ar3DV3tFgfEyOW4ddj9UFvW0hxwkQ1rMRKfYo+/Wxt7niLQOsOMw2Gw0rylRbJhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4VvcVV3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F40A606A31F;
	Mon, 28 Dec 2026 12:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4VvcVV3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9531F000D9;
	Mon, 28 Dec 2026 12:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461130;
	bh=kdmquPEPiDrrCcvbTifsVq0kNeHCz1evKooiwrvvCmc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z4VvcVV3LjfB2pjFhUak1Vb+067wX8jsS206vXyHhqbqI7IEm0b6NBrw6n8/jN7gc
	 UOe86tT9VwSG8iwv5yiafqqQryiIZ4z/MdUWiw5tYA6nCldKZn/OczIDzVAC4k3bJa
	 zkKk+bpqkWLFxWeSMbwIXM46P5Z5mJtPGT6CJ03txiNZpSCqpppggGtb7knKNICioA
	 dhBlj3UdwbCtDXVldiWUmP7l2Bu7/Ya54wIhZeqr1/6vVlqAORHaCd8UUYNxcpSSIM
	 gEztrm745aLxTCctpc0yIFhc0UPpOAaY/l4ArKhtNhxUSWIW5d++xDbKoMeDA3oyE7
	 4UiWuzDHLQA3g==
Subject: Re: [PATCH net 1/3] esp6: fix uninitialized esp header pointer in
 crypto offload
From: netdev-bot+sashiko@kernel.org
To: yuehaibing@huawei.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, sd@queasysnail.net, yumike@google.com,
 netdev@vger.kernel.org, ipsec@lists.linux.dev
Date: Mon, 28 Dec 2026 12:32:09 +0000
Message-ID: <179846112964.179043.6787146969632257615@kernel.org>
In-Reply-To: <20261224123757.3782888-2-yuehaibing@huawei.com>
References: <20261224123757.3782888-2-yuehaibing@huawei.com>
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

Critical: 0 (1) · High: 2 (3) · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] At this commit, esp6_xmit() reaches esp6_output_udp_encap() with
  a valid pointer.
- [High] At this commit, esp6_xmit() writes only esph->spi through the
  advanced ESP header pointer.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  esp6_xmit() derives the IV from the wrong sequence number for…
- [High] This problem wasn't introduced by this patch, but esp6_xmit()
  skips esp6_output_head() when hw_offload is true and the skb is GSO,…
- [High] This problem wasn't introduced by this patch, but IPv6 ESP-in-
  UDP packets sent through crypto offload carry a zero UDP checksum.
- [High] This problem wasn't introduced by this patch, but an IPv6
  ESPINTCP SA with crypto offload that falls back to software in…
- [Medium] This problem wasn't introduced by this patch, but
  esp6_output_head() calls esp6_output_encap() before checking…

--

esp6: fix uninitialized esp header pointer in crypto offload

This commit initializes esp.esph in esp6_xmit() before calling
esp6_output_head(), so the encapsulation helpers no longer write through an
uninitialized pointer. It also keeps the pointer advanced by
esp6_output_head() instead of overwriting it with ip_esp_hdr(skb).

> diff --git a/net/ipv6/esp6_offload.c b/net/ipv6/esp6_offload.c
> index ca947cb94fb78..d70895aea4cee 100644
> --- a/net/ipv6/esp6_offload.c
> +++ b/net/ipv6/esp6_offload.c

[ ... ]

> @@ -340,6 +341,8 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
>  	esp.plen = esp.clen - skb->len - esp.tfclen;
>  	esp.tailen = esp.tfclen + esp.plen + alen;
>  
> +	esp.esph = ip_esp_hdr(skb);
> +

[Severity: Medium]
This is a pre-existing issue, but can the encapsulation header be written
into header bytes that are still shared with a clone?

esp.esph points at the real packet header here, and esp6_output_head() in
net/ipv6/esp6.c calls esp6_output_encap() before it looks at skb_cloned() or
reaches skb_cow_data():

	if (x->encap) {
		int err = esp6_output_encap(x, skb, esp);
		...
	}
	...
	if (!skb_cloned(skb)) {

If the egress skb was cloned earlier, for example by a tc mirred mirror
action in tcf_mirred_to_dev(), the UDP or ESPINTCP header written by
esp6_output_udp_encap() or esp6_output_tcp_encap() would also show up in the
clone.

The ordering dates from commit 0146dca70b87 ("xfrm: add support for UDPv6
encapsulation of ESP"), and is shared with the regular esp6_output() path and
with IPv4 esp_output_head().

>  	if (!hw_offload || !skb_is_gso(skb)) {

[Severity: High]
This isn't a bug introduced by this patch, but what builds the UDP header in
esp6_xmit() when hw_offload is true, the skb is GSO and x->encap is set?

This condition is false in that case, so esp6_output_head() is skipped. The
ESP header is then written into the space esp6_init_state() reserved for the
UDP header, and no UDP header is sent.

This can be reached on a device advertising both NETIF_F_HW_ESP and
NETIF_F_GSO_ESP, such as netdevsim, when a TCP GSO skb matches the SA.

IPv4 esp_xmit() has an extra test for this:

	if (!hw_offload || !skb_is_gso(skb) || (hw_offload && encap_type == UDP_ENCAP_ESPINUDP)) {

For UDP encapsulation this is resolved later in the series by "esp6: fix IPv6
ESP UDP encapsulation crypto offload".

>  		esp.nfrags = esp6_output_head(x, skb, &esp);

[Severity: High]
Now that esp.esph is valid, does this call corrupt the destination MAC
address for an SA with encap espinudp and crypto offload?

esp6_output_udp_encap() in net/ipv6/esp6.c ends with an unconditional write:

	*skb_mac_header(skb) = IPPROTO_UDP;

On this path __dev_queue_xmit() has already called skb_reset_mac_header(), so
mac_header points at the Ethernet header:

__dev_queue_xmit()
  skb_reset_mac_header(skb)
  validate_xmit_xfrm()
    esp6_xmit()
      esp6_output_head()
        esp6_output_encap()
          esp6_output_udp_encap()

The first byte of the destination MAC would become 0x11, while
ipv6_hdr(skb)->nexthdr stays IPPROTO_ESP as set by esp6_gso_encap(). The
reproducer in the commit message appears to hit this.

IPv4 guards the write in esp_output_udp_encap():

	if (!xo || encap_type != UDP_ENCAP_ESPINUDP)
		*skb_mac_header(skb) = IPPROTO_UDP;

and sets ip_hdr(skb)->protocol in esp_xmit() instead.

This is resolved later in the series by "esp6: fix IPv6 ESP UDP encapsulation
crypto offload". Could the two changes be combined or reordered so that this
commit is correct on its own?

[Severity: High]
This is a pre-existing issue, but where does the outer UDP checksum get
filled in for IPv6 ESP-in-UDP packets sent through crypto offload?

esp6_output_udp_encap() sets uh->check = 0 and relies on
esp_output_encap_csum() to compute it after encryption. That helper is only
called from esp6_output_tail() and esp_output_done().

With hw_offload set, esp6_xmit() returns before esp6_output_tail():

	if (hw_offload) {
		...
		xo->flags |= XFRM_XMIT;
		return 0;
	}

Nothing asks the device to generate the checksum either. For example,
ixgbe_ipsec_tx() passes no information about an outer UDP header.

By default, Linux receivers drop these packets in __udp6_lib_rcv():

	if (!uh->check && !udp_get_no_check6_rx(sk))
		goto report_csum_error;

The problem is still present at the end of the series, where it also extends
to the software fallback. "esp6: fix IPv6 ESP UDP encapsulation crypto
offload" stops writing IPPROTO_UDP through skb_mac_header() on this path, but
esp_output_encap_csum() still tests that byte:

	if (*skb_mac_header(skb) == IPPROTO_UDP) {

Should such SAs be refused unless the driver can generate the checksum, and
should esp_output_encap_csum() use a different test for UDP encapsulation?

>  		if (esp.nfrags < 0)
> @@ -348,13 +351,13 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
>  
>  	seq = xo->seq.low;
>  
> -	esp.esph = ip_esp_hdr(skb);
> -	esp.esph->spi = x->id.spi;
> +	esph = esp.esph;
> +	esph->spi = x->id.spi;
>  
>  	skb_push(skb, -skb_network_offset(skb));
>  
>  	if (xo->flags & XFRM_GSO_SEGMENT) {
> -		esp.esph->seq_no = htonl(seq);
> +		esph->seq_no = htonl(seq);

[Severity: High]
Is esph->seq_no left uninitialized in esp6_xmit() for a non-GSO packet on an
SA with x->encap set?

esph now points past the encapsulation header. The spi field is written
through it unconditionally, but seq_no is only written when XFRM_GSO_SEGMENT
is set.

The earlier store in esp6_gso_encap() went to the un-advanced position:

	esph->seq_no = htonl(XFRM_SKB_CB(skb)->seq.output.low);

With UDP encapsulation, those bytes have since been overwritten by the UDP
header. The relocated seq_no would then hold stale skb contents, which are
sent on the wire or authenticated by the software fallback.

The regular esp6_output() path writes seq_no unconditionally after
esp6_output_head(), and IPv4 esp_xmit() has an extra store for offloaded UDP
encapsulation.

For UDP encapsulation this is resolved later in the series by "esp6: fix IPv6
ESP UDP encapsulation crypto offload".

>  
>  		if (!skb_is_gso(skb))
>  			xo->seq.low++;

[Severity: Critical]
This isn't a bug introduced by this patch, but can esp6_xmit() reuse an IV
for software-encrypted GSO segments?

xo->seq.low is incremented here, and esp.seqno is then built from the
incremented value rather than from the saved seq:

	esp.seqno = cpu_to_be64(xo->seq.low + ((u64)xo->seq.hi << 32));

A segment whose ESP header carries sequence number N is encrypted with the IV
for N+1. If the last segment of a GSO train has sequence number e:

last GSO segment:
  esph->seq_no = e
  xo->seq.low++
  esp.seqno = e + 1

next non-GSO packet on the same SA:
  xo->seq.low = e + 1, from xfrm_replay_overflow_offload()
  XFRM_GSO_SEGMENT is clear, so there is no increment
  esp.seqno = e + 1

esp6_output_tail() copies esp->seqno into the IV, and seqiv_aead_encrypt()
only XORs it with a fixed per-key salt. For AES-GCM and other counter-mode
AEADs, this looks like nonce reuse under the same key.

This doesn't need UDP encapsulation or an offload device, since
xfrm_dev_offload_ok() also accepts plain software SAs. The hardware path
returns before esp.seqno is used.

IPv4 esp_xmit() uses the saved value:

	esp.seqno = cpu_to_be64(seq + ((u64)xo->seq.hi << 32));

Should IPv6 do the same, while making sure seq.hi is right when the low word
wraps? The code is unchanged at the end of the series.

[Severity: High]
This is a pre-existing issue, but can the software fallback at the end of
esp6_xmit() lead to a NULL pointer dereference for an ESPINTCP SA configured
with crypto offload?

The fallback is taken when the device lacks NETIF_F_HW_ESP, for example after
esp-hw-offload is turned off with ethtool, or when x->xso.dev != skb->dev. If
encryption then completes synchronously:

esp6_xmit()
  esp6_output_tail()
    esp_output_tail_tcp()
      xfrm_trans_queue_net(..., esp_output_tcp_encap_cb)

The queued callback in net/ipv6/esp6.c does:

	struct dst_entry *dst = skb_dst(skb);
	struct xfrm_state *x = dst->xfrm;

xfrm_output_one() has already popped the xfrm dst by this point, and
__dev_queue_xmit() drops the dst entirely on devices with
IFF_XMIT_DST_RELEASE, so dst can be NULL.

If the dst was kept, dst->xfrm is NULL and esp6_find_tcp_sk() would fault
reading x->encap.

Before this patch the uninitialized esp.esph would normally fault first, and
execution can now reach the callback.

The hardware path also looks wrong for ESPINTCP. esp6_xmit() returns 0 and
the frame goes straight to the netdev instead of through the TCP socket, with
esph->seq_no unwritten for non-GSO packets.

This is still present at the end of the series, which only handles
UDP_ENCAP_ESPINUDP. Would it make sense to reject ESPINTCP with crypto
offload when the state is added, or to pass the xfrm_state to the callback
without relying on skb_dst()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224123757.3782888-1-yuehaibing%40huawei.com
