Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153177;
	b=EaKgmkohyGJMHFfz+BZfHRM85zoOXwBRWeE131CPBKhl6Ck3KZdRQz4e2kxevvS2cThi
	 m2bMEaY5cwtnnjzBHlt3fawDwGBU9TDFqxeq2Uywm1zi2IxuYwH3o2GiLGqAqFnevFxs5
	 zA+AU+E4nlOt1NrIg5Z045j9MWoDSHiMXJgtuUEHFyBuXEvyylBCP+TxMwPJgOgWdUasy
	 liTxLCmFAckq+vJjyJASYFp8Xhw3OEsN11BKAcXmtnYwUuFmghLebNiTXN9IddqTO1Mr4
	 zxRwgXkAppA/Pa56b2WRatBPp7YcB5cdr7hiFi/U7s0qc9MaR6dJ24F7aaYdqXecRXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153177;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=46WdM4Qw1/QrKaxVNZLxEBbfpVskEFGU8MyON6x6qhI=;
	b=BLrg23KjrxKhOPfG78wdxrar/GY16bwsIdEDW8/DFs1xK8xjroL5X2sVyfnpcFvj77BV
	 8X/iJLV3gSkP3E8GjaAUZjBWClJSep8eFl3WtCNSIlDo+nDthFrK+kLA0f4KcSuII/4fE
	 I0D2ZRMf4+ngNp8/EfwPiiANXOOZbpoWn3ihe4DSLuXOk8UYtSQtyJMB9XGCSqGDh3lNM
	 7enr/7lu/EsXz96jZFAjBObXJK1Ij2WHTO8TpzsgLUf6UOC6pfsUnKU5TDJe2cNF4/E1A
	 WL2T1RwkYkids1GD6oxU1eQXzWl+rSCLbQY1MSQOwkwBIYTUe9ihGtHsVrkQuceyw4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="fWpi+T7/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y8UeyPt6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04337606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 22:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04337606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fWpi+T7/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Y8UeyPt6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798153175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=46WdM4Qw1/QrKaxVNZLxEBbfpVskEFGU8MyON6x6qhI=;
	b=fWpi+T7/ABQ/Zecc0boZJI8Pmr5b7v2H3B5CuTbSimjjqMpzZi2VrKGExqkRnvxaLsjUra
	qd9NmMZhiFFDbMBYLFIcwRn181FpeV/bFDAjOk+o3WV4VDDUKrmWEROGJp48deoSWyiBeD
	RKHHY/d2Md++fug2zGu1rNwZgJECM58=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-433-UW2N8nT3Pjme28lQgDZiqg-1; Thu, 24 Dec 2026 22:59:33 +0000
X-MC-Unique: UW2N8nT3Pjme28lQgDZiqg-1
X-Mimecast-MFC-AGG-ID: UW2N8nT3Pjme28lQgDZiqg_1798153172
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4efeee02543so1944827f8f.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 14:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798153172; x=1798757972; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=46WdM4Qw1/QrKaxVNZLxEBbfpVskEFGU8MyON6x6qhI=;
        b=Y8UeyPt6U06OrDftniisMP0fBzOsTGJ60hrr28Tb3HxZuBZHVLBbB5wU9C6RdnXrAF
         /MdMv3oA0jr5IjtcXrhmATr0YACjRXBH9Nxb7oIjLANzFo80G30q5wNABOGZRsWkVI+P
         XlqFA0ib63I/b87DqebG+bywrS7aJgGZ3jFe1OR5tBoBj+sjg0genXYnQt0mYBa7Zyky
         BKSmXfUrrDGGCJVomScOctn8WprXh4tvlO+aZ9c/0mGdHz+mXBeCTPKRlzXt1JF49LOh
         gsnMBsikVutfGXAwjtXMPVDsKxcf4TTm8/4qPmH8QB2Wp4f2FLnV+mqBoNxbTmHS2aRA
         Ih4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153172; x=1798757972;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46WdM4Qw1/QrKaxVNZLxEBbfpVskEFGU8MyON6x6qhI=;
        b=omZn2OkFPx5FHurQmBE/QGxnlNZI8DmM147jHUdh6suDRu4FVNH1gxQeqSLDCcWG36
         QLXSdJPccjqQD0nsVmuGngLNaG8Yifh6BEULLCst6+x77KIeO+JDvzadclQih6nOoXxr
         4RwBk6J4PvDIimbCVgpq/4jth3bguhCQdeuXHQvQKYL76rHpzN6G1w+h3/5zV5XM3oQo
         s0Rj482hwqPB0kxrwCZ4PGWnYGii8g8wQCsGH7IR4rmUMpQA1zrKEe9bSgT2JOL24hi0
         CHztghZiC5bzAyFFUzNwBBlPp7Pcon+k7RW17xql1gRkI2XQF4gOvCPoQ4cBcd3ZE/PB
         HCfA==
X-Forwarded-Encrypted: i=1; AL+hErGjT8ceAY76q+uW2jDJxANlSYDvTU5cbSprM3UTj/ZNFtxleUGagW8Eh5bPhhr6nkksGp5vT6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFp6WTjy+v2FpU66mW9Z18cRLtflh0qhHttnxw+Ln44TwWYz7PL
	Vya0W5K6T7DWBwe7n6S2McNxj1VyahxtQRpsNgrgzXmcqNJOIWZj/ITv8NQgfO6uXk1XQn45OrG
	ipfAk/6qDlMEZpvPJOLKEB6YPmu6aFxHkmGiGXtCzTVlTvyvbIXUkrMXRgA==
X-Gm-Gg: AZFdTZfA13/b4RkETUbS3AEJS90QrKgDc0ErMHUseAXiQZruV3DgEOQt2AJXR0+4SKJ
	iqIFum+tDVEsOR5WvM+EauRSX6rF2fLxueMStQlHyaZZS18J7UUrmJwgLVnS5E2kKJWr3eHm1r5
	re8nCBQpMNhTNT8pfXiyazxd6RjSOw3ibkiyiBlU22WezqltI5GZJvH0e2xdRAaRqe9oM2LVhFq
	WLK/WhDDCb9FVbKdpdf0YM0jyTZv3wNatsLkR3DFBbZ0ph5osZLe4q55oTpjIYQXUpd1N+nbTcc
	mdSEQ+dXOIiv/N3dzynfogDhUVQA0T1dDBDFTyWoZVSelWQu5lCnSgvoDvX7NI4xs8QU3ySDuSA
	sjMSY+vL16jqBuKKxIIgS4bMvehWKGFcKpRwbGqBOisVc9ijeW8mXAg==
X-Received: by 2002:a05:6000:4313:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4f00e1e75ffmr20242720f8f.54.1798153171959;
        Thu, 24 Dec 2026 14:59:31 -0800 (PST)
X-Received: by 2002:a05:6000:4313:b0:4ef:7564:2785 with SMTP id ffacd0b85a97d-4f00e1e75ffmr20242697f8f.54.1798153171456;
        Thu, 24 Dec 2026 14:59:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm20465732f8f.13.2026.12.24.14.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:59:30 -0800 (PST)
Date: Thu, 24 Dec 2026 17:59:28 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingshu Liu <17868388227@163.com>
Cc: jasowangio@gmail.com, eperezma@redhat.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	byu@xidian.edu.cn, Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: Re: [PATCH] virtio-net: ignore announce requests without
 GUEST_ANNOUNCE
Message-ID: <20261224175623-mutt-send-email-mst@kernel.org>
References: <20261224154417.75606-1-17868388227@163.com>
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
In-Reply-To: <20261224154417.75606-1-17868388227@163.com>

On Thu, Dec 24, 2026 at 11:44:17PM +0800, Mingshu Liu wrote:
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> 
> virtnet_config_changed_work() treats VIRTIO_NET_S_ANNOUNCE as a request
> to send gratuitous packets and to acknowledge the request on the
> control virtqueue. The acknowledgment is sent through
> virtnet_ack_link_announce(), which calls virtnet_send_command(). That
> path hits BUG_ON(!VIRTIO_NET_F_CTRL_VQ) when the control virtqueue was
> not negotiated.
> 
> The driver already rejects a device that offers
> VIRTIO_NET_F_GUEST_ANNOUNCE without VIRTIO_NET_F_CTRL_VQ. It does not
> check the feature before acting on the status bit. A device that
> offers VIRTIO_NET_F_STATUS, does not offer GUEST_ANNOUNCE or CTRL_VQ,
> and sets VIRTIO_NET_S_ANNOUNCE in config space therefore reaches
> virtnet_send_command() and oopses. The same path is present on
> mainline.
> 
> One observed configuration is a device with MAC, MRG_RXBUF, STATUS and
> GUEST_CSUM, and with status set to 0xaa. That value has
> VIRTIO_NET_S_ANNOUNCE set. On mainline the failing path is
> virtnet_config_changed_work() -> virtnet_ack_link_announce() ->
> virtnet_send_command() -> virtnet_send_command_reply(), which hits
> BUG_ON(!VIRTIO_NET_F_CTRL_VQ).
> 
> The BUG_ON executes ud2 and oopses in the events workqueue running
> virtnet_config_changed_work(). This happens while the guest is
> bringing the interface up. A malicious device can therefore oops the
> guest, and panic it if panic_on_oops is set. This is a denial of
> service.
> 
> The virtio specification allows the device to request an announcement
> only after the driver has negotiated VIRTIO_NET_F_GUEST_ANNOUNCE, and
> that feature depends on VIRTIO_NET_F_CTRL_VQ. Ignore the status bit
> unless GUEST_ANNOUNCE was negotiated. Link status continues to be
> handled as before.

The real problem is that accessing the status bit unconditionally
means device can't use it for something else.

But please rewrite commit log not to be so verbose.

For example how is it relevant that status is 0xaa or that
MRG_RXBUF is set? It's not.


Post that, and I'll ack.


> Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
> Cc: Bin Yu <byu@xidian.edu.cn>
> Cc: stable@vger.kernel.org

And yes it is best to backport to stable simply because otherwise
it is harder to use this.

> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> ---
>  drivers/net/virtio_net.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3..0e4e9f4 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6369,7 +6369,8 @@ static void virtnet_config_changed_work(struct work_struct *work)
>  				 struct virtio_net_config, status, &v) < 0)
>  		return;
>  
> -	if (v & VIRTIO_NET_S_ANNOUNCE) {
> +	if ((v & VIRTIO_NET_S_ANNOUNCE) &&
> +	    virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_ANNOUNCE)) {
>  		netdev_notify_peers(vi->dev);
>  		virtnet_ack_link_announce(vi);
>  	}
> -- 
> 2.34.1
