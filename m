Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796889417;
	b=wTCt9XgD4gZQ1/SteSeX2MHI3BRvNGTp5wplZYTugJcCI+Xjvr4MZz/yh0qCCMzRsqi6
	 saskEPsrxkouSlUHTz6rwg+jZbVS3CFv3lD43et5+GcrpdcC5iWS1Y52TY9meT3uH/+ft
	 uFQstHXZU0pbuPx8EQ8fS2sv1N7lhU1OZJ8V4eCfcBwrN/8SU2JFcz6ujNo+k0vJnS1p7
	 s8eaoZseXRnQWdnetz8a/2UTD1Ouu4PEtJA8BPGohov6c5D0fVTMvc7pEvvYpw4qM9zMS
	 H6E0JgtSlI/GVmBnQip60AHjhFG3wzuqOGQWookggrdSJGEw9F2NZ/4r6RRzyOwnsPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
	b=5qx0Z1eMDrDfmprxKzAd971VEkXPoQU+r/bVLoSLqr2y3NOnQxq/wi7kCYseA86S4mPR
	 9idIqqeGQi8RiwLcAzHdcqUFYaDJ7FWZk+AHkkOP6rgf7h2ghqYM7BxqktGRLE9NDO6or
	 /tAU9/H9APl07wO7ulD6/PLp4fLfocjq4CTqL96PlB0VVSMWke+UR4KFNyZRX7ExB+0vN
	 2aZ183KFJ8oZv06uPk1VMiWZ6CE95fpZmZWJ3zS75cLZQVk/Sbbm1enxNvakagnIMH5PP
	 lZzyd7zNjNyZ4UMqKsf9AI7G1hIgBNVN1GKhqGaWb0wpl9nQ+LDYnT1XWJrEtda3X5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=anoHD1cC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05BEE606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 07:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05BEE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=anoHD1cC
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so398873a12.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 23:56:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796889414; cv=none;
        d=google.com; s=arc-20260327;
        b=OEJrC1le/OsrMsmktbRWK9HeR3cU35TPZNO9KaAF+qTLQW2tV4Kcp8qGrUwDiX+rsf
         7LYhH/zdi916OTRxqeGMojBLUqwWjr1DKI20RqobjZZecVWjuB3VFAhMwWOR8UIvvqtQ
         FxgafOAJL4MFYhLd97033LaqaSDffKmM7OzeaWxCNn2hL86c3QoeX2vftnwYVuIP4DT+
         P9v4IKEty6mfkkUuPUKM6wtCm4Msp9Fap/GFeinw2H32QH22p3Eo109fM5aT2EN7M6Ie
         eNw2QDvpjOkz5dzNUoLfD9WT1rcAuK3TcFZwW4pPY1Elon95IdH5+L1ThTmlEaXsuFvh
         DL/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
        fh=J216bElp2i+OkV1jw8oym+j+O0y1hiNjWcf+kZUC8Uw=;
        b=Q+QA4LMxr1KizcAxZvPFBNVaYPqV1+x4x12oqkZQENHkaiGChCbdZTEs6WqDoYIbCZ
         FK1+rzUfWkBxd0bHDZhMxtOE9q4zys18SZcv+A9mYuM+MPd35dblA9EFM/XADVNALSLJ
         ijT8RtUxD4izhH1BwrN3Flm4zvOOTrAhuQNALusG59sb2RNbmLfTAxtv4O2+goO629hA
         kjGwInjlO1uX0mCv+50KJZrbKGpCNa89P2ty4kzxR337yw96XtgTxV7mIoAB0zNpaONo
         iYn/tEw7LLweN0MFp//7VDp/9Ll2BGnQusr8AfB4vUftnEQ0b/3GY4ii/7/u6V0Y+biO
         5VfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796889414; x=1797494214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
        b=anoHD1cC/X60EUfQu8f9XVn37WUTSVCCB8SN4v3aGInHLvlwuAiEfyspmXBVGDfECD
         4LqflT7klSQIzJJ+GMguynIN5KqDBJ1O411vmJD1ylE0G5y1izEaFN3uiW6OKAxWAuRW
         3wI2zERVp82KpJPITUydl4+CXqZSIp9j5KwdM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889414; x=1797494214;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W4tOcra/tlbV3Rl9+bzvLkYPV8eF7+FBMqi+9qyMRiE=;
        b=olfdPH5bI7hdBnmtxxKfGUwVGIot+KllQJW3LSpuLqPZLlVDaNSqfvRaSxaw2tKeV/
         dUqHMuloLvedRqFBbAkMON/7t7S6lroFCJRei1HOKrkkde07YWW9jGJyuF6vxjESCZmu
         1EJJ5jB1T/DUwVS/n5J3Bvj7pjTnPrUwpdBhHefLWneIcDgtIODqodFtIMvxSHpS9hJQ
         F5UWK9rkMq+S+KrpKTt26uT7IiQq9+lYTMHFTSexAlQBaPkuYuRwfUVmmYyqPJVaW6a9
         8LzV56CuLEjVYVEhf7obknN5lD5VT7fI/e7Bpzzkc157xR0vTXtrPU9YjSIZRr+1t0IE
         wAjQ==
X-Forwarded-Encrypted: i=1; AL+hErER5mQ6axE8GKD93jrzqpDzJsxWdWFhcHkUSvi9KHqqczrbuz6b7eXTJoHG0w0nhH3ekKHfWCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcsLfg7Ahhbaszo7R0Zo0+6HQ/BmxmcivC5VgZscdkRX8yhiwo
	NSKZX6Y62bd0YOUJPjuORGHobQEl30RMHjG34DASBWPXAI2SWykY0X2B3BEXsoPhBF6TzC+jWRJ
	vaS+0KPGcIe9rsTFMAgM9OU+Zz7bag3IGmkotPMp4QA==
X-Gm-Gg: AZFdTZegRv4dJ9vCJRmLL+75Py/ea/jclB6yKJuuqIs0L2a8d5ifprSF3BdL7twgpIn
	F98HTsQ4M4MOWnzzMajEXa/v1HwMelSqh600VrAHyrMY8hj0eDzYwzeymiqxGfFccPbrXwEvobL
	8ugnZhbPH8sThwGhohfFwChVB8CjbP5+4+m16Mvs4spGmP/aeyQVulG+fGiqvd8kfORhgTHFK4K
	vxU7nJiS9skaaj7TnEia/VCRE926gwvrGT/cyW9Y7nyzq283i+mfEZPAPNW1VFb5sdCnEtgsAR+
	OVV+5cOAU5w4PiTfI4KBTRRfFatUt1xjcGAh6DPAVXA61D+VgRGgqJ4lgq3b7Sb90IE6fxrhbm9
	6I9nP2gMWdQyrAtgOlT0YEynjUFmKtV/p8UjcbgZxujePMarU/vKr/0BdokzD6cIA3QiYTgsAgE
	TJfHbukp/BDqSjCViMetjxSBCLe3H5RMd8Q2acSovpZOPdB30mDpvRmHM=
X-Received: by 2002:a05:6402:1ec1:b0:6b8:ff75:9b45 with SMTP id
 4fb4d7f45d1cf-6be65f5fb70mr2823544a12.24.1796889414354; Wed, 09 Dec 2026
 23:56:54 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210075114.2258219-1-piyus@iiitd.ac.in>
In-Reply-To: <20261210075114.2258219-1-piyus@iiitd.ac.in>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Thu, 10 Dec 2026 13:26:42 +0530
X-Gm-Features: Aa3M54peSHmLkB8Cgk6u35nBq1UeWBpjoL6PWBtWLQfpbOxkJHrDM9zLwtyy_Tk
Message-ID: <CADq=QSzCTddCJF=X9oU-cHRWqOxF=ythOA8D++CZ38JBcCpqNA@mail.gmail.com>
Subject: Re: [PATCH ipsec] xfrm: iptfs: fix KASAN slab-out-of-bounds write of
 the mac header
To: Steffen Klassert <steffen.klassert@secunet.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>, Christian Hopps <chopps@labn.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

There is already found a patch here:
https://lore.kernel.org/all/axkEtM72cUrTcx3k@gauss4/

Sorry for the noise. Withdrawing this patch.

Best,
Piyus

On Thu, Dec 10, 2026 at 1:21=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wro=
te:
>
> When __input_process_payload() puts an inner packet into a new skb, it
> copies the outer mac header in front of it:
>
>         skb_set_mac_header(skb, -first_skb->mac_len);
>         memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
>
> The new skb comes from iptfs_alloc_skb() with only
> XFRM_IPTFS_MIN_L2HEADROOM bytes of headroom, 80 on x86-64.  Nothing
> checks that the mac header fits, and it can be longer.  For example,
> when the ESP packet arrives through a pim6reg device, the mac header
> covers the outer IPv6 header, its extension headers and the PIM header.
>
> skb->mac_header is a u16 offset from skb->head.  If mac_len is larger
> than the headroom, the offset wraps, and the memcpy() writes mac_len
> bytes about 64 KB past skb->head:
>
>   BUG: KASAN: slab-out-of-bounds in __input_process_payload+0x4d0/0x13a0
>   Write of size 248 at addr ffff888048ff4f58 by task poc/9634
>    __input_process_payload (net/xfrm/xfrm_iptfs.c:1151)
>    iptfs_input_ordered (net/xfrm/xfrm_iptfs.c:1296)
>    iptfs_input (net/xfrm/xfrm_iptfs.c:1733)
>    xfrm_input (net/xfrm/xfrm_input.c:705)
>    xfrm6_esp_rcv (net/ipv6/xfrm6_protocol.c:119)
>    ip6_mc_input (net/ipv6/ip6_input.c:640)
>
> A user in a user namespace can trigger this.  We did it with a pim6reg
> device and a hop-by-hop header in the outer packet.  The bytes written
> come from that packet.  In one run they landed in a live struct file.
>
> Make room with skb_cow_head() before building the mac header.  If that
> fails, drop the inner packet and count an input buffer error.
>
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
>
> Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel egres=
s) handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> Tested on d70570cf8003 with KASAN.  Our fuzzer's program sends ESP in
> GRE in GUE, with 40 bytes of IPv4 options, to gre0 as root (mac_len 84).
> KASAN reported in 15 of 23 runs before the fix and in none of 30 after.
> Through pim6reg, as uid 65534 in a new user and network namespace,
> mac_len 96 and 248 gave reports before the fix and none after.  With
> mac_len 96 the inner packets are still delivered.  Ping through an
> IPTFS tunnel over veth behaves the same on both kernels.
> Reproducer available on request.
>
>  net/xfrm/xfrm_iptfs.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
> index 76272b0a1829..deffdc00c1e4 100644
> --- a/net/xfrm/xfrm_iptfs.c
> +++ b/net/xfrm/xfrm_iptfs.c
> @@ -1155,6 +1155,13 @@ static bool __input_process_payload(struct xfrm_st=
ate *x, u32 data,
>                         skb->protocol =3D protocol;
>                         if (old_mac) {
>                                 /* rebuild the mac header */
> +                               if (skb_cow_head(skb, first_skb->mac_len)=
) {
> +                                       XFRM_INC_STATS(net,
> +                                                      LINUX_MIB_XFRMINBU=
FFERERROR);
> +                                       kfree_skb(skb);
> +                                       data +=3D capturelen;
> +                                       continue;
> +                               }
>                                 skb_set_mac_header(skb, -first_skb->mac_l=
en);
>                                 memcpy(skb_mac_header(skb), old_mac, firs=
t_skb->mac_len);
>                                 eth_hdr(skb)->h_proto =3D skb->protocol;
> --
> 2.34.1
>
