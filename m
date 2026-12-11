Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985404;
	b=BSDGdTBDtVydbfDIZ4eiPAbZC7ObIhWThTEzH5HJHnq2w3UCXOKGrzXpkT+B2IUpTBE4
	 yWpTBkcen3Y5io6J/rAYzGH13s+29Hs+80283VO/IR3msoNf3Al0xym/JzMi0biELmOPg
	 lZnQwSdggjDLfWnRBxMXrkqkq7z2dilsaV/Xrkptm3AA7elgeY40sCoPHU1xxgrbq9sQ3
	 sn9pF8tGZw4MIKw+Gcb5sK4Cpq+eQn6yJHssoCGVut4Xk+pxdQZSTcJ2Lu5BF0aG0MN/g
	 ua+WJ6rKd8SXL+hRrFNIvc2R2AXIZP2a2A+Q2Qmkd84jowd1Ik7pjta8iBX45OVBUNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985404;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
	b=U2xoQMh47EMm/bMfiDC/KUnjN4AFzWsRhtX0aCieFrDyZ+w+DjKiQLBvffIhW8USXoMe
	 LrmXbxQefKFAjZITILKRbIODmWCr0qrDCNbwUm4zDRTQl1LT3SSXYbUbpGcQ2eKQC22k+
	 6P28wl/s2xCQoKvJl9nQcDZ6usHXGXjll2N+7Iy8/WwEPUJW50T71RR+y50vM18SyYEcs
	 GzNgUk2e5h3Dqp/IAAJJtYth7RzMNmzAzjrGAxLf3y9becF3WKo7VY0+WDxTlihM+Q3qM
	 NIdnEOlsc+1dP5somYiFxLmg4zXYpuL2SyVZf4ns/U1uOZ5IyW08j8LTQ58fXA2ZmRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ilIiXf5n;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NC8jX4Gk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCC4606A335
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCC4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ilIiXf5n;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NC8jX4Gk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796985402;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
	b=ilIiXf5ndA93gjQ8TPyu21FI1b2CYDrxF+Wy7yrFi/0GBfFlyCD/Lg8d6SyhfDVZatfFLI
	JAtGZ13755qojOSIpw2UVidUIgrB5LLMpOj78vDny5sBkKWLbM35QHN8m5UfP9eSrgoZ4i
	EfDxQBDMvVeaCnzDnSO7dS8byCl/lUc=
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-148-mLohz84KPrCorgHYCP2RpA-1; Fri, 11 Dec 2026 10:36:40 +0000
X-MC-Unique: mLohz84KPrCorgHYCP2RpA-1
X-Mimecast-MFC-AGG-ID: mLohz84KPrCorgHYCP2RpA_1796985400
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67be24704b9so1079541d50.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:36:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985400; cv=none;
        d=google.com; s=arc-20260327;
        b=G9Gy1/M28/zO7EqJZAGYcF++nnhMPXUZF+sHJFXEISOG3lgFafaOGs7Bsd+SadYphs
         0Z/UQxSSeysKiJODSAEKaCLHwFJug5vAL7MlO4u4cduuQn9JhvIX34OwU7oqMtQfEGkN
         uo2KIouPs04xDlxLltekHRXRkYKnN5t2ATV+iMDznpL7dutcLxNQfeN2LvSEbktfQ5pf
         nqyqWV5hJVA3iPJDZSMBdSk8X4HzqQpcIZVfkzuQ4+Amej5/4QjrEmrNQ03BKiMMVWo1
         zM/f0TptnnznVPhW7hA6ftx8sYaT9ffWFOPKj0gPjdoGMk93xDcNX9/IgbsrOXwWe5j0
         3Pbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
        fh=tlPM7qWYZPzun5jUtAoXbSTqap6IWFCbTh+oDgI2JF4=;
        b=nFrzLKaFgqEFAqsyXLtrfptQN3Rj/OYJLlLj4A7WY01k9vZR0WjVdlVbokq1YvK+oH
         RWFMi/dR7q+Hd4y6KYzx5AmAHOpobumG+bpFw7yur9++IqpjY0WY9YwY6R8EIel/D8Ut
         Zj4+ltVFmMePZfxqicJOdxHAC/YMe0cb9keuHbKyNCEx5qg3VTjZ41a86YBt/0dxHZSe
         V+hdAQ9KF2rcv8bfqFi1fx6auXJtQ1pEQHYaGGJ4A+fylaKrkUEA3IvOlzAitl+WGoWY
         ZpMfMd4eDnvPlzNy9WQM+8y4GQp/DVU8FnlwzodU7wS7oQ8IjLinaD4l6/W2fA/+efyp
         IIAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796985400; x=1797590200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
        b=NC8jX4GkCKrp/aeLl+yqgG+PfRykz4srjUbuoxq88NWg92IH5BIcEAcZQx9cHLuJp+
         MMI9Z/BvHvA+FRfo4VFMMAdvhVD8rS6ZuSfMFVXIks6z8/YxKUrRLnUqu8v1Ldsg4PDK
         l6/HcR8vheMOrlEFs6RbolyAeesfXKxQT6VeZvw+ckydsRVbrevelB9IdzXMl2Y+SVaj
         WNXtRXKtJOoA7xFN8HQFS7GMzGxiPFUCSYCDApUQsmuATjvZpWNr4c7gXVIaukuzq0SV
         1qGihNvSwdWmTj1daqVrpX9mk+vEDzN7TN2c+vTgVo8VqSRHMhqA0YD1vBahP9ftyHaz
         h4PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985400; x=1797590200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
        b=o/GjTklzuhrAUMo5O9Z30iIAnbSmusooPQ660bE71sT4swJfzaA2sTNX3yVMq4HQSF
         e/gVZmy3zbFddiy4tlmSROglzF+b/EKItjuct4WqDQB/tTSlWBfvntBpPpkl/3MxlCgy
         Uuth/QsQ990mtv7c96F7SImqUzBtSXdNqKLkdgi7/TeUHKPS7EJig74e1EU2BcmTULUv
         1w1YmJ1ky4Ip9MEQ2f4y1+frPCg5KQlwJE0Z5KJIcOQCQ/pKeL/dAHk8ihCCttvwXmHi
         Z4LxHVIdejt0dzrQa/zDJUHnrzF8JZeEBnWz57OW6E0vJGVD1qySdXKJrie+8HUzF1Cs
         rsxQ==
X-Gm-Message-State: APuU4Z/TWHNFZH1OQzZfAV6fbEpCQyKQM+97dbLqFDRbVLybZ15jHoUm
	986050H2GAPabjTgDe2iccgdFdKVbBKC5MSYnLfW09xusxgqfrt4LxY2xrBzYY0y02mTWcqc/Q1
	HLYNWf/PMusFMqL5mGLCdQZMdB4LXN2DSLTYrIFcYVvf6CgwvYr6Fi4utwXo0+Via4zImXVf5ID
	DrT+ga01GjKbNIaNVberQG6StUsv0Vd47L
X-Gm-Gg: AZFdTZcP3zCNRefnOshhqJwHAyt7czmhv9PtwnWpGwyTH1HPTd4xN0O49IYe0MKGnyy
	owcExPp6RaW9wGZXPxsofNZeVDmV+amrv7dcQ3KItl78QT0QLtEvfbsi3WQZROWIBqDIff9x8dA
	3OXjJIl1/v7WfY+auwNzehEJTSMHmaU9HXV4sJvexNQGwQsOUFycdlIn1YErWWBOfdkadVea1cE
	fxcKUM7lxiaSPh/giKzcMLQQxEp0ZnCG/AOnWiJfwUn1Ugur5HIZ0+Q2qk=
X-Received: by 2002:a05:690e:1447:b0:66e:54a0:cdca with SMTP id 956f58d0204a3-68050037fbbmr1380901d50.49.1796985400227;
        Fri, 11 Dec 2026 02:36:40 -0800 (PST)
X-Received: by 2002:a05:690e:1447:b0:66e:54a0:cdca with SMTP id
 956f58d0204a3-68050037fbbmr1380887d50.49.1796985399712; Fri, 11 Dec 2026
 02:36:39 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <20261211045934.3948-2-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211045934.3948-2-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 11 Dec 2026 11:36:03 +0100
X-Gm-Features: Aa3M54oKZOX9BJ2dK3X6SWvYWZDlt1tQ7LqlbieldmSGogce4ZZuRBUFBTTIMfs
Message-ID: <CAJaqyWdgZqKedD6kLmUS=3f5JRdTAgcSNBK19psyjvXOb=U5hA@mail.gmail.com>
Subject: Re: [PATCH net 1/2] virtio_net: restore the MAC address on resume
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
> Suspend resets the device, which puts its MAC address back to the
> default. virtnet_restore() doesn't send the address set by the user
> again, so the device filters on the wrong one and drops unicast packets
> for the interface.
>
> Since commit 123470748205 ("virtio_net: atomically disable rx mode
> work") this shows up right after resume. Before, a device that comes out
> of reset in promiscuous mode, like QEMU's, hid it until the next rx mode
> update.
>
> Send the address again before the queues are enabled. Move the code that
> does this out of virtnet_set_mac_address() so that both can use it.
>
> Found by code review and reproduced in QEMU without kernel changes:
>
>   ip link set eth0 address 02:11:22:33:44:55
>   ip link set eth0 up
>   rtcwake -m freeze -s 3
>
> After resume, unicast ARP requests to the new address got no reply and
> query-rx-filter showed the default MAC. With the fix all are answered.
> Also tested with S3 and hibernation, and with legacy devices with and
> without VIRTIO_NET_F_CTRL_MAC_ADDR. The virtio_net selftest passes.
>
> Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to suppor=
t S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  drivers/net/virtio_net.c | 65 ++++++++++++++++++++++++----------------
>  1 file changed, 39 insertions(+), 26 deletions(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 1cd64f9e12e7..da6dd52c58ed 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -3667,45 +3667,55 @@ static bool virtnet_send_command(struct virtnet_i=
nfo *vi, u8 class, u8 cmd,
>         return virtnet_send_command_reply(vi, class, cmd, out, NULL);
>  }
>
> -static int virtnet_set_mac_address(struct net_device *dev, void *p)
> +/* addr must be suitable for DMA */
> +static int virtnet_send_mac_address(struct virtnet_info *vi, const u8 *a=
ddr)
>  {
> -       struct virtnet_info *vi =3D netdev_priv(dev);
>         struct virtio_device *vdev =3D vi->vdev;
> -       int ret;
> -       struct sockaddr *addr;
>         struct scatterlist sg;
>
> -       if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
> -               return -EOPNOTSUPP;
> -
> -       addr =3D kmemdup(p, sizeof(*addr), GFP_KERNEL);
> -       if (!addr)
> -               return -ENOMEM;
> -
> -       ret =3D eth_prepare_mac_addr_change(dev, addr);
> -       if (ret)
> -               goto out;
> -
>         if (virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_MAC_ADDR)) {
> -               sg_init_one(&sg, addr->sa_data, dev->addr_len);
> +               sg_init_one(&sg, addr, ETH_ALEN);
>                 if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
>                                           VIRTIO_NET_CTRL_MAC_ADDR_SET, &=
sg)) {
>                         dev_warn(&vdev->dev,
>                                  "Failed to set mac address by vq command=
.\n");
> -                       ret =3D -EINVAL;
> -                       goto out;
> +                       return -EINVAL;
>                 }
>         } else if (virtio_has_feature(vdev, VIRTIO_NET_F_MAC) &&
>                    !virtio_has_feature(vdev, VIRTIO_F_VERSION_1)) {
>                 unsigned int i;
>
>                 /* Naturally, this has an atomicity problem. */
> -               for (i =3D 0; i < dev->addr_len; i++)
> +               for (i =3D 0; i < ETH_ALEN; i++)
>                         virtio_cwrite8(vdev,
>                                        offsetof(struct virtio_net_config,=
 mac) +
> -                                      i, addr->sa_data[i]);
> +                                      i, addr[i]);
>         }
>
> +       return 0;
> +}
> +
> +static int virtnet_set_mac_address(struct net_device *dev, void *p)
> +{
> +       struct virtnet_info *vi =3D netdev_priv(dev);
> +       int ret;
> +       struct sockaddr *addr;
> +
> +       if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
> +               return -EOPNOTSUPP;
> +
> +       addr =3D kmemdup(p, sizeof(*addr), GFP_KERNEL);
> +       if (!addr)
> +               return -ENOMEM;
> +
> +       ret =3D eth_prepare_mac_addr_change(dev, addr);
> +       if (ret)
> +               goto out;
> +
> +       ret =3D virtnet_send_mac_address(vi, addr->sa_data);
> +       if (ret)
> +               goto out;
> +
>         eth_commit_mac_addr_change(dev, p);
>         ret =3D 0;
>
> @@ -5813,13 +5823,16 @@ static int virtnet_restore_up(struct virtio_devic=
e *vdev)
>
>         virtio_device_ready(vdev);
>
> -       if (netif_running(vi->dev)) {
> -               rtnl_lock();
> +       rtnl_lock();
> +
> +       /* The reset reverted the MAC address to the device's default. */
> +       virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +

I also think the comments do not add a lot in this patch.

Apart from that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> +       if (netif_running(vi->dev))
>                 err =3D virtnet_open(vi->dev);
> -               rtnl_unlock();
> -               if (err)
> -                       goto err_destroy_pools;
> -       }
> +       rtnl_unlock();
> +       if (err)
> +               goto err_destroy_pools;
>
>         netif_tx_lock_bh(vi->dev);
>         netif_device_attach(vi->dev);
> --
> 2.43.0
>
>
>
