Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590897;
	b=l4rXhCO/PbUc4pb4gA7ZkVtxj632+JBJpTZav9xcE/bNJoq8V1Esat4Tbs6JAHvvaKNZ
	 e+sZ+w6PYb6+jZ40oRzKvaFw4LOAXl8g/1G0OTcPWPoE65k8X5dsxGPhQF9eifbw2XVLu
	 MPMDXqocfBShb86C6cACahhEMtaVtAosb4IRLgH7YoWd6gsrgdLCwlvXFYKlTNkRM9UgS
	 LFpeNL38PcX8HoBCNQ+K8TnNG57Q0EJB/eADKFRCzEfz1birTX9Soh1T/PiQiIyorkglF
	 SoHzh3AwdQ4cyJHAqD7ObYJWtCwG/6d7PYvlS35KnfGiGr8K/SXxrc7iFPIO4+NgnmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590897;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kxQgGL31mad4Rw5sJMddky5NG7TVgeAt6AUFIfoDX3U=;
	b=rxIfrl146+im9H6+lsm7Y2PCtUapy18PJKupXJCAAL/1zByPTz4Ef+IJAsbl1YqfwACh
	 alghmRx9JVuTNSyi9U+9YCjn8ifD/+ONM5RSy7tuehAoPfkAXFcP6hoQkr1EtLabKe6tA
	 E0XYnVC3/HHEimA6ZDOWYjMRF0L4kYPsiE1M8WtOoLcwdZn7MYvZrcIq5zoF1vtoKE/vo
	 GPM3LmYqGBoyir47rhZQpTIvB0GLONbFrzQGjCTZONRkkS87Mw9p9QI8gvovLTrePSMb6
	 zY/7JhfWtKOkN6kQWDwv0Lkk5suH3sQNBGi96bz8hQyl747dSS419FxCZX2wajZs/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEM5+lGG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E108606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEM5+lGG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29DE71F000DE
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590897;
	bh=kxQgGL31mad4Rw5sJMddky5NG7TVgeAt6AUFIfoDX3U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FEM5+lGGgmNCM4NMjFccvidQ4QICZ+6uks90B3vMxMzl9/OkxGwLvsMPQvQV+JjY3
	 hW6y1QvtNRDpr9bQNcQHSQ90OlhdLtbFJgo8ldEDjlZPXHAXaGEPJBAV2tCKncOnC/
	 WANvGRfhs7M9hzdSNp5uMhqgV3xTf34lB9Yjcmdq1QrO4LpsVcmHW14DCBWZL2G/wI
	 HmXaVsFdhBfUQ0I/zpvSeYHezO6lWiHNrIRqHuO4BQvwoLoLQV3fvhGoMsTQ7776eQ
	 4mFKUzh+f1HJI5KmawMmQ40ueGhfxbM5uhV+s9O+Kv/+mUhl2HBrOTPYwK6uquXXFZ
	 kC5ICX2yiUT+w==
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-502576c8b06so729197fac.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:48:17 -0800 (PST)
X-Gm-Message-State: AB4q+uHbnB2DNTKrDiNOhvsbxHCBNcX/BdysqOhE6J4gD6+f7GLDwU8L
	9dm3YAlnLJXqGwjsfVXAsy6mtJRigOlO4r/BcVKcrxeLkrfQ+sryycgcyt2phsLjQcXgQ0oOg9E
	yHHSX+AWfwssx6J1RsPgCsVfFSsTteuo=
X-Received: by 2002:a05:6870:80c7:b0:50a:e93f:94f5 with SMTP id
 586e51a60fabf-50c8d07bedamr3822557fac.52.1797590896332; Fri, 18 Dec 2026
 02:48:16 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <705ffcbcce062ca2ec3bdcdd5f12d2ddcaeaf137.1797582746.git.julius@bairaktaris.de>
In-Reply-To: <705ffcbcce062ca2ec3bdcdd5f12d2ddcaeaf137.1797582746.git.julius@bairaktaris.de>
From: Eric Dumazet <edumazet@kernel.org>
Date: Fri, 18 Dec 2026 11:48:03 +0100
X-Gmail-Original-Message-ID: <CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com>
X-Gm-Features: Aa3M54pJ4xz2tqFO_wOUW_UN2ynRwZgMROvJxGTfC1m9YqqnIh-eBCx5KE6vTkI
Message-ID: <CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com>
Subject: Re: [PATCH net-next v8] ipmr: do not drop GSO packets that fit the
 MTU after segmentation
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, dsahern@kernel.org, idosch@nvidia.com, 
	willemb@google.com, willemdebruijn.kernel@gmail.com, kuniyu@google.com, 
	sdf.kernel@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 18 d=C3=A9c. 2026 =C3=A0 10:52, Julius Bairaktaris
<julius@bairaktaris.de> a =C3=A9crit :
>
> ipmr_prepare_xmit() drops a packet with DF set when skb->len exceeds the
> route MTU, without checking whether it is a GSO packet. A UDP multicast
> stream received with fraglist GRO or UDP GRO forwarding enabled is
> aggregated into GSO packets, and every aggregate is dropped with
> FragFails, while ip_forward() lets the same packets pass by checking
> skb_gso_validate_network_len(). Do the same for multicast routing. ip6mr
> has no such check and leaves GSO packets to ip6_output().
>
> Leave tunnel vifs (VIFF_TUNNEL) as they are: ip_encap() pushes the outer
> IPv4 header without setting up GSO state for it, so a GSO packet would no=
t
> be segmented correctly after encapsulation. DF GSO packets larger than
> the MTU keep being dropped on them, as before.
>
> On an IPQ8074 router with fraglist GRO on, a 10 Mbit/s stream of
> 1316-byte DF datagrams routed by igmpproxy loses 14.5 to 15.5% (n=3D3)
> and 0% with this change.
>
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> Changes in v8:
> - Target net-next and drop the Fixes: tag (Ido Schimmel).
> - Drop v7 patch 1 ("ipmr: set up GSO state for tunnel vifs") and do not
>   apply the GSO exception to tunnel vifs, which keep today's behaviour
>   (Ido Schimmel). The hosted Sashiko finding on v7 patch 1 (segmenting a
>   cloned skb before skb_cow()) goes with it.
> - Drop the Reviewed-by tags of Simon Horman and Eric Dumazet: the check
>   changed.
> - Rebase onto net-next, which now has "net: gso: segment length of
>   encapsulated GSO packets" (merge 0c1ccbf272cd).
> - Review: https://lore.kernel.org/netdev/20261201200302.GA2365323@shredde=
r/
> - v7: https://lore.kernel.org/netdev/cover.1795882892.git.julius@bairakta=
ris.de/
>
> For encapsulated GSO packets, such as a VXLAN multicast stream
> aggregated by GRO, this relies on skb_gso_validate_network_len()
> returning the real segment length, which that series made true; without
> it, the check passes such aggregates whose segments exceed the MTU.
>
> Tested in QEMU (KVM) on net-next (d3b2e59b37b1), 3 runs each: an MFC
> entry to a plain and a tunnel vif, 4000 1316-byte datagrams per arm from
> UDP_SEGMENT, fraglist GRO and UDP GRO forwarding, DF set and clear,
> software and device segmentation. net-next delivers none of the 6 DF
> arms on the plain vif; with this patch all 12 arms deliver all 4000
> there, and the tunnel vif receives the same as on net-next in every
> arm. VXLAN aggregates of TCP and UDP flows, forwarded unicast and
> through an MFC entry over a 1400-byte route: net-next passes 24 of 34
> cases and drops the 10 multicast cases whose segments fit; all 34 pass
> with this patch. The forwarding/ipmr selftest passes the same 20 of 22
> cases as on net-next.
>
> I used Claude (Anthropic) to help write these patches.
>
>  net/ipv4/ipmr.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
> index 9acbf922c4b51..4a4419a472b71 100644
> --- a/net/ipv4/ipmr.c
> +++ b/net/ipv4/ipmr.c
> @@ -1940,6 +1940,7 @@ static int ipmr_prepare_xmit(struct net *net, struc=
t mr_table *mrt,
>         struct rtable *rt;
>         struct flowi4 fl4;
>         int    encap =3D 0;
> +       unsigned int mtu;
>
>         vif_dev =3D vif_dev_read(vif);
>         if (!vif_dev)
> @@ -1972,7 +1973,10 @@ static int ipmr_prepare_xmit(struct net *net, stru=
ct mr_table *mrt,
>                         return -1;
>         }
>
> -       if (skb->len+encap > dst4_mtu(&rt->dst) && (ntohs(iph->frag_off) =
& IP_DF)) {
> +       mtu =3D dst4_mtu(&rt->dst);
> +       if (skb->len + encap > mtu && (ntohs(iph->frag_off) & IP_DF) &&
> +           (encap || !skb_is_gso(skb) ||
> +            !skb_gso_validate_network_len(skb, mtu))) {
>                 /* Do not fragment multicasts. Alas, IPv4 does not
>                  * allow to send ICMP, so that packets will disappear
>                  * to blackhole.

This matches what ip_exceeds_mtu() does for unicast, and
ip_finish_output_gso() validates the segment length again on the
way out, so the patch looks good to me.

Reviewed-by: Eric Dumazet <edumazet@google.com>

One question, not a blocker for this patch:

A few lines below, ip_decrease_ttl() only touches the head skb.

For SKB_GSO_FRAGLIST packets, skb_segment_list() only copies the
mac header (and tunnel header) from the head to the other
segments, and __udpv4_gso_segment_list_csum() only fixes
addresses and ports. Unless I am missing something, all segments
but the first one leave the router with their original TTL.

This is not new: unicast forwarding and non-DF multicast have the
same behavior today. But TTL matters more for multicast (vif
thresholds, and it is the only thing stopping a forwarding loop),
and this patch makes fraglist aggregates the common case for DF
senders.

Could you check the TTL of non-head segments on the wire in your
IPQ8074 / fraglist GRO setup? If confirmed, this should be fixed
in the fraglist segmentation path in a separate patch.

A fraglist GRO case in tools/testing/selftests/net/forwarding/
would also be nice as a follow-up, and could cover the TTL check.
