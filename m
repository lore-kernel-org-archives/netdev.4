Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463286;
	b=iErNXnq+B32ZO/IF9ZBC78J6dA3YXf6s4OUap0Tt+PWlVRcHg5PduZUqeibjRmF2pTbI
	 W4tmiiXU6US53HOMoNvD9AzrdJytfwBV8K6ab06UL8h5jvO7WXFMZV0blj/4gEYmml9Ko
	 xX+BtrdYWjTgpEUP18y4tGNpnum9CivjjQvarrMXyc4dY7o31HrBohlzomVQ3ajG/S4lj
	 ISElN7HnE2m3s0QruFfWbhID8o2J+MMXRB5OamjEJnDPFkYFW52yJpzyKqzfngTAwAvsP
	 yKq8mKe/wt6HSdI5LS6L34qufXjOKkHI91JulbvzK0VmCFUwfbaZbsB0HX27RZJ/wvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463286;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Kyll/3C1xPVBRgsmYS50eCmnFjk9HuP1PRENceZ0S0Q=;
	b=PCpdIR/x7Fv8VusWJbOslcTKA4tW41u7Qn9aCE05Rv7TCYzk8IM+41e0B9iN2mGF//+7
	 gdE93SwmaImGF9kesuvcIvyurnitMnDzrVotV0kFpW40phO1d+9KThAiTR5N+g6BfU8cs
	 UsSWDD/knA+QIotlVTf/dXTSyt61VJN1DMMET8B+xp0BegwCSYP+URsvj97YDP161nUay
	 duh73IzFsehMMJXOCKNgmjNsclZQG3N7O5PNrnEQjrefupkNAhshe62tERkVWVojgGax+
	 vaN3izvA0gJuaIfwYq/1wNebao/7rzYBkeZj8AVx09Wm5lKkqy/zoTp2/RbUAOUurZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XdbKxwAq;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JO2UBQ+R;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8291E606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 13:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8291E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XdbKxwAq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JO2UBQ+R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798463284;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kyll/3C1xPVBRgsmYS50eCmnFjk9HuP1PRENceZ0S0Q=;
	b=XdbKxwAqY7xt6Zt3GZ0y1+hcgt0ToBXP9rgEQmeh7YjFW6A6CwiTR0V04Z/ExQiNnLztsr
	NLmgpUiO1t1ZCfI0lEokBCbXS2Aj2+PmswsmIGCEvMOycDLsRKwrG7ANDN8ocgiGL2OO5Y
	LT/Bw7v/boGzfQaIvFlaSpwNOVLPldQ=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-118-oJ7YARzLOw2jJTnGtPwfuw-1; Mon, 28 Dec 2026 13:08:02 +0000
X-MC-Unique: oJ7YARzLOw2jJTnGtPwfuw-1
X-Mimecast-MFC-AGG-ID: oJ7YARzLOw2jJTnGtPwfuw_1798463281
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e4c519bb9cso4393431f8f.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 05:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798463281; x=1799068081; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kyll/3C1xPVBRgsmYS50eCmnFjk9HuP1PRENceZ0S0Q=;
        b=JO2UBQ+RO447ykHF29nys1Pbde5TQOCxwtMgyQPYTNexz1NqPIB06eGfCU5g2WOsbW
         pMyT0fAfThy3TbbBAKp8z9fGcs6bdzO9sYBLiseYsFtoVIr7ImT4dUCJpX0O+lyKcA7G
         qntj/W3At/MrVWI+Sdzog27XQIO6faE8O7066dioAaFXYX/F1hK80FtlwMRSKbAr4VFo
         HR4pumu/faNfPIkii2fUO9DzLC+rLj2UvO7xaOtjmKbDeg5mODvgef7cUdN7bjo1V/aY
         Plw8Z3qTNttk0FNEvStzKHwOLKpxt5iawf8qdwTjQc1/WPmXoSoeYZjpFUuyoPdpZJ1G
         dFBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463281; x=1799068081;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kyll/3C1xPVBRgsmYS50eCmnFjk9HuP1PRENceZ0S0Q=;
        b=HIvv1QGdiqn8Z+8d9UsN5GdUr6ljTgKPUSId5RbeIxIi2GocS9yqfrJj4wxket/cat
         e0edf9tsgeihQRC+0mlLRonq8Wbvy6HzfgjBS7b1X/n2GsuD8O6c7KbE9kpXHG6maw2q
         XIYVKYcbdYw9iIMIQCqfVkQ/6jGHPCvIkHtej1+zdf4DXxvD8mWgFfy9Wj8oiJF7D+XD
         DREcHbJ4rz9UDe9Ztvs7IDmN/VP5vzFJ+kT21RtkBwy41Bf3FgFuIHX/4cSw78O8EUXh
         e9jos+4qVDTTwZgDaiBjYmGrsDHtT+2mOYGxP//LRzyif2PeQcKh4ZD9zTftpfAe93Wo
         Ip+Q==
X-Gm-Message-State: AB4q+uFhyg99KWFWTR4o9Lz0fzbKd4ojK+MZn6ieJpeU8JR5ArEFJ6rw
	e7z1Clx0wjlh9fv9l4tujlU0rc57FDmjWgHUwOHlM7Np5DC3BcJOcRNUJ2+qG27nXsP0psqCoWM
	aqBjYQ+stAfLTVVfsTO4u2ake2hsuZH+JiNoL+QPfvZD34VgBafHRyun7qw==
X-Gm-Gg: AZFdTZfSg5l/JNHdSs05ybeRHMc0QmiR71iYEQmvS+4fEwwHFes93DMrTTdU0GPW5h2
	qmZfsKiM5yrhvUplSd9fyAQzJYBJFRHWMp0zKs9xUSqTdQ2G9TSk4paY9PjUoT0QQ8tuHqTLwod
	6PUgu68jDUk4qjGV1y/rqPY95oXPGd1EbrfoD36An0YKM0+MQozilnKZR1dFYrlbz3iENkcAwdf
	aLX6VQ+559c1J/GhMFcjCNo/6JzCeiT3F/sGdGBLts2kvI0Ct60lpIL5oPyL01e6+oJ2IB6pYzd
	HVK5FCFEwIcDGyZlHfYwg92kBlkrR2jLDbvLcI0JDvbc5bB0V/UGXduRuYDYMGNRDGRcgHWIpBT
	IJcU04m5cmgeWwRufyAdNJjz/UIdj5hmAFMdIFMz3FGoVL74oePQ1pw==
X-Received: by 2002:adf:d02a:0:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4f00deefd00mr26730864f8f.40.1798463280818;
        Mon, 28 Dec 2026 05:08:00 -0800 (PST)
X-Received: by 2002:adf:d02a:0:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4f00deefd00mr26730802f8f.40.1798463280191;
        Mon, 28 Dec 2026 05:08:00 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm58082944f8f.58.2026.12.28.05.07.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:07:59 -0800 (PST)
Date: Mon, 28 Dec 2026 08:07:56 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Shahar Shitrit <shshitrit@nvidia.com>
Cc: netdev@vger.kernel.org, jasowang@redhat.com, pabeni@redhat.com,
	virtualization@lists.linux.dev, parav@nvidia.com, yohadt@nvidia.com,
	xuanzhuo@linux.alibaba.com, eperezma@redhat.com, jgg@ziepe.ca,
	kevin.tian@intel.com, kuba@kernel.org, andrew+netdev@lunn.ch,
	edumazet@google.com, gal@nvidia.com, tariqt@nvidia.com,
	jiri@nvidia.com, feliu@nvidia.com
Subject: Re: [PATCH net 0/2] virtio_pci: Lock admin virtqueue info across
 driver bind and unbind
Message-ID: <20261228080730-mutt-send-email-mst@kernel.org>
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
 <20261228071731-mutt-send-email-mst@kernel.org>
 <37b1ddb9-c33a-4f17-a025-2458e64b1dc3@nvidia.com>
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
In-Reply-To: <37b1ddb9-c33a-4f17-a025-2458e64b1dc3@nvidia.com>

On Mon, Dec 28, 2026 at 02:27:08PM +0200, Shahar Shitrit wrote:
> 
> 
> On 28/12/2026 14:17, Michael S. Tsirkin wrote:
> > On Tue, Dec 22, 2026 at 05:39:05PM +0200, Shahar Shitrit wrote:
> >> This series fixes unprotected access to the admin virtqueue info while
> >> a virtio type specific driver (e.g. virtio_net) binds to or unbinds
> >> from the PF. It makes every access to admin_vq.info take the admin
> >> virtqueue lock.
> >>
> >> The admin virtqueue belongs to virtio-pci, but it is set up and deleted
> >> together with the other virtqueues when the type specific driver binds
> >> or unbinds. The PF stays bound to virtio-pci meanwhile, so
> >> virtio_vfio_pci can still send admin commands for its VFs.
> >> Commit 4199107e3912 ("virtio_pci_modern: treat
> >> vp_dev->admin_vq.info.vq pointer as static") assumed no VF exists in
> >> that window, which is wrong.
> >>
> >> For example, unloading virtio_net from the PF and then stopping a VM
> >> with a VF bound to virtio_vfio_pci sends an admin command to stop the
> >> VF. It uses the freed admin virtqueue and crashes the host. With this
> >> series the command fails with -EIO instead.
> >>
> >> Patch 1 fixes this use-after-free on unbind: clear admin_vq.info under
> >> the admin virtqueue lock when the queue is deleted, and check it under
> >> the lock before sending a command.
> >>
> >> Patch 2 fixes the remaining races with bind and unbind: take the lock
> >> when setting up and cleaning up the queue, so a command can no longer
> >> read admin_vq.info while it is written, or be left pending on a queue
> >> that is about to be deleted.
> >>
> >> Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
> >>
> >> Shahar Shitrit (2):
> >>   virtio_pci: Fix admin virtqueue use-after-free after driver unbind
> >>   virtio_pci: Access the admin virtqueue only under its lock
> > 
> > Why is this "net" - looks like a virtio core patchset?
> 
> Right, this belongs in virtio core. Unloading virtio_net is the
> reproducer, but the bug is in the virtio-pci admin virtqueue lifetime
> and synchronization. I'll resend and drop the net designation.

pls try to address the spinlock lifetime issue too, given your
patches poke at that spinlock.

> > 
> >>  drivers/virtio/virtio_pci_common.c | 20 +++++++++++++++++---
> >>  drivers/virtio/virtio_pci_common.h |  2 +-
> >>  drivers/virtio/virtio_pci_modern.c | 23 +++++++++++++----------
> >>  3 files changed, 31 insertions(+), 14 deletions(-)
> >>
> >> -- 
> >> 2.49.0
> >>
> 
