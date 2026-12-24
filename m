Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798137972;
	b=Lrw/iNWoT0yZevYEMax63NXTlTb+iIYsosh7q13x+A9DBYe6GeS2KcU6ey/Z0C3r7FHZ
	 o3z5LZJGVKyiYzYVDaR4Xd049oNwYpKfhAWuVd5gOw7yY73aCuo0zNqcPi3zQt7FP6bp3
	 DLbNrDv7+slGMxFfzclbVDHJlAN1pDlxO5D/CO2nc2jdwnwTjDwfvte/y5X5etPLFpeZ7
	 iSFLuD4Lrwe9b7XBD4PtQAq4KsrNMJAsuQ7x2+Z08T26/20jbY+IQaPmN+d1xrYY8pcix
	 QMkGC8rMfHnzEl3TH1+uGKplO/hkT06QZ5fA2di7OijZerpluUXN8h0FUv0MliqM9gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
	b=MgraEtszhrKjXmhhKns7IFqf+8gyammS5+aWFHzW+lbHjIS3l2NbTEmyW7iVo4oqaeEh
	 Po1WCpMNZEP9L+z4cDcnSCiohxLlUcpzugv4ZRLHnnXpDdtFAG+dCgePLPSzs4m7WLSQY
	 mfDJSQh8Dn0YCaQGMNo26IubZF+snBbaXdKpUeuBvBoQ5XquobuKk038xSM3EAW+gIzMA
	 IVWn6aSLht44BEMAm8San/+lvQj0YxSxOZuUI7J8wHEFOyYXtHLeofF+Aw9TCYUBmTc74
	 uAf6OmXxu2G+JCb1ICeTRpjn9k14VQVzu8Xso7CZwDISp3G14ZdjjPv/8b3Ym/OqjWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Bqe67bbB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC23606A327
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 18:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC23606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Bqe67bbB
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f743644693so18992035ad.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:46:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798137971; cv=none;
        d=google.com; s=arc-20260327;
        b=qKFkEWKfhz7O4J2UOxJzUCfIlLH3Zeu6GBUNEvXzGbeUzEz15gU00RBpF8ssPhW7ZH
         +Cf7RLQR3tw2qqvRa7S6RKxGTvKcGbW8D+5dtjdNrqZuSa/AiTHmID/30vRs/1HTZPP7
         7pJ397HcX6RlCayn46C8b+xwnjA/a7mJL0pv9ltTBqMaZjNtgtIyQFQht/kQUDWRINB3
         rwbB7PnWZuMVkOozsFQe6Sl+uUvb9Q8PNOx6Bcg40ULgKCJJoY2jE8ftf63IYDa4G9WJ
         nx8aoqi3MRaMVa8ydOpVYGfY8kiuxpFhLMMpBclm0SXm5M1XDYlUCjDA80/dU6tl77af
         3rng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        fh=96yk/f/tt0AiEjIb4wqGyLLPy0SxzjKW/EsNCj/agUE=;
        b=XRpFLYDdG0ZrCFZygB9XTb0E1Pvyg09ZN9TxbPY0J0aEoHsQ/QkLcez/yJk7Nft9V7
         kzX3OGGnTsmIYzCS2P6CXNTK4/Ih2tE9pgeDQ33M+deP6SQooffbpgCOgfiVkII0V3sD
         yIwZeElX0QvXk6yD2K57jrXiXealnrefoSTPwa8qyWmpWZWp2JLvHfc/KSpeQ5JevSOk
         WWMkFqcL8e/bY5q7c/Daymn4agiyiPv9IVYS/1vKYiDABdGnXv6lnwH2mzOuOBTqNRXG
         eM62a46RkGy0SjIzpu/ipE0Rm5SOyKiYhAnSczZNpt5HkOZ69M9Jsc5jj1WhHD+Fjp4n
         krHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798137971; x=1798742771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        b=Bqe67bbBuCom3LOL3pzxeOBhy3gdIr+/QA92q3N4iKWibeaBkB2OArt5yiNZRk/i4T
         SQv18TdDpsntI4FPzW2oj+48XScVgnY8f+N7/m+1OSQ1Zjqt81kX/t0cgdzs2gwUqMmq
         /T/UwSdkO+pyeorXFuRcYVNYm+WLJrD2UWTevLxqsLaZG8AnTxDut+WeTOVhBaTp7KIY
         t8p8099XjU2rFV0ECycc7yFm9k4BYlU14B8xPMI9mbIu4Q971QCWiARezwuu6ihjFqxQ
         J0uYNOrDH+WRcdUp9qF6C1dFAWx7Nuaou2kly9MiN39Sq/Q24YBjFt8dbUhy9IggtrlD
         NZ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137971; x=1798742771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        b=Z0CZBRvy0o8pFBiqzSBn+MzW9vy50DJgimA7yagx+0Rde2Tv/57sBUGYg/5WEUEFx6
         p5kDwprz3g6TQdUNBp35HNE2hcR3g+LLVrEr9YE9hD1T8k48jDkZd4F3OrxVkiY6ndvL
         9RPFFpdy9IFu5H7iicHc5TSYZHMLWflbZUuVypY/KNomGoVJlQfIegQZvJJovywQzL+o
         2gR6vjomEMcVUGxa3e71Dtp7JnWJnEF+m4gQvOHl7dPr4/TJ6T5+c0YqohTUyvmmcrNs
         jq2VrmKr0hh4eoXEZp5wNiiih9p7sCoDP1XijwNEx3V435H9rxvnOho4c+aduFBc2WQy
         592Q==
X-Forwarded-Encrypted: i=1; AL+hErGtZ7jiGEEiLIgAmOJNLUMSKXjjZNcuKjxnOeELHDTWdM9m+rkfcwxH9dfjod1H4gnFyegW8Xc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFvOSojnZrheEjLy75AMhBt6ui0tdm+s5BZBTV2OZTrISD0d8A
	uciDZI7elSSUt7bHUVccB+14gqg3AWFkHgPA4j+oBWwlQrLaS+e80FhXVnXp670QfDJKtLdSImG
	eO3jIKZPfV5j2ReYz3ClDxCgUwNbOhiHfoyw4Tk5f
X-Gm-Gg: AZFdTZdMNauUF6cg86AWppfVfoLb5HDKAdhCV0IvKZRgpKs+45Cyac9w5GHewxo0zLZ
	y4g3glmNjErH1BymF2lXwZR/tC47qH4C6LLCVJAeWE58R3WidfxUCued0YOspQymBMVH2UwX9Wt
	SYZvtbzbwJg6w0jdn1yT3l464x0I6Hs2DsMALuMeNgN6JNXrUgdjW/ZWJPV7UO+nyqtEVUiwRVZ
	6uNswH40lo73v017XbM6Diai8olDBnPVsm8nCVw6QSza9MgdViU7Xa9SmdlBBSgKkb75aohDjm7
	Oi8RwyWU/xAbjxalB8n+K8a1FDwAeBIfKzYYu6hcICcSfQf/Ug7499HmkTMETZN3oN1YrQ7/azP
	DxRlQKpFZHiDMBbh7rUtC2GgQah9zNAClMzZzhC+Gs8ycPxZW1YXKNA5SvcMwdRZvVQeW31fRqk
	5TLveoieeM9nfK
X-Received: by 2002:a17:902:dacd:b0:2ef:fcd8:df75 with SMTP id
 d9443c01a7336-2f772328222mr97456975ad.36.1798137971037; Thu, 24 Dec 2026
 10:46:11 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223190548.3010183-1-xmei5@asu.edu> <20261224041346-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261224041346-mutt-send-email-mst@kernel.org>
From: Xiang Mei <xmei5@asu.edu>
Date: Thu, 24 Dec 2026 11:45:59 -0700
X-Gm-Features: Aa3M54pN1IS6E2eLIgnlQj088JnKOnrXcYqsnQCYANB94CMzhcL5xmP5Hne6p7Q
Message-ID: <CAPpSM+ThfbCPiZFvXdugsHKX7H63uZA=EtYXuQN=0pPAwF8gOg@mail.gmail.com>
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in virtio_net_hdr_tnl_to_skb()
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, netdev@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	co+f9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 2:16=E2=80=AFAM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Wed, Dec 23, 2026 at 12:05:48PM -0700, Xiang Mei wrote:
> > inner_nh is never bounded against the frame directly.  It is bounded
> > through inner_th, which it must not exceed, and inner_th is csum_start,
> > which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks agains=
t
> > skb_headlen().
> >
> > That chain breaks because the two ends read csum_start in different byt=
e
> > orders: here with the caller's @little_endian, but the parsing below is
> > called with a hard-coded little_endian =3D true.  On a big-endian tun
> > device the two differ, nothing constrains inner_nh, and
> >
> >       iphdr =3D (struct iphdr *)(skb->data + inner_nh);
> >
> > reads up to ~64K past skb->data.
> >
> > The tunnel offsets beside csum_start in the same header are __le16, and
> > the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> > virtio device cannot negotiate them in the first place.  Little endian =
is
> > the only consistent reading here.
> >
> >   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/=
linux/virtio_net.h:518)
> >   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
> >   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
> >   Call Trace:
> >    dump_stack_lvl (lib/dump_stack.c:94)
> >    print_report (mm/kasan/report.c:378)
> >    kasan_report (mm/kasan/report.c:595)
> >    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
> >    tun_chr_write_iter (drivers/net/tun.c:2143)
> >    vfs_write (fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   The buggy address is located 7872 bytes to the right of
> >    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
> >
> > Cc: stable@vger.kernel.org
> > Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO t=
unneling.")
> > Reported-by: co+f9eeccae9ffdde11@bugs.sh
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
>
> Right, this was in my patchset too but then I lost it.
>
> I feel my commit log is more readable without claudisms
> such as "that chain breaks", feel free to reuse
> if you need to repost, but it's no biggie.
>
Thanks for the review, and sorry I missed your earlier patch on lore
addressing the same issue. I'll reuse your commit message if a
revision is needed.

Xiang


>
> Acked-by: Michael S. Tsirkin <mst@redhat.com>
>
> > ---
> >  include/linux/virtio_net.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> > index fc9667176f23..3135dae031a4 100644
> > --- a/include/linux/virtio_net.h
> > +++ b/include/linux/virtio_net.h
> > @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
> >       inner_l3min =3D virtio_l3min(inner_isv6);
> >       outer_l3min =3D ETH_HLEN + virtio_l3min(outer_isv6);
> >
> > -     inner_th =3D __virtio16_to_cpu(little_endian, hdr->csum_start);
> > +     inner_th =3D __virtio16_to_cpu(true, hdr->csum_start);
> >       inner_nh =3D le16_to_cpu(vhdr->inner_nh_offset);
> >       outer_th =3D le16_to_cpu(vhdr->outer_th_offset);
> >       if (outer_th < outer_l3min ||
> > --
> > 2.43.0
> >
