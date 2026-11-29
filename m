Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943489;
	b=O3LwN/wFL6I1CP+9KFKBcEoEW76fYmMluH3hyKfdgg5j70iO4ONqjoQZXXNxFMcz/lDz
	 BXeWK+4BSf4SKtM52fJxyc0V+hNHBBGn9LQjaFpdst1ylOFajOV9tlyZ4+x9RZoIx1wUX
	 hCWejYNxKdVgFul3h45qsGWyfugYdY11iSk/8ifuSfTQNWxjlPMR55ljxn0wDrBJMhNq5
	 lpeHSup/MXQsCruDFZrhCLgylPsYscd3sNBvpV7NViRY4xwI/x4Vt+nTFYNj1ukbtnATu
	 7YZr9YiwoLrYte5MvT31JmGoTKVww3ew9mfwIt7geqefnHjn/atTuW2Q/aBfqRH2KEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
	b=fxuDOeV+faQAX1qdS3c+1I2XoCvbf2SW4Vi+vJpiAlVYoW7iJGGkN0TcBMXa/ySEcnDs
	 JicuO1M/+RnaNOkIkW6XZ6RKeeCMDx0Xd++hEk69UxVVZuaCuSEwT2sT2POCFzv5/pkDC
	 NmcWVdOt/JbFlXwfbkMPsn8x4KJfwn14LyRcqTpVvMT9wLgYDN+Ha39Eny5aGpBIZnrqK
	 NTUwpGc7lg8OLLdj/18/WlqVJ2Amd5gjw/HXgFje8K0uvG9nqmpIlU9iNATcVSI3C/LWx
	 yZDKrGE/ZuuqO6zbXZw3eTWO49XCRDziJnQm3zRfAsOPDl8Gp7Nc0pJUSWsWhKOGYnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl1EISzV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDA0606A325
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 09:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDA0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl1EISzV
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae22dcfdc3so79348001fa.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 01:11:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943486; cv=none;
        d=google.com; s=arc-20260327;
        b=V2S67YQNQ8v7igv2sAqr+4qt8HYE12zna/ceVMMMsK3ziXZw/GEKuZqLkCmPjqUCD9
         KsIRZYZ+V2LjRrOy13bp7hTs3ZiNJRxBwL6O/4RVQF+3DqpqW4g6nZZj7bKi0l6lDaP8
         CAxzykwDYMCwDa/WTPfBei+khjm+aNHuB7Deg8ulniHwHSN29zZA1gUuyYs3pkoiECZ8
         S3mFuKZwrQAVVGZz+GsMcxq6UetEE5PgmjJ1ozLjsomCakT5hgzsmQjorzU8bxEMi8jg
         O5HpWt9jnIByT4aKjaEU9ILMn9L3ztfBCbNHuDKpJ8DeNWGm5gbGIjWT+I4QZvHKp8/y
         BAqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
        fh=I2QiII5C7OSWRACI0918al14SYRjXj4tYr+UvIy29x4=;
        b=fa9jgDo9ZKn/aJ4BfvJx4AO134aQW9bveYmFtksply2Z2MSWqwJL5Q1CPFMTdSqkIZ
         WOfDoe203DRpyfY/BqTPIUzOCRGLsFFiohESHnYYa43ZqhF4HW1rTz1JTwJjtcTC6yVJ
         pJtLhLDGjS3tPPMY9Cjko1ScXhmD6OpeC3d3l70faHbq4Zs/YwesRdMBfGzMXM41HtAl
         VlY7iDMyQfSd1KJ8kBhahNLwdcnJooxCXpUm48PvYPezF30kZrd/YnBANzqKMgh4CIFN
         I392GXEIqjkzOPBxw7R4RnQ+gjuPX1fTlojpWASrWR4aVCmwAl7iOKyZknBAKPaSNnUM
         LaqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943486; x=1796548286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
        b=xl1EISzVsXJC2jjeoPEEG1kP68xMhbcxap7o3i3zi508RUcqfhBrkHbYgwlWhy2Lhq
         gt5hJgIrQSXQWu+/RAcZnX7NsPB1Hc6AgqnJmYYbddpTkPtBtQp5xQpDsP5JW2STfSeX
         7sYf/pxGLZmeMTLTH/8QpTE1e0ef783m1C69GULMto1Hu2Sfg8RGHBxjy8DSlAseVkke
         j6jYWNWNI5+8mqoWSEFZt4F19YtxbETHyHktVXYtgnS/6/pTRV2AqpQupJkP+PHFQGcQ
         FOp/I73DfyjvZ88EE9OkLzr3xpKpi62d8uhOgKl7Gm6DOkCZWULeWBurx6sUXVBSzsPz
         wZKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943486; x=1796548286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2AHQQalcn6WJBTLuZW8XpRk84TSp/5cJhVWJBC0uAUU=;
        b=Z9CnU/uM9vRNOjVcEODcHlAp7UXG5JbxjPndGG2IofVt5cszQX4RnTI2VZH430p8BU
         ODvznXLAZkXhc+RrWXK4qJVn2+OYtiEd9YlXn6jvMnUftrhPK4NJ2JtK+FByo5foMW0J
         Jec/PJvCg4fajpGHTN74VM01quUipAi+X/AtjASRNugoEtv02I9yo29RseTRMmbrVLln
         qRmnr4J+PzMxavqvdYm39ZSjiqRGiS0Plb2ntrScK8bM3RQEmAGHF2sCpDG+kpUe14cT
         dOXqenAfCTnn1LCjm5V5fbTAj7ErzTdd2hpZFnrEUhqU2wpFMJVwi7N02zL8USp86BC/
         FmyA==
X-Forwarded-Encrypted: i=1; AL+hErEN+P06wV4Fr6NkTLqfoGeSVnkWtOUPBslm/NurqH0mrLJcac8Z08tANrjYCclvXzEMT0J5CdA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9J9Mtp2plye8YiJH501LkxoVPXaMsq2dNXjR46+xU+QwZV/1bG
	gb+s8CpEvWRelj0vcRZn+C2HXr0e+/RoX9ZpItV4Qye3qqZSWx29bFoKIj8PmpuW/K27BqxuxKz
	lzSVdMpXRHWZ9sclV8TNBtqv4grYRBCs=
X-Gm-Gg: AZFdTZewjoIKdIUXbZ/4emzxTikZamKOvE5FjgU17iRaxQLoAvUv29xtzisYb2ILbKN
	LpyQW3WaELHqNRyHaEXtrOLggiHB9uM1f2LJGVXPqKFbNfV76xYF6O8z1XMhUuui4cekSDUpWVj
	e1yQo935FkPQxvdBujeYq4/WUk0Y45/wqUlrP80uQVgRHXCdm0GgNMAHjHraN9TisOztGvSl2j6
	pmKgnqaGJ7XQSkUre3I/u0JsrHd1b5BF+VPZBlXT+FOqWJhJzlREtKh0gF+0Rvp2EDAbbSJrMBc
	eJbDPiSRwFW/HVUkrkT3koA6QPBhkEVRozHV0LUwRsZiO5sGKNTzgam5wydRBmkyNGrhyY1+0lL
	DkCA/nkBIwJRRkPVxxepv0XEb43+o8RDDATWYSk/+NdBdrq6A9ZIJPISUDURrTC+pZqIzE1ovpf
	RLNC7l/+Sd/JlvV15cHu/q43nlKLl6sZ9ZyqrKbtFHl1QqRWTNF/iWS36B4VDFoki3/xGt+rxE
X-Received: by 2002:a05:6512:23aa:b0:5be:5199:1c11 with SMTP id
 2adb3069b0e04-5c1bc843931mr8821966e87.60.1795943486170; Sun, 29 Nov 2026
 01:11:26 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127105347.72997-1-kerneljasonxing@gmail.com>
 <20261127105347.72997-3-kerneljasonxing@gmail.com> <87y0aefcsb.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87y0aefcsb.fsf@all.your.base.are.belong.to.us>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 17:10:48 +0800
X-Gm-Features: Aa3M54peiTi3HCAPcNp7NVFMcd-p7bIyf_QBRyhuI9eJNkXsShlyEWD77FGdnd8
Message-ID: <CAL+tcoCdz7m=CYDez9OJ_UHgiUch4tQvN-=vJR6DkY2GDswVow@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] xsk: fill in header offsets for TX checksum offload
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 12:40=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kerne=
l.org> wrote:
>
> Jason Xing <kerneljasonxing@gmail.com> writes:
>
> > An XDP_TXMD_FLAGS_CHECKSUM request is turned into an skb carrying
> > CHECKSUM_PARTIAL by xsk_skb_metadata() where csum_start/csum_offset/
> > ip_summed are set.
> >
> > However skb->protocol stays 0, the offload never actually reaches
> > the hardware and checksum ends up being computed in software every time
> > (please see skb_checksum_help() in xsk path):
> > 1. harmonize_features() strips the checksum features on devices.
> > 2. ice_features_check() rejects the frame on NETIF_F_HW_CSUM capable ic=
e.
> >
> > The frame layout comes from user space, and request.csum_start is
> > already the offset of the L4 header from the start of the frame, so the
> > transport header is known exactly.
> >
> > Only the L2 length has to be found, by parsing the Ethernet header and,
> > when present, the VLAN tag stack. skb_header_pointer() is used for that=
,
> > so it works for frames whose data is not in the linear part of the skb.
> >
> > skb->protocol is set to the outer ethertype, as the rest of the stack d=
oes
> > for in-band VLAN tags, so skb_vlan_tagged() and vlan_features_check()
> > keep seeing the tags. can_checksum_protocol() and the drivers get the L=
3
> > type through vlan_get_protocol(). The mac header is anchored by
> > __dev_direct_xmit() in the previous patch.
> >
> > A frame whose L2 header cannot be parsed, whose L3 type is not IPv4 or
> > IPv6, or whose csum_start does not leave room for an L3 header cannot b=
e
> > described to the hardware, so it keeps being checksummed in software
> > exactly as before.
> >
> > The patch is based on Maciej suggestion: 1) do not rely on mac header t=
hat
> > probe in AF_PACKET uses, 2) use skb_header_pointer and walk vlan tags t=
o
> > inspect the accurate location of each field that existing drivers
> > possibly use.
> >
> > [1]: https://lore.kernel.org/all/arKm5gCaERk6MaGA@boxer/
> >
> > Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload sup=
port")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> > Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
> > ---
> >  net/xdp/xsk.c | 47 +++++++++++++++++++++++++++++++++++++++++++++--
> >  1 file changed, 45 insertions(+), 2 deletions(-)
> >
> > diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> > index 52d538160e0a..8f566996a6dd 100644
> > --- a/net/xdp/xsk.c
> > +++ b/net/xdp/xsk.c
> > @@ -11,8 +11,12 @@
> >
> >  #define pr_fmt(fmt) "AF_XDP: %s: " fmt, __func__
> >
> > +#include <linux/if_arp.h>
> > +#include <linux/if_vlan.h>
> >  #include <linux/if_xdp.h>
> >  #include <linux/init.h>
> > +#include <linux/ip.h>
> > +#include <linux/ipv6.h>
> >  #include <linux/sched/mm.h>
> >  #include <linux/sched/signal.h>
> >  #include <linux/sched/task.h>
> > @@ -1027,9 +1031,48 @@ static int xsk_skb_metadata(struct sk_buff *skb,=
 void *buffer,
> >
> >  static int xsk_skb_sw_csum(struct sk_buff *skb, struct xsk_buff_pool *=
pool)
>
> nit: Name! Now this helper has a second job; parse the Ethernet/VLAN
> headers and set up the skb for hardware offload, even though the
> application didn't ask to force software.

Thanks for the review.

Right, I will accordingly rename it.

>
> >  {
> > -     if (unlikely(pool->tx_sw_csum &&
> > -                  skb->ip_summed =3D=3D CHECKSUM_PARTIAL))
> > +     struct ethhdr eth_buf, *eth;
> > +     int nhoff =3D ETH_HLEN;
> > +     unsigned int l3_min;
> > +     __be16 proto;
> > +
> > +     if (unlikely(skb->ip_summed !=3D CHECKSUM_PARTIAL))
> > +             return 0;
> > +
> > +     if (unlikely(pool->tx_sw_csum))
> > +             return skb_checksum_help(skb);
> > +
> > +     if (unlikely(skb->dev->type !=3D ARPHRD_ETHER))
> > +             return 0;
> > +
> > +     eth =3D skb_header_pointer(skb, 0, sizeof(*eth), &eth_buf);
> > +     if (unlikely(!eth))
> > +             return skb_checksum_help(skb);
> > +
> > +     proto =3D eth->h_proto;
> > +     if (eth_type_vlan(proto)) {
> > +             proto =3D __vlan_get_protocol(skb, proto, &nhoff);
> > +             if (unlikely(!proto))
> > +                     return skb_checksum_help(skb);
> > +     }
> > +
> > +     switch (proto) {
> > +     case htons(ETH_P_IP):
> > +             l3_min =3D sizeof(struct iphdr);
> > +             break;
> > +     case htons(ETH_P_IPV6):
> > +             l3_min =3D sizeof(struct ipv6hdr);
> > +             break;
> > +     default:
> >               return skb_checksum_help(skb);
> > +     }
> > +
> > +     if (unlikely(skb_checksum_start_offset(skb) < nhoff + l3_min))
> > +             return skb_checksum_help(skb);
> > +
>
> Forcing software csum when parsing fails seems wrong. Can we return 0
> and leave the skb unchanged instead?
>
> Take Ethernet/MPLS/IPv4/UDP with one MPLS label. UDP starts at byte 38
> and its checksum field is at byte 44. The parser stops at MPLS, but with
> TX checksum offload enabled, virtio can still pass csum_start=3D38 and
> csum_offset=3D6 to the backend.
>
> skb_checksum_help() can sum bytes in fragments, but it requires the
> checksum start and the result field to be in the linear head. Virtio
> sets IFF_TX_SKB_NO_LINEAR, so AF_XDP puts all packet bytes in fragments.
> The helper returns -EINVAL and AF_XDP drops the packet.
>
> Returning 0 leaves CHECKSUM_PARTIAL and both offsets intact, so the
> normal TX path can handle the request as before. The old
> XDP_UMEM_TX_SW_CSUM should case is ok!

Point taken. Thanks.

I also noticed there are three places that break the previous behavior
as Sashiko pointed out.

Thanks,
Jason
