Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088295;
	b=ikL/ED1Jv7fwNnbKh1MWSXh2XorDw7RvEECo1edlqnZ06MXl9B+hzR/HNN/5K5XE+EZI
	 q1yKRPhuEdV+VV6KpAj3wUWVPrl9Phn6XEgmgpqvCTq+ID2Ny1pw2n+s/8W/QlNRsGlll
	 rI4PC1DhmtiTl6mxwG3K/Dfby4y8FTxodFJaRdGdKQG4bx3t0k92RxyMzrb6RDtK4Lm1n
	 y7cGjO/6zW4WRxnVQXa5rwUSS27hf6o1XwTVzZLl64QnLhz/LDJULQiq42ARxyhNzPl8P
	 NfFy4Np3Kfo4botCPQQZOz3WUGxUB7VLflm8WKdJbSxrWrS5OstbAdNEfNFPxT6ruqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088295;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VLtt/KXj1C7meZwDs8xmb0gR2XeG+QD9Ad4Wyu1Toyg=;
	b=paOM0T6b2kuCvrnTGUp2WQ4khicNC9m9Go7DK8SEd51hcTBxSzfrIDwTumqqrfKJJoMs
	 SWOitE1rwbgsTtOZHaCBxGLtOPpb8QuhgjVd8BHrJl1jk7N8MOQzdEBGsk78pBBQnP5Es
	 kP0yKI13zijlOsEXHtitEVa3nwIvgb/3mGRZ1B/TQI6GAspLdK9dGjcz0DAENlbyhyan7
	 bba1h69hkFk+vQMcVp3ng5+/yolrQtZNFiV28TkGi0cXPBHTf9aPqfruBqFZUa+bmEnhZ
	 pkyxdgTmu2ZgFkdnr9IgW4pAktgRZHL6e5GyO5h6nUIMzezktGWZkLqEKMsXpQu2vnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Won9zDf0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E046B606A329
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Won9zDf0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D211F00936;
	Sat, 12 Dec 2026 15:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797088294;
	bh=VLtt/KXj1C7meZwDs8xmb0gR2XeG+QD9Ad4Wyu1Toyg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Won9zDf0PRQej+DyPsVgV9gzovkVZ/Wn63/iKkcNNpPXpm4+NYiI5BFrVizHiM5xe
	 8jQAkpf2YJSbGeNBjcoVJA9d/RFsDiuyKMS96EjIZ5nDk7Pr2g6hZRRIj7quQSWT3D
	 4hw9vCHvHfmToxSQnQQc3TOneh+W2IaaNqD/m61Af/eaXM2Nzj7KcsMZXC/ruA52zP
	 AY3uq7pRV/FSPQXQuqIuhTozOAA7VB9rGIRNd1wr3QkUeCDLmS2LcyH44jAwhPM29q
	 68UORjQ8urI26GeWhp9zz+9SqouhtAll1MxXEaHnURIs5G64p77SWe3ulxA6selM7x
	 CfeecDMow/xOQ==
Subject: Re: [PATCH net-next v2 03/11] ice: add Tx descriptor builders and
 header length check
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:33 +0000
Message-ID: <179708829327.3148.3409245199796749897@kernel.org>
In-Reply-To: <20261208120959.1194255-4-magnus.karlsson@intel.com>
References: <20261208120959.1194255-4-magnus.karlsson@intel.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says "No functional change intended".

--

ice: add Tx descriptor builders and header length check

This commit adds ice_build_tx_desc_offset(), ice_build_tso_ctx_qw1() and
ice_tx_hdr_lens_ok() to ice_txrx_lib.h. ice_tx_csum(), ice_tso() and
ice_features_check() now use them, in preparation for AF_XDP USO in
zero-copy mode. The new header length check also requires IPLEN to be a
multiple of 4 bytes.

> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
> index e49edf97f5d39..d460306233eda 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c

[ ... ]

> @@ -9755,12 +9756,8 @@ ice_features_check(struct sk_buff *skb,
>  	if (gso && (skb_shinfo(skb)->gso_size < ICE_TXD_CTX_MIN_MSS))
>  		features &= ~NETIF_F_GSO_MASK;
>  
> -	len = skb_network_offset(skb);
> -	if (len > ICE_TXD_MACLEN_MAX || len & 0x1)
> -		goto out_rm_features;
> -
> -	len = skb_network_header_len(skb);
> -	if (len > ICE_TXD_IPLEN_MAX || len & 0x1)
> +	if (!ice_tx_hdr_lens_ok(skb_network_offset(skb),
> +				skb_network_header_len(skb)))
>  		goto out_rm_features;

[Severity: Low]
The commit message says:

    The IPv4 and IPv6 header lengths that reach them always are.
    No functional change intended.

Does this hold for the value checked here? skb_network_header_len() is
transport_header - network_header. It is not the IHL or the IPv6 extension
header length.

For CHECKSUM_PARTIAL skbs built from a virtio_net_hdr (tun/tap, vhost-net,
AF_PACKET with vnet_hdr), the transport header comes from the untrusted
csum_start:

include/linux/virtio_net.h:__virtio_net_hdr_to_skb() {
    ...
		if (!skb_partial_csum_set(skb, start, off))
			return -EINVAL;
		if (skb_transport_offset(skb) < nh_min_len)
			return -EINVAL;
    ...
}

That code checks a minimum length but not 4-byte alignment. tun_get_user()
then resets the network header to L3 and keeps that transport header:

drivers/net/tun.c:tun_get_user() {
    ...
	skb_reset_network_header(skb);
	skb_probe_transport_header(skb);
    ...
}

Take IFF_TAP with csum_start = 36: skb_network_header_len() is 22. The old
check accepted 22 because it is even. ice_tx_csum() then encoded IPLEN as
22 / 4 = 5 dwords, which is 2 bytes short of what the stack asked for.

With this patch, ice_tx_hdr_lens_ok() rejects 22, and ice_features_check()
clears NETIF_F_CSUM_MASK and NETIF_F_GSO_MASK. These skbs now fall back to
software checksum and GSO. The inner check below changes in the same way,
from len & 0x1 to len & 3. This logic is unchanged in the final state of the
series.

The new behaviour looks more correct, but it is a functional change. Should
the commit message describe it? Or should it be split out as a separate fix
with a Fixes: tag?

>  
>  	if (skb->encapsulation) {
> @@ -9777,8 +9774,9 @@ ice_features_check(struct sk_buff *skb,
>  				goto out_rm_features;
>  		}
>  
> +		/* IPLEN is encoded in dwords, see ice_tx_hdr_lens_ok() */
>  		len = skb_inner_network_header_len(skb);
> -		if (len > ICE_TXD_IPLEN_MAX || len & 0x1)
> +		if (len > ICE_TXD_IPLEN_MAX || len & 3)
>  			goto out_rm_features;
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
