Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103757;
	b=Yh6Lux2KdayBJQI5YuTqsrm9AVsLVVmXoU+5nzmE/ocgxfctQq84+oFuiDqNXUt+BaOh
	 54kWpHQXb5YIv8yS3ux1egDN3YU6NHXchF3D9e7y0jnhnyazaNaZJW7zhhS4cZgVMacc8
	 owxreaoDphV7J2ZnjrW+c6fjnJ2kgHA2PsZjcWjuRh39i+Mp/+YV14R9lUM26DvAvvA6K
	 OkolIhDD3mMyB5w4H+riWClAtsa98xoF6VqbNpBoeCvPomYngrpw7grie9hi/rciUnvud
	 X+CvC0w37tXhyi1kfA5Kudtt1XnwWI5X4UX5rpD2h9YXzgk/Le/xoQutiJw2t3hscnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103757;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wPobQAxmpphkUX42/ggNygYPPJPIDc6g2FfF8U4O9NA=;
	b=NR1oERsULBXK1X+azH+BMQ91acTDEJGEF+ASPPJI3jMYmcA+fl8lmxC6qotMCcWK7UE7
	 7a6THdL0o+MumqG+8JnIyTZCW4D1hdzc4q1DIab8GlYPNKRKinzgZ9Lcgdk9iA8C9Pp07
	 EJxR2h3UMvt4cMA5CbIRrREcQerZKo386dQ37o7Ol9rKZmWkRETxb4KY55jt89rkYTjgj
	 7y1zhJg2y2rqH8wgyKJJD8tRpJxvv8Re0+VLhN2Pp8Nq6oX2zFzaXkfh98FrSkp7hkFhD
	 ZPq9Lr1UO6dmqWz6VPbvHkEdtko1i8N2AsTiN5v9TJoJBtrnvFSr9U3tP9TImwWSdPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZByqc0EK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mafa7XmK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B4D606A336
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 09:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B4D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZByqc0EK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mafa7XmK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798103755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wPobQAxmpphkUX42/ggNygYPPJPIDc6g2FfF8U4O9NA=;
	b=ZByqc0EKN7Q6fcWOEJeZmHuIuRDuSS4w7TG1OvHZeLoyFYyTlIArKHWh8Yv9tQ4kw8eK91
	ei6l7ayr0GIRR9CTyo8cggdyA5bgJxIYG1VByAJ8F1LvaQ13jl/gjjdR+OAy2igRzFwOln
	WWZ2OSKw9RAjp2c7KC9QdKqlJEyAKGE=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-80-flRQiT2wN_qelo-Th0TX1A-1; Thu, 24 Dec 2026 09:15:52 +0000
X-MC-Unique: flRQiT2wN_qelo-Th0TX1A-1
X-Mimecast-MFC-AGG-ID: flRQiT2wN_qelo-Th0TX1A_1798103751
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4efe7b2f0acso1760791f8f.0
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 01:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798103751; x=1798708551; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wPobQAxmpphkUX42/ggNygYPPJPIDc6g2FfF8U4O9NA=;
        b=Mafa7XmKZH/ao/4Fi9jr+cbom5eyxE+CBkmiPFyZSTPm4AJVKJESWILs9RZD6oUJeu
         qhAPMOpzTx5zQiEVeaipneMqn3gn02RORD4Ov68GaQwCx+zjkiLGCk8wXb2TJylcXWGq
         Vz946NNtr3z/KaybpKzuSVnCI6CcNcvV2ZNv9Q/mzP+twB8QMZy7na0I/GGjlFYbC7F3
         upeMeID6caYSn83fZ9ZAlAYMPFYCGy7/t6hd/TizvY9LqfhENWJQ4gU/w12FjZzwn+lv
         iAyXE0+WKoyIg1DNtRw1Fh8HwrwmRndoSxZjlDilbYScEV97BAqsULQplQgQ6GMyO45X
         cB8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103751; x=1798708551;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPobQAxmpphkUX42/ggNygYPPJPIDc6g2FfF8U4O9NA=;
        b=pNGU0TrxJyJEaubqTVp9+c9l5++D877LIAJ8na+EwUZ8jCha86fK1RcP3344Q4vl6w
         9wvpYxnNTqPp7Dl/GQypMji+uhPVmCaRfJl5eYkewbR/irltO2u4rbkgcT7lu3+3NBEJ
         +rZtkbLYGChqKpiW/22ySG1DsIyhcfPf/CQ/Vq6jzpYCZPl4oXajCbZ2u69wULSVSw9T
         5+tQYNfPRwymTdP68ZhCnP/vXKCAohW7N5bra4VXhSoca+hOHDyIZa0gmW5qBkz5iw01
         MUN58dCw9fh7jdr2J2UVoUKBMNwZEeeMUI2KlhnNGSED0FfsCEIjD24TP6rZGwgDMo3T
         fS6A==
X-Forwarded-Encrypted: i=1; AL+hErHBiK/U+77kBfcemUZb0Y5wnQxuC4wk51to8RPc/bGDdqBE34g/nT9JQEdc4ukJXZ3wl6b3m68=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYKeYEZpAJSw4VgoQ3vwFxRPyI+jgrC8GsB2o2BunQlihwoJQ4
	rtQW+CXeEloS+Msspwmv8lyYXaV+iGoY4fHVBZlcqsR0O+uIC77gLduzuilfz/vKsRF6vOCpofr
	1cK98yLblvg1RkVkIfBnOzSEFROmgZEfddGwHivnqWkT6JCfVfihHGmSSYg==
X-Gm-Gg: AZFdTZcTL04/+zkY23p7Oy1tMTgQ64Lbj3/HhRS8pv5S58//A//3R23TGz5CJyy9EDQ
	aD5KNNTKfJwjb46UPLE/PziZJF9lmq9XP1raNGrE7PATx7EVDG8rIMEHkgKcw+heIlI1k9BWv1c
	1flNDFLB9YoqcH8MywHsjaV03b2nckovxDVi41c4e3fLy6QsAuwl9oh908a6fmejM8nqTsQ2ZQq
	Yz2xCFbZef4VW/dPwofdtpFQOzcvEammJ/I3XnfpTCXN4rew+IbhsC7/3oq5VuWN5baMYlHRM9K
	WK/2/XgtIoMX8XLJjRTY6BaOKD0AVImVo7GnHaeqjWmLOSBlcsgL4KafyGqzxF9zFDiyEUpF4sq
	F+EQx+IC58IY3JYdHp+yk1EoQowyNBfe6E0HBWIhaGI+olmOlVSVILA==
X-Received: by 2002:a05:6000:18a7:b0:4f1:51f8:c48e with SMTP id ffacd0b85a97d-4f151f8c75cmr1360033f8f.14.1798103750640;
        Thu, 24 Dec 2026 01:15:50 -0800 (PST)
X-Received: by 2002:a05:6000:18a7:b0:4f1:51f8:c48e with SMTP id ffacd0b85a97d-4f151f8c75cmr1359975f8f.14.1798103750050;
        Thu, 24 Dec 2026 01:15:50 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm19402038f8f.48.2026.12.24.01.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:15:49 -0800 (PST)
Date: Thu, 24 Dec 2026 04:15:46 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Xiang Mei <xmei5@asu.edu>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	co+f9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in
 virtio_net_hdr_tnl_to_skb()
Message-ID: <20261224041346-mutt-send-email-mst@kernel.org>
References: <20261223190548.3010183-1-xmei5@asu.edu>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223190548.3010183-1-xmei5@asu.edu>

On Wed, Dec 23, 2026 at 12:05:48PM -0700, Xiang Mei wrote:
> inner_nh is never bounded against the frame directly.  It is bounded
> through inner_th, which it must not exceed, and inner_th is csum_start,
> which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
> skb_headlen().
> 
> That chain breaks because the two ends read csum_start in different byte
> orders: here with the caller's @little_endian, but the parsing below is
> called with a hard-coded little_endian = true.  On a big-endian tun
> device the two differ, nothing constrains inner_nh, and
> 
> 	iphdr = (struct iphdr *)(skb->data + inner_nh);
> 
> reads up to ~64K past skb->data.
> 
> The tunnel offsets beside csum_start in the same header are __le16, and
> the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> virtio device cannot negotiate them in the first place.  Little endian is
> the only consistent reading here.
> 
>   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
>   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
>   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
>   Call Trace:
>    dump_stack_lvl (lib/dump_stack.c:94)
>    print_report (mm/kasan/report.c:378)
>    kasan_report (mm/kasan/report.c:595)
>    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
>    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
>    tun_chr_write_iter (drivers/net/tun.c:2143)
>    vfs_write (fs/read_write.c:667)
>    ksys_write (fs/read_write.c:719)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>   The buggy address is located 7872 bytes to the right of
>    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
> 
> Cc: stable@vger.kernel.org
> Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
> Reported-by: co+f9eeccae9ffdde11@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>

Right, this was in my patchset too but then I lost it.

I feel my commit log is more readable without claudisms
such as "that chain breaks", feel free to reuse
if you need to repost, but it's no biggie.


Acked-by: Michael S. Tsirkin <mst@redhat.com>

> ---
>  include/linux/virtio_net.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index fc9667176f23..3135dae031a4 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h
> @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
>  	inner_l3min = virtio_l3min(inner_isv6);
>  	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);
>  
> -	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
> +	inner_th = __virtio16_to_cpu(true, hdr->csum_start);
>  	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
>  	outer_th = le16_to_cpu(vhdr->outer_th_offset);
>  	if (outer_th < outer_l3min ||
> -- 
> 2.43.0
> 
