Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533873;
	b=oJO2sCeMHc2JSiLQrEh7XWEFLPwnm/29eFQxC8xftkCsZfcQmLt5L7ggurZVE+bfFj35
	 q93ZnQKuMbjFq0QedbSo9b1/qRO0Pai4I5ly5jllMgMdKNC4gUs5uPvjrR0oQ7Pv5KW/j
	 tZvzpdJ8pqymNiOkAl7Bhyvi09f1GmCqBn8prycqxp2LL4Rn9XuYv4/7CUI9Tap0c0thg
	 70tS+Lb/gQikK/GTxXFwbYe8bdeedFLlwGQzeGHZfAAG1xehmfRMzJdRCjpDjNcW1u6h8
	 3YatgthE0sYQrxedxKXZfoG3ZWNv73ufw3lLwBBi1/9xQGd4DT2TsWNvCOT5d0SWlGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533873;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mJVGAkFoPs4gAMYShURyS+uRQsLYxM9/3ZojE4alHYU=;
	b=yY7tN99HWQi2Eno4o7C5cVfk8eLsi37Yv7ipFT/dQjRx7D5ysHokWhPoMvWXMt5M3G36
	 iQqL7eS7rrWZM6wmrLmE92I0MHq+rwWFwqwUKRXxyYpLESggoHynXKC1KePwZWt9WcOX2
	 iEqg65Y6HsujnLMaYeOPhlMt92sGKnmerJgx9dxXu42U+2gMWKfUHQmk5l2m6S/cNtAmd
	 3btRJtIyzu9DugrsBoySGch58n5B4yyNTPS6TIauwy8iXM4nax+P1vs6yqvm6ybym7yqk
	 rpFAr/M+t+4D+37hbcWcVbp0n5fOuHgWhxdNmIsscwndn1+zMH6in+eYPmgJ2l+7DrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVWoVPKN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B5E606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVWoVPKN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55C3D1F000DA
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 18:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533873;
	bh=mJVGAkFoPs4gAMYShURyS+uRQsLYxM9/3ZojE4alHYU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YVWoVPKNEAYYw7MfyvA1N0R+sQy2UKTm2mH9DbQ3C7KvcFoFe0Mmqp4DDOSzQAb6l
	 B+R99hF4lxvwYPWHn52M/BYuS1BBo4xTF2g8XiwuAUng02q0gHrcYxUINO2sXIX8s6
	 e0w0OfR5d7+2231YbK5gEIseLyA/fd4Siru8Q6u4wDhxIwOJ+porRKqLhyzXDcbwy6
	 BrX7cxpKTpWVpK+i/hiBmT/8FFWPW0/04j73nGbfs3v3C+DArlu+1VgdGw/FGFQq9E
	 CMWxtO2bpLdYqGQTEhGUyaQi5XnGgAg4SHfUCr+JQ56SS0rTjRThAQ0Amh9164bu9a
	 HFqbXwbrF+y3w==
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4b190cdc9feso756286b6e.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 10:57:53 -0800 (PST)
X-Gm-Message-State: AB4q+uHZcfidV4ZoBkSecrTkxIpiPlgenInK6rOYnoWZJxYXbmg8PBVA
	jj4iF0ET6uGkrmvnbpK829SkWTN8uT9u/gCwTJk99nKfDYJLwYVAd8zlpucRjED3yutHHeQGKL8
	5yq8Q1GSmbyjCjZh8AByMZRl9MQTRHUQ=
X-Received: by 2002:a05:6808:250c:b0:4df:5cd0:89c1 with SMTP id
 5614622812f47-582711b99c6mr1968962b6e.23.1797533872708; Thu, 17 Dec 2026
 10:57:52 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217031339.68080-1-a879650736@gmail.com>
In-Reply-To: <20261217031339.68080-1-a879650736@gmail.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Thu, 17 Dec 2026 19:57:41 +0100
X-Gmail-Original-Message-ID: <CAL4WiionaS2ayPYxnugdt55Fsk+oGjgDA6jXozjLEwEYhUv_XA@mail.gmail.com>
X-Gm-Features: Aa3M54qzxCDaW6dTTMMU4qrvNZG5ixLe8fCE0aLle7D_t0ywCT5JUfPWX-3pGIo
Message-ID: <CAL4WiionaS2ayPYxnugdt55Fsk+oGjgDA6jXozjLEwEYhUv_XA@mail.gmail.com>
Subject: Re: [PATCH net v3] udp: gso: preserve outer pseudo-header checksum
 for non-partial GSO segments
To: a879650736@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	stable@vger.kernel.org, steffen.klassert@secunet.com, 
	alice.kernel@fastmail.im
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 17 d=C3=A9c. 2026 =C3=A0 04:13, <a879650736@gmail.com> a =C3=A9crit=
 :
>
> From: SiyunaSun <a879650736@gmail.com>
>
> Cross-host TCP performance tests over Geneve showed low throughput.
> In the test setup, a veth pair connected the gateway network namespace
> to the host routing stack. The receiver dropped packets with UDP_CSUM.
> Packet captures showed that their inner TCP checksums were valid and
> their outer UDP checksums were incorrect. Tracing on the sender showed
> that the outer checksum was already wrong when the second round of
> software segmentation returned on the bond slave, before the driver
> received the packet.
>
> Software segmentation of a UDP tunnel packet with a frag_list can
> return segments that are still GSO without setting SKB_GSO_PARTIAL. If
> an inner segment uses CHECKSUM_PARTIAL, __skb_udp_tunnel_segment() sets
> encapsulation and calls gso_make_checksum() for the outer UDP header.
> This overwrites the pseudo-header sum that a second round of software
> segmentation needs to adjust for the new segment length.
>
> In the software checksum path, keep the pseudo-header sum when the
> segment remains GSO without SKB_GSO_PARTIAL. Continue to initialize the
> outer CHECKSUM_PARTIAL metadata when the device can offload the outer
> checksum and the inner checksum does not require encapsulation. This
> also covers remote checksum offload, which clears ip_summed after inner
> segmentation.

I do not think the remcsum sentence is accurate. With remcsum, a GSO
child can only be produced when offload_csum is true (otherwise
NETIF_F_HW_CSUM is not added to features and skb_segment() does not
split at the frag_list), and in that case we take the else branch,
which your patch does not touch. Please drop or reword.

>
> On a veth/bond/Geneve setup, receiver-side verification found 1643 bad
> outer UDP checksums in 1997 packets on the unpatched kernel. All 1997
> passed on the updated kernel. A separate in-kernel test with a
> controlled inner segmentation callback confirmed that a non-partial GSO
> child with remote checksum offload retained the pseudo-header sum and
> had csum_start and csum_offset set for outer UDP.

Can you turn the veth/bond/geneve reproducer into a selftest
(tools/testing/selftests/net/, udpgro_fwd.sh might be a good place) ?
This path has apparently been broken since 2016, so it clearly has no
coverage.

> An IPv4 VXLAN remote
> checksum offload transfer also delivered 1 MiB intact.
>
> On the d712527-based kernel used for testing, all 1995 packets checked
> in a repeat Geneve run had valid outer checksums. The udpgso.sh,
> udpgro_frglist.sh and udpgro_fwd.sh networking selftests passed on the
> same kernel.
>
> With GCC 16.2.1 on x86-64, W=3D1 C=3D1 allmodconfig and allyesconfig buil=
ds
> completed successfully on both the d712527 parent and patched trees
> using identical configs. The patch introduced no new diagnostics in
> either configuration. In allmodconfig, five existing sparse diagnostics
> moved with the changed lines. These builds and runtime tests were
> completed before rebasing onto 035e85510185, and have not yet been rerun
> on the updated net tree.

None of this belongs in the changelog. d712527 means nothing to
readers, and build logs are not useful in git history. Put this
after the --- marker if you want to share it.

More importantly, please test the patch you are actually sending,
on the tree you are sending it for.

>
> Codex assisted with analysis, patch drafting, and test execution.
>

If you must disclose this, use Assisted-by: tag, see
Documentation/process/coding-assistants.rst

> Fixes: 07b26c9454a2 ("gso: Support partial splitting at the frag_list poi=
nter")
> Cc: stable@vger.kernel.org
> Cc: steffen.klassert@secunet.com
> Cc: alice.kernel@fastmail.im
> Signed-off-by: SiyunaSun <a879650736@gmail.com>

Please use your real name, spelled the same way in From: and
Signed-off-by: (v2 was sent as "si yuan sun").

>
> ---
> Changes in v3:
> - Preserve patch whitespace when sending through email.

v2 and v3 were sent 27 minutes apart. Please wait 24 hours between
versions, see Documentation/process/maintainer-netdev.rst

Also please run scripts/get_maintainer.pl, you missed several people

> ---
>  net/ipv4/udp_offload.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> index 8c77f6f95..9f6d4cffb 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c
> @@ -295,7 +295,9 @@ static struct sk_buff *__skb_udp_tunnel_segment(struc=
t sk_buff *skb,
>                                        (__force __wsum)htonl(len)));
>
>                 if (skb->encapsulation || !offload_csum) {
> -                       uh->check =3D gso_make_checksum(skb, ~uh->check);
> +                       /* Keep the pseudo-header sum for the next segmen=
tation. */
> +                       if (!skb_is_gso(skb) || gso_partial)
> +                               uh->check =3D gso_make_checksum(skb, ~uh-=
>check);
>                         if (uh->check =3D=3D 0)
>                                 uh->check =3D CSUM_MANGLED_0;
>                 } else {

The code change looks correct to me.

A non-partial GSO child should look like what udp_set_csum() built
for the original packet: uh->check holding the pseudo-header sum,
because the next __skb_udp_tunnel_segment() round starts with

partial =3D csum_sub(csum_unfold(uh->check), htonl(skb->len));

Note this is not only about a second round of software segmentation.
A NIC accepting the child for SKB_GSO_UDP_TUNNEL_CSUM TSO also expects
the pseudo-header sum there (see i40e_tso() for instance), so I think
the changelog could mention that, and the comment could be less
specific, something like:

/* Non-partial GSO segments must keep the pseudo-header sum,
* as expected by drivers or a later software segmentation.
*/

Please send a v4 with a shorter changelog (after 24 hours delay),
tested on the net tree.

Thanks.

pw-bot: cr
