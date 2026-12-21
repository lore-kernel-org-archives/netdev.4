Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811674;
	b=FGPwXJzn0fL331gxlnfSiTkk0x8bU4rh0hOjMLJRqsg1e+Bcv1u3xQrgnth4UIxUfW55
	 oY8qeYzNR8vnfZzVP0+NBsE6r9uGmh30JYtmuZMKlwMmfub4gehMXbU2Zd51XG8R//U5l
	 xhYRQTSZ6eAC0O8rO/VCJdFWhsXrUL2jxiHFzixG2QBBJakdw6ZSPyrloAGrfXrypXik2
	 GMrH7tp2vOOYjUrKx4jNSlQk0cxQ6qyXvN5BlmWqp6DZMvmD5k71dquVgyGKhcAuvPudk
	 COfPxhj9AF2k68ZbUXA4MoWmV7mbNNavi8HSaycfz6YxwLMIt3ZU/OtnxYy5r6FLtsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811674;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=seouYFHaHhnTGgRn8zM+WXHj2H4vWKYqc2BksqMCRuMSlIWLSop2Cynn1fYu5hn/yz3g
	 Oi+u1Td+LQHW5UzLQky/xUZXFC/W/r6M88x2HIsEfpkaYaURYwFQwp5m6zOkz8sMtQTOd
	 Ma3FvkFG7C6cdyH5ktk+bdGrsX0m7Gg3/SiE7ee3HYEh627syboRDmI4dWJAS5/4lin68
	 +v1RdRSrMB21YUl/a/As1uQwydrYXq1uz8rdUEORfSqHVuTSGk+/WthZgHG8YrbSpooKF
	 h//xO7TK9tVHTsMqNzTE7w0fW2Pm1YzKpZQEfyT4tzxg4QT4MMFGItcM3T7s1mtsFwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izlofZeu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GXBIqfLz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F50606A695
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 00:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F50606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=izlofZeu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GXBIqfLz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797811673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
	b=izlofZeu+zj/QQtAFlIK3KSxdaDynUbc9n1QrAyamUrHqlMl+jDu6fR2hyLqvGUO6fa7Cc
	3Tg9qim2EOP1EkTgAU0ePavbUux5lPiwml+N5fQ06INsW+3MUUDQarvQmDkIq5H7qUgdx8
	pKHyUphf6TE4x72LXMVAgtlKJmglngA=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-443-LZ8Pl9w6Oh-HuFEbqG7wIg-1; Mon, 21 Dec 2026 00:07:51 +0000
X-MC-Unique: LZ8Pl9w6Oh-HuFEbqG7wIg-1
X-Mimecast-MFC-AGG-ID: LZ8Pl9w6Oh-HuFEbqG7wIg_1797811670
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bdbc44a234so4878055e9.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 16:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797811670; x=1798416470; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=GXBIqfLzG7ZNnVolM9yR1ybCjvA7I78iijUl3LWI+/A2dYNIiKhemcWGNLo6sKcmnF
         Ik6jbJsHo+N5jsZlbVJcJnGpUQHSmY0FXhbRR96d65iBYDTi3UUJOUmqhaKtJKhhxMFY
         EngqV6fEcPrvuZ51rt9QJhlYvxZKMJWlymwtK8YlQALRLRoE+V6N94Ik9UsG9LBCwMRr
         abUO4XZ3KdKfC+DLDXttbyLUTqWPGICfrdvNwHc16UsD9JMAG170idHEWpkTpVDjUgI5
         qB3ExP2xT1lMiFaBEqEm8yvaYHQgVUYLkYzDb6sT6uNRm1nm5SM4StxI9HADwXzaJBQ/
         9uHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811670; x=1798416470;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irxmBmUwxcuNM464gWvB3+PuSIYjuYIyjFBhXTBNpkQ=;
        b=wpqb9CT65f9fQWBhMeEMVFIHmHCAyyuEd2GNxmWun7Ru4qMc9qM5fPV8VmDGgv9P8u
         Jgm7fU5oOJIvhy24BegKJ1OT4xdDPcSUJU1M1AnBfYM3ZU5fH+idHLGK7e5r67NmTnMt
         NSgRq3SbNZlNswYmRt9ec2ulHKBcRluEdel4Q7QOwvufFeE82qfWsIWmk7ZB3TbQXMGC
         sVJhUXJcN0lsOzAVHfZ+QoCvJ6hM4jpLABsYkdnsW2tM3QM6R1YZRnejMNHq3++FDxBx
         gLiAnbWZ/vMWJvg9lL5G5+WlMDc0MRmYZNBNWFiAI7Nt0exOtvEO4HPZY+UeEVWnZrT/
         HBYA==
X-Forwarded-Encrypted: i=1; AL+hErEmJ+HILfmTcfBWKQgrJPLsuzSAqDJqFcT8HMcx5RIgb50lnjZf9+WYVJxN6aHwJn/EcaKk/sc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ0kmHqdMG5bFaigHA0ckG39zjCdUanz1TyxBAb2aCfUZiXa7u
	W3GVNjrf4jnp4KR36TzxQVPOW5MoMkrGMSVTi5gmzv/gDSItmOPeJF8AkY3ziLP0XQCb8rVaup6
	wbos8s2OlypBNNVNw8YVQUqHr84DIpWMY1G/HENLoj0T5Aw6/wdFFNxZHDA==
X-Gm-Gg: AZFdTZclGoUDvvEzsU2/l7YLvQb78dvfN5gqaJ88TzIow33FQaFcRIpYHM0GRvUhXaH
	cTvP1Laa8qr5uQt0QFE71IW6uz5PgDCrfrNTe2ZDdRa3RbY45Ol2R+a3VFLp75QNYSK5LCkGJbw
	kjOgnsSH7scghPEV3ZX0Sz7TO4HJdvRqYM1pa3ihGliOYljZ4k0l6bpUUGcNPmlqBtrsf2Njq4r
	X0Vo7gj7OZ7UTYfyzS0Y2LddEq6ZRygIfX+GoTGeSpG5ubXw5s3q6JpEZ3/xk4c+E0MGnawbgRS
	ItSfwoaOcRM7fckiJGltCOw+RT8+QmxakYXe8rIlycxPKfKiKESvJ/HbCCigu+RC4x906VC1heY
	et2JGiw3CPegEMoJTzPQQqEWbHxY7Lazl87DST77HNQzDPlKRd6EssQ==
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75662075e9.6.1797811670199;
        Sun, 20 Dec 2026 16:07:50 -0800 (PST)
X-Received: by 2002:a05:600d:c:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdb28dec53mr75661815e9.6.1797811669748;
        Sun, 20 Dec 2026 16:07:49 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e03e7sm13427788f8f.33.2026.12.20.16.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:07:47 -0800 (PST)
Date: Sun, 20 Dec 2026 19:07:42 -0500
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
Message-ID: <20261220190653-mutt-send-email-mst@kernel.org>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <20261220231616.2142382-7-dakr@kernel.org>
 <20261220182928-mutt-send-email-mst@kernel.org>
 <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>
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
In-Reply-To: <DNPYXSZP6Z28.3CQOZB188BAJB@kernel.org>

On Mon, Dec 21, 2026 at 01:02:39AM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:30 AM CET, Michael S. Tsirkin wrote:
> > On Mon, Dec 21, 2026 at 12:15:50AM +0100, Danilo Krummrich wrote:
> >> Commit 539fec78edb4 ("vdpa: add driver_override support") added
> >> driver_override so userspace can choose which vDPA driver binds to a
> >> device. Without an override, vdpa_dev_match() matches all vDPA drivers
> >> and the first one to probe successfully binds.
> >> 
> >> Neither vhost_vdpa nor virtio_vdpa opted in, so the driver core now
> >> rejects matches via driver_override for both drivers by default.
> >> 
> >> Set .support_driver_override for both drivers to restore explicit driver
> >> selection.
> >> 
> >> Fixes: 9472d33e3998 ("driver core: Disable driver overriding by default")
> >> Signed-off-by: Danilo Krummrich <dakr@kernel.org>
> >
> > But can actually limit what is the override?
> 
> Only virtio_vdpa and vhost_vdpa opt in to driver_override, both of which already
> match all vDPA devices unconditionally in the absence of an override.
> 
> > Because the reason we have these is just so people
> > can bind virtio-vdpa as an option.
> 
> Commit 539fec78edb4 ("vdpa: add driver_override support") suggests that vDPA
> treats driver_override as a regular uAPI rather than a pure debug mechanism, is
> that correct?

Yes.

> If so, without this patch setting driver_override would either fail, or with
> allow_driver_override in the kernel command line taint the kernel.
> 
> If that is fine, that'd be even better, as I'd like to reduce the use of
> driver_override, and I'm happy to drop the patch. :)

It's not fine.

> > It is not an arbitrary driver.
> 
> The comment in vdpa_dev_match() says
> 
>         /* Currently devices must be supported by all vDPA bus drivers */
> 
> and vdpa_dev_match() indeed returns 1 unconditionally in the absence of an
> override.
> 
> Hence, driver_override only restricts which of the otherwise matching drivers
> can bind to a vDPA device.


OK.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

