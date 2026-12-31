Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721951;
	b=Kxk+d0UsUmAxr1eI3MSoMLdqQkxTVKymUApOiW4yt1whE73S8ZoiIci9iV54EIGbidYP
	 dvva9JBbXQdQP66RLF41BovWObfap3iCHSoNf9KIKVIJqn8uKGlon82XiXQYQEFr9qPBu
	 HurmtyMdyl/R1m6fvX2Ala8H+Zs+FfhyhBsqSuWO/OfHVh9cKuuvENtCDUpg2+1AmPhCH
	 w3ZplMnKs9tCgev63vLT4LuKzKzLnukBv8DXhumdran1+eCAIekm5ED3YoLfh+VNhwuZk
	 bAaxVsG297ZwpRo8aFGJ4ELX+sF+pHDgljP66uwesEZW89B4Dxbh7Ryj/BJaX23UcFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721951;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:CC:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=pSyn0ZOEi+GibuOBHtemU1NYbxaNTeouVz1bVjMMfjI=;
	b=s9jLr5N9YseppyTnrHOCuAllQmMnOg8+myg8h72hL6e1HTkgT+QZkNMZZlXBUGZKswgT
	 VmFfDP/mGCveS61enLLMGK839QEDZadZ9J4zy36OYqXFRH3SkT/vmVekKnuRU/ip9rpP6
	 JNm3y7gCUwpu2BXa9nS9JbVLLRZF0iAnWNPa3xylJ9fvwmfaS3jeng49idIm1N2G+zcX3
	 o5mhyfXQ+sI4tTTfW3I2lTsoX7lkVy+JENh9hzFEOjR2PnyFuFljMjXzSmvq5tkmHGPdt
	 O70EfwuATR/W4k2hy0y6yTVTDM0bFqM9ZlwqBMC3RkI8I9NjfWgPt7JN4e0MAN7632g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="J/D39AVR";
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5535606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5535606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=J/D39AVR
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=pSyn0ZOEi+GibuOBHtemU1NYbxaNTeouVz1bVjMMfjI=;
	b=J/D39AVRgtubqIOSdwq/mqHAKeSOkBzWO0VKbVHofT5f+ZVtY1E7PwgQMYcC+Ndw467lII4+N
	7I8/hvqN+hdehk7dXlNDv+jPah7TuoOB4zU7jV1avCgZaEajX2pQ33jcdWNjw29v47PPwhXN+Sd
	OLFm3TJ5Y4YGgJI+yJOS6bk=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4k0RmX0hL6zLlSk;
	Thu, 31 Dec 2026 20:57:16 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 4AF784059E;
	Thu, 31 Dec 2026 20:59:04 +0800 (CST)
Received: from [10.174.176.236] (10.174.176.236) by
 kwepemk100014.china.huawei.com (7.202.194.62) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 20:59:03 +0800
Message-ID: <ab7c8b4d-4132-4f3e-8fcc-5850afb8c70f@huawei.com>
Date: Thu, 31 Dec 2026 20:59:02 +0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Yue Haibing <yuehaibing@huawei.com>
Subject: Re: [PATCH net 1/3] esp6: fix uninitialized esp header pointer in
 crypto offload
To: <netdev-bot+sashiko@kernel.org>
CC: <steffen.klassert@secunet.com>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<sd@queasysnail.net>, <yumike@google.com>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>
References: <20261224123757.3782888-2-yuehaibing@huawei.com>
 <179846112964.179043.6787146969632257615@kernel.org>
Content-Language: en-US
In-Reply-To: <179846112964.179043.6787146969632257615@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk100014.china.huawei.com (7.202.194.62)

On 2026/12/28 20:32, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 (1) · High: 2 (3) · Medium: 0 (1) · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] At this commit, esp6_xmit() reaches esp6_output_udp_encap() with
>   a valid pointer.
> - [High] At this commit, esp6_xmit() writes only esph->spi through the
>   advanced ESP header pointer.
> 
> Pre-existing issues:
> - [Critical] This problem wasn't introduced by this patch, but
>   esp6_xmit() derives the IV from the wrong sequence number for…
> - [High] This problem wasn't introduced by this patch, but esp6_xmit()
>   skips esp6_output_head() when hw_offload is true and the skb is GSO,…
> - [High] This problem wasn't introduced by this patch, but IPv6 ESP-in-
>   UDP packets sent through crypto offload carry a zero UDP checksum.
> - [High] This problem wasn't introduced by this patch, but an IPv6
>   ESPINTCP SA with crypto offload that falls back to software in…
> - [Medium] This problem wasn't introduced by this patch, but
>   esp6_output_head() calls esp6_output_encap() before checking…
> 
> --
> 
> esp6: fix uninitialized esp header pointer in crypto offload
> 
> This commit initializes esp.esph in esp6_xmit() before calling
> esp6_output_head(), so the encapsulation helpers no longer write through an
> uninitialized pointer. It also keeps the pointer advanced by
> esp6_output_head() instead of overwriting it with ip_esp_hdr(skb).
> 
>> diff --git a/net/ipv6/esp6_offload.c b/net/ipv6/esp6_offload.c
>> index ca947cb94fb78..d70895aea4cee 100644
>> --- a/net/ipv6/esp6_offload.c
>> +++ b/net/ipv6/esp6_offload.c
> 
> [ ... ]
> 
>> @@ -340,6 +341,8 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
>>  	esp.plen = esp.clen - skb->len - esp.tfclen;
>>  	esp.tailen = esp.tfclen + esp.plen + alen;
>>  
>> +	esp.esph = ip_esp_hdr(skb);
>> +
> 
> [Severity: Medium]
> This is a pre-existing issue, but can the encapsulation header be written
> into header bytes that are still shared with a clone?
> 
> esp.esph points at the real packet header here, and esp6_output_head() in
> net/ipv6/esp6.c calls esp6_output_encap() before it looks at skb_cloned() or
> reaches skb_cow_data():
> 
> 	if (x->encap) {
> 		int err = esp6_output_encap(x, skb, esp);
> 		...
> 	}
> 	...
> 	if (!skb_cloned(skb)) {
> 
> If the egress skb was cloned earlier, for example by a tc mirred mirror
> action in tcf_mirred_to_dev(), the UDP or ESPINTCP header written by
> esp6_output_udp_encap() or esp6_output_tcp_encap() would also show up in the
> clone.
> 
> The ordering dates from commit 0146dca70b87 ("xfrm: add support for UDPv6
> encapsulation of ESP"), and is shared with the regular esp6_output() path and
> with IPv4 esp_output_head().
> 
>>  	if (!hw_offload || !skb_is_gso(skb)) {

Agreed.  esp6_output_head() calls esp6_output_encap() before checking
skb_cloned()/skb_header_cloned() and before skb_cow_data(), so a tc mirred
clone can observe the modified header.  This will be fixed in a separate patch
outside this series: make the header private before esp_output_encap()
(skb_cow_data() for cloned skbs, skb_cow_head() for header-cloned skbs) and
recompute esp->esph after a possible reallocation.

> 
> [Severity: High]
> This isn't a bug introduced by this patch, but what builds the UDP header in
> esp6_xmit() when hw_offload is true, the skb is GSO and x->encap is set?
> 
> This condition is false in that case, so esp6_output_head() is skipped. The
> ESP header is then written into the space esp6_init_state() reserved for the
> UDP header, and no UDP header is sent.
> 
> This can be reached on a device advertising both NETIF_F_HW_ESP and
> NETIF_F_GSO_ESP, such as netdevsim, when a TCP GSO skb matches the SA.
> 
> IPv4 esp_xmit() has an extra test for this:
> 
> 	if (!hw_offload || !skb_is_gso(skb) || (hw_offload && encap_type == UDP_ENCAP_ESPINUDP)) {
> 
> For UDP encapsulation this is resolved later in the series by "esp6: fix IPv6
> ESP UDP encapsulation crypto offload".
> 
>>  		esp.nfrags = esp6_output_head(x, skb, &esp);

Agreed.  With hw_offload && skb_is_gso() && x->encap set, the condition skips
esp6_output_head(), so the ESP header is written into the space reserved for
the UDP header and no UDP header is emitted.

I have split hardware GSO UDP encapsulation support out of this series and
deferred it for two reasons: it depends on the unresolved hardware outer UDP
checksum policy (the hardware path currently emits a zero checksum, which
IPv6 receivers drop by default, and no in-tree driver has been confirmed to
generate it), and the GSO patch needs rework for the GSO-specific issues
(not appending a software ESP trailer, accounting for the UDP header in
esp6_gso_segment(), and using complete per-segment lengths).
It will be reposted separately once the checksum policy is settled.

> 
> [Severity: High]
> Now that esp.esph is valid, does this call corrupt the destination MAC
> address for an SA with encap espinudp and crypto offload?
> 
> esp6_output_udp_encap() in net/ipv6/esp6.c ends with an unconditional write:
> 
> 	*skb_mac_header(skb) = IPPROTO_UDP;
> 
> On this path __dev_queue_xmit() has already called skb_reset_mac_header(), so
> mac_header points at the Ethernet header:
> 
> __dev_queue_xmit()
>   skb_reset_mac_header(skb)
>   validate_xmit_xfrm()
>     esp6_xmit()
>       esp6_output_head()
>         esp6_output_encap()
>           esp6_output_udp_encap()
> 
> The first byte of the destination MAC would become 0x11, while
> ipv6_hdr(skb)->nexthdr stays IPPROTO_ESP as set by esp6_gso_encap(). The
> reproducer in the commit message appears to hit this.
> 
> IPv4 guards the write in esp_output_udp_encap():
> 
> 	if (!xo || encap_type != UDP_ENCAP_ESPINUDP)
> 		*skb_mac_header(skb) = IPPROTO_UDP;
> 
> and sets ip_hdr(skb)->protocol in esp_xmit() instead.
> 
> This is resolved later in the series by "esp6: fix IPv6 ESP UDP encapsulation
> crypto offload". Could the two changes be combined or reordered so that this
> commit is correct on its own?

Agreed. The v2 patch no longer writes through skb_mac_header() on the
offload path, sets the outer IPv6 nexthdr to UDP, and writes esph->seq_no
at the advanced ESP header position. This only fixes the existing non-GSO
and software-fallback path; hardware GSO UDP encapsulation remains deferred
to a separate series.

> 
> [Severity: High]
> This is a pre-existing issue, but where does the outer UDP checksum get
> filled in for IPv6 ESP-in-UDP packets sent through crypto offload?
> 
> esp6_output_udp_encap() sets uh->check = 0 and relies on
> esp_output_encap_csum() to compute it after encryption. That helper is only
> called from esp6_output_tail() and esp_output_done().
> 
> With hw_offload set, esp6_xmit() returns before esp6_output_tail():
> 
> 	if (hw_offload) {
> 		...
> 		xo->flags |= XFRM_XMIT;
> 		return 0;
> 	}
> 
> Nothing asks the device to generate the checksum either. For example,
> ixgbe_ipsec_tx() passes no information about an outer UDP header.
> 
> By default, Linux receivers drop these packets in __udp6_lib_rcv():
> 
> 	if (!uh->check && !udp_get_no_check6_rx(sk))
> 		goto report_csum_error;
> 
> The problem is still present at the end of the series, where it also extends
> to the software fallback. "esp6: fix IPv6 ESP UDP encapsulation crypto
> offload" stops writing IPPROTO_UDP through skb_mac_header() on this path, but
> esp_output_encap_csum() still tests that byte:
> 
> 	if (*skb_mac_header(skb) == IPPROTO_UDP) {
> 
> Should such SAs be refused unless the driver can generate the checksum, and
> should esp_output_encap_csum() use a different test for UDP encapsulation?
> 
>>  		if (esp.nfrags < 0)
>> @@ -348,13 +351,13 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
>>  
>>  	seq = xo->seq.low;
>>  
>> -	esp.esph = ip_esp_hdr(skb);
>> -	esp.esph->spi = x->id.spi;
>> +	esph = esp.esph;
>> +	esph->spi = x->id.spi;
>>  
>>  	skb_push(skb, -skb_network_offset(skb));
>>  
>>  	if (xo->flags & XFRM_GSO_SEGMENT) {
>> -		esp.esph->seq_no = htonl(seq);
>> +		esph->seq_no = htonl(seq);


Agreed, this is a real gap.  The software fallback part is fixed in this
first patch: esp_output_encap_csum() now takes x and checks x->encap &&
x->encap->encap_type == UDP_ENCAP_ESPINUDP instead of reading the MAC header
byte.

The hardware offload path still returns before checksum calculation,
and netdevsim captures show UDP_CHECK=0x0000; no in-tree driver has been
confirmed to generate the IPv6 outer UDP checksum.

Could maintainers advise the intended policy?
  - generate the outer UDP checksum in software before handing the packet to
    hardware;
  - require an explicit driver capability before allowing AF_INET6 +
    UDP_ENCAP_ESPINUDP + crypto offload;
  - reject this combination for crypto offload
  - some other expected behavior.

The hardware offload zero-checksum behavior is pre-existing. This series
does not reject AF_INET6 + UDP_ENCAP_ESPINUDP + crypto offload; it keeps
the existing behavior and only fixes the software fallback checksum path.

> 
> [Severity: High]
> Is esph->seq_no left uninitialized in esp6_xmit() for a non-GSO packet on an
> SA with x->encap set?
> 
> esph now points past the encapsulation header. The spi field is written
> through it unconditionally, but seq_no is only written when XFRM_GSO_SEGMENT
> is set.
> 
> The earlier store in esp6_gso_encap() went to the un-advanced position:
> 
> 	esph->seq_no = htonl(XFRM_SKB_CB(skb)->seq.output.low);
> 
> With UDP encapsulation, those bytes have since been overwritten by the UDP
> header. The relocated seq_no would then hold stale skb contents, which are
> sent on the wire or authenticated by the software fallback.
> 
> The regular esp6_output() path writes seq_no unconditionally after
> esp6_output_head(), and IPv4 esp_xmit() has an extra store for offloaded UDP
> encapsulation.
> 
> For UDP encapsulation this is resolved later in the series by "esp6: fix IPv6
> ESP UDP encapsulation crypto offload".
> 
>>  
>>  		if (!skb_is_gso(skb))
>>  			xo->seq.low++;
> 

Agreed.  The reworked patch writes esph->seq_no at the advanced ESP
header position for both GSO and non-GSO UDP encapsulation paths.

> [Severity: Critical]
> This isn't a bug introduced by this patch, but can esp6_xmit() reuse an IV
> for software-encrypted GSO segments?
> 
> xo->seq.low is incremented here, and esp.seqno is then built from the
> incremented value rather than from the saved seq:
> 
> 	esp.seqno = cpu_to_be64(xo->seq.low + ((u64)xo->seq.hi << 32));
> 
> A segment whose ESP header carries sequence number N is encrypted with the IV
> for N+1. If the last segment of a GSO train has sequence number e:
> 
> last GSO segment:
>   esph->seq_no = e
>   xo->seq.low++
>   esp.seqno = e + 1
> 
> next non-GSO packet on the same SA:
>   xo->seq.low = e + 1, from xfrm_replay_overflow_offload()
>   XFRM_GSO_SEGMENT is clear, so there is no increment
>   esp.seqno = e + 1
> 
> esp6_output_tail() copies esp->seqno into the IV, and seqiv_aead_encrypt()
> only XORs it with a fixed per-key salt. For AES-GCM and other counter-mode
> AEADs, this looks like nonce reuse under the same key.
> 
> This doesn't need UDP encapsulation or an offload device, since
> xfrm_dev_offload_ok() also accepts plain software SAs. The hardware path
> returns before esp.seqno is used.
> 
> IPv4 esp_xmit() uses the saved value:
> 
> 	esp.seqno = cpu_to_be64(seq + ((u64)xo->seq.hi << 32));
> 
> Should IPv6 do the same, while making sure seq.hi is right when the low word
> wraps? The code is unchanged at the end of the series.

Agreed.  This is fixed in a separate two-patch series: esp6 saves seq and
seq_hi before advancing xo->seq and uses the saved values for esp.seqno; the
IPv4 seq_hi wrap in esp_xmit() is fixed in the second patch.

> 
> [Severity: High]
> This is a pre-existing issue, but can the software fallback at the end of
> esp6_xmit() lead to a NULL pointer dereference for an ESPINTCP SA configured
> with crypto offload?
> 
> The fallback is taken when the device lacks NETIF_F_HW_ESP, for example after
> esp-hw-offload is turned off with ethtool, or when x->xso.dev != skb->dev. If
> encryption then completes synchronously:
> 
> esp6_xmit()
>   esp6_output_tail()
>     esp_output_tail_tcp()
>       xfrm_trans_queue_net(..., esp_output_tcp_encap_cb)
> 
> The queued callback in net/ipv6/esp6.c does:
> 
> 	struct dst_entry *dst = skb_dst(skb);
> 	struct xfrm_state *x = dst->xfrm;
> 
> xfrm_output_one() has already popped the xfrm dst by this point, and
> __dev_queue_xmit() drops the dst entirely on devices with
> IFF_XMIT_DST_RELEASE, so dst can be NULL.
> 
> If the dst was kept, dst->xfrm is NULL and esp6_find_tcp_sk() would fault
> reading x->encap.

Agreed. Since the earlier esp.esph fix can expose the software fallback path,
the esp_output_tcp_encap_cb() fix will be kept in this series as a prerequisite,
so this commit does not make the NULL dereference reachable. The hardware
ESPINTCP path remains pre-existing and is left unchanged here.

> 
> Before this patch the uninitialized esp.esph would normally fault first, and
> execution can now reach the callback.
> 
> The hardware path also looks wrong for ESPINTCP. esp6_xmit() returns 0 and
> the frame goes straight to the netdev instead of through the TCP socket, with
> esph->seq_no unwritten for non-GSO packets.
> 
> This is still present at the end of the series, which only handles
> UDP_ENCAP_ESPINUDP. Would it make sense to reject ESPINTCP with crypto
> offload when the state is added, or to pass the xfrm_state to the callback
> without relying on skb_dst()?

The hardware ESPINTCP path (frame sent directly to the netdev instead of
through the TCP socket) is pre-existing and is left unchanged here; it will
be handled in a separate follow-up. This series only handles UDP_ENCAP_ESPINUDP.

pw-bot: cr
