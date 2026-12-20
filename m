Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809429;
	b=rHGHXjlFlqgonPHKrpUC/4uPfo+JSy0F4xLL6YIsjCclMo4byHpbBqVeqb+s3aUextgM
	 SLfAvGT8rXkR4vj5SdFiKJSNs5/P63v9OTCn0UAZjKByQuo05rmxrz1W3tvPaUcYxMx1D
	 /YQV0LEFgOMbO1rnNMEVrkVcItRrmWRyQeScNSE+4LZoJFkrPTiYwZH02HXrw4KusOLyb
	 8nQl2PTg3DFsRjBH+GfpZqrAI44DI9sHbr3hhacEqpYPmQBlbKsgyhmEI80vNMlWots6A
	 RgVBKINUEvo6GU9141Pvee71KleoSe9AIgiqjuhMj8iJKuAp+qKLqzL0t44+XUTtk+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809429;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=CAakvm6msBwwa9TNYQvg7xaxSd/VMnfCzAfK0371GCH+W38YvHvzP65CUC3XvB/l9LGK
	 6+2bKfPwYKZQe/jMEPZNOc6r0gMeGczgrVFqdAd1lTIs8oLpIqFlmbPsQsxMgV3aU+gSE
	 p3ZBMqKM6sPUVxLziqG256x7EOcF04BOi73z6ppVLzx7QGlhZ9ZLJUwSzfbcEyesoqOTa
	 chHsrDi+MkYnl+STTPWcPJlTAP2rLvLpl2VtQADE5eGHFQiFsuYTmXfDIbqxM8RinO9I0
	 5qw7x4ddVKzoWxwdHtN36S6nzhImrbqB0wkmhF1BhCleHV8cL8n9yASE+lWgSOWYtJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N2UtRlmD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iDNZzVhj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA81606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 23:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N2UtRlmD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iDNZzVhj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797809427;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
	b=N2UtRlmDo/r/DJThtwvcazExFE2CodI/jHGuW6K796hZHZM8ZM6d4KtaD7iuX0HFNQ08Gc
	wFYQJqfDmuUSZYPb9rlcgzOhp5EFJGkraviSX8Ks6+Uil29Tuhm4KNRhwDViur806JxwXp
	AKD+G0Q3+ZvaQpSpQzk49kd78jxGNao=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-193-SJwBD3qWORKKKqak6Q0VsQ-1; Sun, 20 Dec 2026 23:30:26 +0000
X-MC-Unique: SJwBD3qWORKKKqak6Q0VsQ-1
X-Mimecast-MFC-AGG-ID: SJwBD3qWORKKKqak6Q0VsQ_1797809425
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so30551685e9.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 15:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797809425; x=1798414225; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=iDNZzVhjOFxQCZzEp5Ai+CtmiLDLXzfdIb+IdyCtgCsJoCQIV/3YM8XXGkN+sEQ8iB
         T6I8vZ6EI/6enU8m98VqnZ9Zj+j807Oa28Becjl1lHOBjiLuMayvWh4CkMbAoVhwr3vh
         n0mKrcsjTZvoUW0UuaFQPGnygbCxQLzw1OtqXufG8a8h/e+PBEpm1a42Z80ghA3CzBJw
         /7v9zE3NFM7yK962KHap7wQ9/IgNyVhQkBt6hFCFY/L/jF1AIk8EUkJIrhxfgIDWmqGj
         yzvoBjD5X+Yy401oxfFn3BVELYmuaKEQcT2Uyca13ir0czzgDv2CSkfBQIkbdj/zzgfc
         D7RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797809425; x=1798414225;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TheawdI4Ur8G7Sy9Ds6dfoyxfNyk6uaKdGIobCFHxfc=;
        b=FDq7lmUqs7aY54zGPZA+CI1H1Qb6yp5qKSx3WJ/lnEvCogQuVOfgTfPVNHNJQwb05Z
         TPsd6mVfzkisVoxZGMXHVYVsDhZ6HNiln3g6Bw280TwlquGNH01L3raYl8a2upWoWX1k
         3KVyTLZeF+uTXnDjhsdphQi9I0LcX2G5zqm0WoHhF/mE/lZblbjIYguWwQ6S4kucQc/i
         K2RQ+zV7HjzTMBOyneg/jTIh1cJuPZAojb9SzAeppea/Ssw9gNPpn/QhHIZDv6LkXI3g
         kO49I8aJWtlM/7m3g9aCR34dtdf3vPiqMAtg/FU9b6R9FlPRVxTY3neem3qNBJAAeNV7
         dxlg==
X-Forwarded-Encrypted: i=1; AL+hErGz5Y1GBFPQnpdQmZIPzGBqkwneo/9ikv5oFTJZSAOgBOwBgssRXpoYjJAlC4yGzzf9gtStFHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAhKLiDcOWWCBKgkZMMJMIHG1j+OYemB13oH2MYS3QYbrNvOOe
	/kSJfTNy5yJ4cLyrBNJoBjoxTDB6Scx5GF57HxzYm4NxmmsK/OPtPZKe+5CW5dwOxkK2SwwPUrv
	dkmYKRBRnzOyiVOP0aAVIpCiVog35px2UWIb/q230Phgm7nsh48/iJCeRRQ==
X-Gm-Gg: AZFdTZdhrIBuTEn7tSDctv1d/hFgrvQWNjpfsUaZqNX00GAtEu4lJ1pAH9VbBvPxjWb
	7nAZxypn7zQ84ugA3N291Zwk7oRWQKbV985a7qVFF2uWp8JqqWFuvc1rEDWzhwCqKUHaHBRXa0z
	7dIL8c5HCPIIU835CAcRmHdIk6IQQ0eMPpnAOSbkGKz92eBLmi6HzJGIqFAKiH0JOMBdDgJ3oA5
	wf/NRmFwzmkrZXezL+Vc7/R11i5T+DMHFUlwvscI4OeSTHfIB9aHhOODDwAM2OGTb48cwG8vvmZ
	Tuv6mmUJ82vwSJUseqFnOU+93gnBXNTRrAiAISSkBBQauLikk27ZB4tNisMeuclAbPOlsvgEAr3
	yrYCd85wxb6vsGBw25Zs88Rq6kP5EHcQ5ynVcvzY17QCHWKOdJe+8mA==
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281735e9.10.1797809424797;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
X-Received: by 2002:a05:600c:4e09:b0:4bd:c227:dea0 with SMTP id 5b1f17b1804b1-4bdc227e212mr23281405e9.10.1797809424301;
        Sun, 20 Dec 2026 15:30:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm85777955e9.1.2026.12.20.15.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:30:23 -0800 (PST)
Date: Sun, 20 Dec 2026 18:30:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org,
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org,
	brgl@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, iweiny@kernel.org, jasowangio@gmail.com,
	eperezma@redhat.com, xuanzhuo@linux.alibaba.com, jgross@suse.com,
	sstabellini@kernel.org, oleksandr_tyshchenko@epam.com,
	baohua@kernel.org, xiaqinxin@huawei.com, m.szyprowski@samsung.com,
	robin.murphy@arm.com, u.kleine-koenig@baylibre.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org,
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, xen-devel@lists.xenproject.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH 06/10] vdpa: Allow untainted use of driver_override
Message-ID: <20261220182928-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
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
In-Reply-To: <20261220231616.2142382-7-dakr@kernel.org>

On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> driver_override so userspace can choose which vDPA driver binds to a
> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> and the first one to probe successfully binds.
> 
> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> rejects matches via driver_override for both drivers by default.
> 
> Set .support_driver_override for both drivers to restore explicit driver
> selection.
> 
> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>


But can actually limit what is the override?

Because the reason we have these is just so people
can bind virtio-vdpa as an option.

It is not an arbitrary driver.

> ---
>  drivers/vhost/vdpa.c         | 1 +
>  drivers/virtio/virtio_vdpa.c | 1 +
>  2 files changed, 2 insertions(+)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index c912ac40ca37..44efe17b297e 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1761,6 +1761,7 @@ static void vhost_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver vhost_vdpa_driver = {
>  	.driver = {
>  		.name	= "vhost_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= vhost_vdpa_probe,
>  	.remove	= vhost_vdpa_remove,
> diff --git a/drivers/virtio/virtio_vdpa.c b/drivers/virtio/virtio_vdpa.c
> index f9559b6b2e0b..47b745ff2a49 100644
> --- a/drivers/virtio/virtio_vdpa.c
> +++ b/drivers/virtio/virtio_vdpa.c
> @@ -534,6 +534,7 @@ static void virtio_vdpa_remove(struct vdpa_device *vdpa)
>  static struct vdpa_driver virtio_vdpa_driver = {
>  	.driver = {
>  		.name	= "virtio_vdpa",
> +		.support_driver_override = true,
>  	},
>  	.probe	= virtio_vdpa_probe,
>  	.remove = virtio_vdpa_remove,
> -- 
> 2.56.1
