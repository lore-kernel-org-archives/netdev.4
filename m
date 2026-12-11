Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975880;
	b=OIE9xwLQNb36TAjBbyGsVK7s8inEBWUFrDkjuZSy2k7y59hRtFRygtoGdX8DfAF0OSkD
	 JQNZq6Z934ANJiwurjMbQVfUj7F/hcO/qHQTLwMOCl1nBIom/rX6AYS3VfM6w/WARk3ua
	 7Zccdc26nyEVORuZw2MXpMqg5Kj732Pe1G6Z2r0L4M7mSjpgQll8FKq4b0CHCEItZOePS
	 S3LZFfzA1T4Vad8k+JPw3m13OYrw5efKmJYUib3aTxZnbGGI5sJSjO+bdjBA8cJzaDoXE
	 UGH3lRfeMG4i5admj+/H16yM6mVcikzAg8fSxRCldM5DlheZLNnO3fT16tIdLvlOBJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975880;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
	b=NCKqObY99nEKGtyIK3c5tTFR5C+XOwPNpiJ0GxELdQN5D3t6P5nleZnMVKtgCWHhxcg4
	 vRIngLXloiQELALI2CgrEuV34MbA+Xx6hC+IgODtdb8PToGwxKDs6yUzx2y4KSLGC5vpR
	 LY+WCGMZNmKNFfUZ/z7DHA4wDKNLvpPQsK6e19DOBlxb9Er74rPNG1vi3+VgFu/UTCYxD
	 SwBnfBZQuYJaVEnrvJjWrcdFNMuxAcOx5X+EzcylL27A2rnOEP/OuIq9Zn7PHWhIegU/5
	 LXGA5ocDRFQzURfazoLuvkgI8xJKSr5uyAr6zxRWmunFgoAOjVN3wRcB6S0She2Jq2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDREtMYZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i2SSlX6n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E1A606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDREtMYZ;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i2SSlX6n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796975878;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
	b=VDREtMYZOjyONqHeeLBGrfBL9gbiThUDmo5KTnWT8CjeoUTgA8aiZUwFaY5Mdx+tZXCloS
	gMxmgcbBzzMAjYCJD/jFspgThpf77sEjZGDE0PG4x37N41rMDQhUDWoC2lsdU2huCnYa9j
	bwLacf3wCdHAyu8HZ04T2dhJA5V7iIk=
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-dcRxkU2tO2iGZ9mUCiOg3A-1; Fri, 11 Dec 2026 07:57:56 +0000
X-MC-Unique: dcRxkU2tO2iGZ9mUCiOg3A-1
X-Mimecast-MFC-AGG-ID: dcRxkU2tO2iGZ9mUCiOg3A_1796975876
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4e8af48c8so6305117b3.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 23:57:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975876; cv=none;
        d=google.com; s=arc-20260327;
        b=JYJbHt2P9ZPmfwdXiLNbqfWUFOaRyYhdDRCVF+izW+cWw00rarKJ17GUZYgU71QweD
         1irp7A9XNf34dOhdTVpkEEegCsjnqkOsLvVsxMH42KidulRD6lxXzN18qGOf3uF9jpBo
         uHEQ3ng0S14gDbPAGskeRa4U6G+I9p64fgCXcR75Qfh8pbxfS7ti9vH71iFrGqioFI4A
         NKOZ2VKe3+3iNIecebRkHnzYNYQa4jnRXqyyvem4E7pQRfnZCIpyC/DD9GWPPR9zkUfE
         m+2QhPjkmTFaD82EBIrBSPGeSZcAkJYLqSrsJTwSy5KL4KzvYHiO5Rm8dVOD8Q4YWoA8
         lG2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
        fh=tlPM7qWYZPzun5jUtAoXbSTqap6IWFCbTh+oDgI2JF4=;
        b=cJ1WqM3zlVxk27Lwkc+0xCVbUTEj5v4zFdmgqwASwCy38k+qpcyY+ue2f2R4Y5DuDM
         wEdkRe6VMZ18L2OWW71tWg3LVguVOb97hWRVcS5LfgjJO8DRq8ogY5VOwt6Bz4xiCF/A
         /hb/cQKn5Mhtcci5l+i9khX+FQKXuu8/lLetygt/GB9uE3kc8Trcs0HmSjUYRTh6Zw1U
         92sR4SRRxP8CcT8cq/BiEfS0y0Fhc+ZNbM4JwcDD6yviUYYR2bcSP9GwbuHlc5S7WFvW
         xr6KPI1wzvRzStvoTH2Mum8ZodYMYTfI1R0oapdJ5nq7Xrn9NvBGO++MoJ4V4J9ExfDQ
         2GpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796975876; x=1797580676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
        b=i2SSlX6nasR9mM6IJheyNFk+b1HXnHFxedOsLkWk8G5K+DhLBFM05Wyok+TUq40rp2
         uIOid697ZtD50S+1vrRuKRtMuUY3Hamvm+9ExsLo/IqvS7vYm8k0A4HrtQDf9xReo7H7
         s+3XsRQ4SYNuEFF0mKfQnxOhKZikHK7+nb3HpkQTlr0CHFV5GxUHCGEXnRa9ZRQwEo8I
         KucHFF+g+GaPqpJv/F8GX0Yn/QrKiaBEz6mj6VFFFInWxxC7J5iZ7EhPrJ81W2xb8Zz6
         ORalLdFKrRjtWkldK45+1UZGieZqOPROZkbObZsHS3kMCOUcAOWNafegvZFmGAFcw1Ee
         bRhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975876; x=1797580676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
        b=AurhbbT8CA2Y4tvjeaMyKWNZFNzEnRZ5OtP07zjgEWUBFAJ0oYluyicxKYW+z7r/Af
         DcYM15nVK9iowka547z0S1xgsVehryj6SBbtmLMfiAvpbdVBJfgiSIiqwASS6glGV2Mb
         WWq/Hspw3G1tURfpnBlF270V59O7M1uesjbw9yVh542Gjg30a9bUQFX0psZOZESwBQHW
         o7aJwuiXDaE26KpixFfGKR5+iPHcipyKFkW4P9l4+8mJ6ik0SV0AvANAZuvPYK3keg/D
         afTMaAlSBGBf6rbRymzdV4Uk0XTrEESJGSwyN1CY9GlUs8n40O64oCC2Ckk8XU9hyZzp
         +JwQ==
X-Gm-Message-State: APuU4Z8s+g0Z1EY8hfafgoPcb8RTFDoctovOmwFwpE8y3KmziRP5pXDL
	AWLtsOy2r6yXYaRX603Y36/vkRqlm7uw6x5xttBcqG8vPp8FWgGBBaEtzX48GV/VxgR0E9lM7OE
	kQ5v8Wi+KIHAc/uaRXcWhlTzJmy7GSXfLmAoG6de/VwbBd+hCpaHWbHAKUADwq9nrvDc+it3hKR
	lnW4etJl6OXcqcbaJpRdcMLVTP2uVXZ/6e
X-Gm-Gg: AZFdTZd7VhHE84I3+gjy4CThuAYayS1La/tLlhLsqHNB/3NKgB5/+Gh2zn1jxmeSRNF
	UwSSidNLW5l8kHRLAbYiM0vlZaDKxyBc1l4HzeOkUATlWbmahiicIvKDKgAOC3LlbyiaDcrZTxN
	gzWXWm4rmu/tKaRz0D8IqfjJzD6aMoyALD8qiUJdWsq7ro694cYFH73WEpiw9FjJcCaHlIbC17C
	zboInMsfQgQMbzH3Ire4H/nXgCMdG0L4nzcj1/uiif0T984iow4tUpEqfY=
X-Received: by 2002:a05:690c:6608:b0:8b0:f116:122c with SMTP id 00721157ae682-8b75ea7306dmr11508657b3.8.1796975875989;
        Thu, 10 Dec 2026 23:57:55 -0800 (PST)
X-Received: by 2002:a05:690c:6608:b0:8b0:f116:122c with SMTP id
 00721157ae682-8b75ea7306dmr11508397b3.8.1796975875421; Thu, 10 Dec 2026
 23:57:55 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 11 Dec 2026 08:57:19 +0100
X-Gm-Features: Aa3M54rim-0j3okRWaIBiAXc9LbaebOOEignWqjDEzLWsn1dfboBClBLQw2YFb8
Message-ID: <CAJaqyWcGyM5kdX+CMGRTc8LLABMy7g=aSHupYc8nmrCNMyyKQQ@mail.gmail.com>
Subject: Re: [PATCH net 2/2] virtio_net: restore the VLAN filter table on resume
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Haishuang Yan
<yanhaishuang@cmss.chinamobile.com> wrote:
>
> Suspend resets the device, which empties its VLAN filter table.
> virtnet_restore() doesn't add the VLAN IDs again, so once promiscuous
> mode is off the device drops all tagged packets.
>
> Add the VLAN IDs again with vlan_for_each() before the queues are
> enabled.
>
> Found by code review and reproduced in QEMU without kernel changes:
>
>   ip link set eth0 up
>   ip link add link eth0 name eth0.100 type vlan id 100
>   ip link set eth0.100 up
>   rtcwake -m freeze -s 3
>
> After resume, ARP requests on VLAN 100 got no reply and query-rx-filter
> showed an empty table. With the fix all are answered and the table is
> the same as before suspend, also when eth0 is down during suspend. Also
> tested with S3 and hibernation. The virtio_net selftest passes.
>
> Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to suppor=
t S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  drivers/net/virtio_net.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index da6dd52c58ed..332d2b6a0bbd 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -4020,6 +4020,13 @@ static int virtnet_vlan_rx_kill_vid(struct net_dev=
ice *dev,
>         return 0;
>  }
>
> +static int virtnet_restore_vid(struct net_device *vdev, int vid, void *a=
rg)
> +{
> +       struct virtnet_info *vi =3D arg;
> +
> +       return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid);
> +}
> +

Why not call virtnet_vlan_rx_add_vid directly in virtnet_restore_up?

>  static void virtnet_clean_affinity(struct virtnet_info *vi)
>  {
>         int i;
> @@ -5825,8 +5832,12 @@ static int virtnet_restore_up(struct virtio_device=
 *vdev)
>
>         rtnl_lock();
>
> -       /* The reset reverted the MAC address to the device's default. */
> +       /* The reset reverted the MAC address to the device's default and
> +        * emptied the VLAN filter table.
> +        */

The code explains itself, I'd remove this comment.

With that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

>         virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +       if (vi->dev->features & NETIF_F_HW_VLAN_CTAG_FILTER)
> +               vlan_for_each(vi->dev, virtnet_restore_vid, vi);
>
>         if (netif_running(vi->dev))
>                 err =3D virtnet_open(vi->dev);
> --
> 2.43.0
>
>
>
