Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338566;
	b=dUOJbS2TquuO6dro5075sbjPB3K44phcSDNnbh3YQLr8swZyO/Sg7lVmv0yNGEPbGpuR
	 mLu45OrhWqpvw9wbVtxGS4Bv4cFPP/lK1V1zv1TWrWLtN5DFxBDLYX151d2DoJMAh/jMm
	 aguV8Vcxw57XCRDLWwAOZtdhoDw8JOtbh+4KKxKwghd0ZXJW5G/qMStK4ToWTTZXIUcf6
	 GnSieNlWaEFmC/CnlrtpbYGGBPGyONLN+4iXR3EsgurwP7sCWS22U6KWq5u+NRM15CZaC
	 PIKdiIh5Ek8leEvhwSDBNBofWrRD5NeWGHyBZn00HA+n70VprS1dj46Zg82e+GlyQGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338566;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=19C3nAupwN/jjM97HnIy2UpavzyB7Z6qbM9aDe2PDR8=;
	b=Y/TAKAIIp+YGyTJoj1Fmm2hyv335lvxfw0p8jvV08WcAMlEEExQPXFCskFsn+H0Io2bM
	 bSSo+7HimwIw7Uo7t2TBi2YOTXusziJXxILM8jqQoFMBdE7+2bWT/QaNR7eAhwBDgB+14
	 FplxfNKPpzgfTlslf2vQss0ZrjYLFMD9ayeuiIbpAmG3LvP5+fYSFc63o1TcAdGtH1MQI
	 QVADrR9jcbIe43oB8YWI3eqFRuYnxtHZxLX9GGJbwsmVF5jxVAwFRrr4JLQiKQhi3EQgp
	 Nz35zVuyLiI2SmlA6Wd+MDwEeXGoUYna5gG/4XUqSancG1zKjzx7uwuceKOlUpfh1XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmajcPSf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7365E606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmajcPSf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9A5A1F00936;
	Tue, 15 Dec 2026 12:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338566;
	bh=19C3nAupwN/jjM97HnIy2UpavzyB7Z6qbM9aDe2PDR8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BmajcPSfrGi9OarNF8Y0bJ5mByRl5FZURmHqe520P7YkK06NxQmO2L7n7kHyB8kT7
	 /CfsaPhl6XF4GhBD1NJE8yAZwg/Imtp4SdK/56LzYMSrkUihvQZ61yZ/IfGmDGbEVC
	 uRH5NvhLmtGO0hD+vqimzUJvuDogVEsqQ5fNUeXE1bhXQXMh+olkgonWSJaB51TGOU
	 wvw9CiG3D7Ljx8S1kyfwcyH2wS4kLXISPCODNkst4VuucpoWAN76miHkRr6Mphyy+X
	 1jq9Qq9NSSf+7Xy/j6JKMQp0OfHD1x8/mC+Jytr7LLds7iQefIpojoO6Mdd8etHwlz
	 NXZge5dL2UCCQ==
Subject: Re: [PATCH net] udp: clear stale IP options in __udp4_lib_err_encap()
From: netdev-bot+sashiko@kernel.org
To: malhyuk97@gmail.com
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com,
 davem@davemloft.net, dsahern@kernel.org, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org
Date: Tue, 15 Dec 2026 12:42:45 +0000
Message-ID: <179733856535.3136.8045044796518801360@kernel.org>
In-Reply-To: <20261211115456.3306831-1-malhyuk97@gmail.com>
References: <20261211115456.3306831-1-malhyuk97@gmail.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] udp: __udp4_lib_err_encap() leaves network_header shifted
  across gue_err()
- [Low] The commit message describes the triggering path loosely and
  leaves out part of what the patch fixes.

--

udp: clear stale IP options in __udp4_lib_err_encap()

The patch saves IPCB(skb)->opt and zeroes it in __udp4_lib_err_encap()
while the network header points at the quoted IPv4 header in the ICMP
payload. It restores the options when the header is moved back. This
keeps the outer packet's option offsets from being applied to the quoted
header when a tunnel err handler queues a clone on a socket error queue.

> GUE hands the skb to the inner protocol's err_handler. For
> IPPROTO_ICMP that is ping_err(), which queues a clone with
> ip_icmp_error(). On recvmsg(MSG_ERRQUEUE) with IP_RETOPTS,
> __ip_options_echo() applies the outer srr/rr/ts offsets to the quoted
> header and takes an option length from there. That byte comes from
> the original sender, so up to 255 bytes get copied into the 40-byte
> optbuf on the stack in ip_cmsg_recv_offset().

[Severity: Low]

Is this description of the call chain accurate?

The err_handler for IPPROTO_ICMP is icmp_err(), from icmp_protocol in
net/ipv4/af_inet.c, not ping_err(). icmp_err() only calls ping_err()
after it checks a byte from the quoted data:

net/ipv4/icmp.c:icmp_err() {
    ...
	if (icmph->type != ICMP_ECHOREPLY) {
		ping_err(skb, offset, info);
		return 0;
	}
    ...
}

On this path icmph is skb->data + (iph->ihl << 2), which is the quoted
UDP header. So the type byte is the first byte of the UDP source port.
ping_err() then runs ping_supported() and ping_lookup() on the same
quoted UDP bytes.

Could the message describe this as
gue_err()->icmp_err()->ping_err()->ip_icmp_error()?

The message also covers only IP_RETOPTS. The stale options have a second
consumer, ip_cmsg_recv_opts(), which is used for IP_RECVOPTS:

net/ipv4/ip_sockglue.c:ip_cmsg_recv_opts() {
	if (IPCB(skb)->opt.optlen == 0)
		return;

	put_cmsg(msg, SOL_IP, IP_RECVOPTS, IPCB(skb)->opt.optlen,
		 ip_hdr(skb) + 1);
}

In the queued error clone, ip_hdr() is the quoted header. This copies up
to 40 bytes starting just past the quoted header, using the outer
packet's optlen. Nothing guarantees those bytes are inside the pulled
region or the received packet.

The memset of IPCB(skb)->opt in this patch zeroes optlen, so this read is
closed as well. Could the commit message mention the IP_RECVOPTS case
too, so stable backporters can see everything the patch fixes?

The code change itself looks correct for both consumers.

[ ... ]

> diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
> --- a/net/ipv4/udp.c
> +++ b/net/ipv4/udp.c
> @@ -892,6 +893,13 @@ static struct sock *__udp4_lib_err_encap
>  	/* Network header needs to point to the outer IPv4 header inside ICMP */
>  	skb_reset_network_header(skb);
>  
> +	/* IPCB(skb)->opt describes the options of the ICMP packet, not the
> +	 * quoted header we now point to. Hide them from the tunnel handlers,
> +	 * which may queue a clone of this skb on a socket error queue.
> +	 */
> +	memcpy(&opt, &IPCB(skb)->opt, sizeof(opt));
> +	memset(&IPCB(skb)->opt, 0, sizeof(opt));
> +
>  	/* Transport header needs to point to the UDP header */
>  	skb_set_transport_header(skb, iph->ihl << 2);
>  

[Severity: Medium]
Clearing IPCB(skb)->opt closes the option consumers, but does it leave
the underlying mismatch in place for everything else that reads
ip_hdr(skb)?

The network header stays on the quoted IPv4 header for the whole
function, including the call to __udp4_lib_err_encap_no_sk(). That is
where gue_err() runs. gue_err() moves the transport header back to the
ICMP header and then calls inet_protos[]->err_handler through
gue_err_proto_handler(), but the network header still points at the
quoted header.

Those err handlers are normally reached from icmp_socket_deliver(),
where ip_hdr(skb) is the outer header of the received ICMP packet,
and several of them depend on that:

net/ipv4/route.c:__ip_do_redirect() {
    ...
	__be32 old_gw = ip_hdr(skb)->saddr;
    ...
}

When this is reached through ipip_err(), icmp_err()->ping_err() or
tcp_v4_err() from gue_err(), old_gw is the source address of the
quoted packet rather than the router that sent the redirect, so the
rt->rt_gw4 != old_gw check rejects valid redirects.

The same applies elsewhere. tcp_v4_err() compares ip_hdr(skb)->ttl
against min_ttl using the quoted packet's TTL.
ip6_err_gen_icmpv6_unreach(), called from ipip6_err() and ipgre_err(),
builds the v4-mapped source address from the quoted sender. For the
clones queued by ip_icmp_error(), ip_recv_error() reports the quoted
source as the offender, and ip_cmsg_recv() takes IP_TTL, IP_TOS and
IP_PKTINFO from the quoted header instead of the ICMP packet.

Zeroing the options also drops the real options of the ICMP packet,
which would be perfectly valid for these handlers if ip_hdr(skb)
pointed at the outer header.

As far as I can tell, only the encap_err_lookup() callbacks need the
network header on the quoted header, and gue_err() does not read
ip_hdr(skb) itself. Would it work to call skb_set_network_header(skb,
network_offset) before __udp4_lib_err_encap_no_sk() instead? That
keeps ip_hdr(skb) and IPCB(skb)->opt consistent for the protocol err
handlers, and the save, clear and restore of the options would then
only be needed around the lookup callbacks, if at all.

Or is there a handler reached from gue_err() that relies on the moved
network header?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211115456.3306831-1-malhyuk97%40gmail.com
