Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460280;
	b=aiMqIVADgZCJyraduQisHAfKrdeDhPDgT7v6yA3kVXZ/A/TN7ChtmSyY/33Kmc4IWWpA
	 jL+3MttaU3okNetZc+UU76mAk4X86hI8fF0kIQjg8yIuf4TwX6ATc5xvaZRVxFXwk1bQc
	 dAZuK3GMTwc4McPmH/oGqRZYBWfVbiCyXn9RKwcoCwJ358wpQLxaHz+2Q4BabKUSEcioc
	 t1achdyqRNy15kySSX/y6NTDCuc0+NYA2Uft6HWENXS0THu1Pul9ReSLKg31XgqOb+Zpi
	 YJPGZYoOr4vbHwgcrMgabVPRCl+noUoSdKSh4tzU2Xn65zbmzZiVLGGwj1DFJaiYqUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460280;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jx/zcyVMF16rKeAAWy8qa6OycRGcciHKdc+11F8jJsQ=;
	b=K8X54u0BhZjY9+NizHKzkP92H0IMsD6ITrmhqn/AP2uSalb4akOf3VcfaEMzx3Az76CO
	 2Gf8mZ6CaVJzaSlOthTgpTdNKmnzzIXjifsyLYYoTCFP37Z9+/ynKzwiqArzuvI/mjGQl
	 o/oGx0RZQGeuLiRC/AtctsK3CvsiJoZc48XlEge+4PxWYS+uSYYGLTfp4SR/155m2jQYG
	 6ZYZ273ljOyx0LfFNDP0lIUBwLZphvyAhc9Lhxgc/2wyugsY5u4337TG7IbWJNVbgPjU4
	 rDVdLB8uwwbHqoTnpZddJYTUS91wYEFxXMrf9+iOS4AEFZVJ42DQbhDbaef4lTlW4uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="X/0XAUw4";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PC8rI813;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5912606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 12:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5912606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X/0XAUw4;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PC8rI813
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798460278;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jx/zcyVMF16rKeAAWy8qa6OycRGcciHKdc+11F8jJsQ=;
	b=X/0XAUw4OATP863x31CNn+fYFOXP6sJKEcQsoqMPF3TUb++tvGoqGAEZdIUrEdFR9W8kvJ
	BwBOBjr7v6wcIbPez7ziXh0iBQCkcoVpe0tmrJt/YZWHNmaW6jGn4JxcqpuSE3dsiSturo
	zs92CcNiRwSRrv/8K7J8n6BRqybTu8Y=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-688-y5bAhQUGMNinKtMVDlZVkA-1; Mon, 28 Dec 2026 12:17:56 +0000
X-MC-Unique: y5bAhQUGMNinKtMVDlZVkA-1
X-Mimecast-MFC-AGG-ID: y5bAhQUGMNinKtMVDlZVkA_1798460275
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4f15400888eso1651240f8f.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 04:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798460275; x=1799065075; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jx/zcyVMF16rKeAAWy8qa6OycRGcciHKdc+11F8jJsQ=;
        b=PC8rI8134Y5NHnb2c/qOp8jXQN/eGuXBhAvOqiIFFCUTty+HULUg7KAIbSce0Hp1Zq
         QX9ElA0R1AJTOluOfUKVZ173v1gedsrDaVOXJUszbKmt3EaEHd0CLfyTzQ8bNTFhQmUY
         VjGBWm/7D6U4YV9Chc/YNi6fhnaHiLBCapEFMfrCjRxtHICu2SHNOJc1G2gO7bDbOkaO
         YhSCiBSCD3/AC9L2tXm7pdjeDC2zrE1wTVehim8StjEMXMmEnBYW8Uxe8/jpBoocWMF7
         1Q28IO2Fjkvm9njEzlgSCeR60AEjDfn3LUPpBy6YX7xHMaTp08izVTprcRhGQ+Qd4D4z
         65rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460275; x=1799065075;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jx/zcyVMF16rKeAAWy8qa6OycRGcciHKdc+11F8jJsQ=;
        b=p8JpLqcMGZe/8dH3DeA7I6dbW+Afo7ZtYxMaKyXmirOLATXfY79AOAOwQ1QswRtx3R
         e3KB3vQK4rEscdjiX8bPf3ZkgoioZ4wwsxlp7uh8f6bHL3wlYlI+DtmBrG7v84+4RWwr
         NDu7LnRMZDYW0fLOa7xjuHGwtBORhZ7ihciln3YyXmrID64tul4T5uWUEhrs5AQ04DsM
         czQ1vkO1VebXOU48h8WopBtiQIPboOI5Al3f0tj4zMyTHuWfTbzmeI0Tj/KVWNQgjdEk
         LQtCYdmMRqJFvmkgzRzETEcteg24MAKGteLtQkQrsQzUS2n5c2FsUBH+hnK8OvmsyRz+
         U3AQ==
X-Gm-Message-State: AB4q+uGXWsbILMXTA1fNsmBUPiX/zyg6FtP9GxRVb98RYWltVap99hCx
	6ttWr+PBD+W2gf2ksWjTa78HvUTBNsAaeRp7QnmNUlrhbPabMsh8HBdr0ap+PQwLxqisK608ZqI
	9gBNTBIV0eLYS4UbhyMTijbICkLJOcj+bBqQh8c69Qerp+SIC1vV0a6eZ0A==
X-Gm-Gg: AZFdTZfgACd7iauBFYbIjRLQ5y5/Xmdh4m0AG/T3EVh3siMcNROBjfqCigsZqnghKdt
	gcYqFGZuWJ6LUJiB33K9FvTyt8aSA3Q7hZ5MhmbVlunj0v6/Oqk4ICLoddftc+xhmcaYk5r8wxJ
	OAAD9g1LQuR5nV+NiXqhHPCKPznpIji+jMGL6Cfz3vrsE4k1Ho4BdUkVLYuO/4DFkI26Ega32SC
	xWf5yX1QH6Recr4vFaQ8tO6geVbJu4vYAO/TL6m8kqJP61wnquQ1DHTFEHQASMMyf9cLXg/ozpx
	B2l3Ds9U2DHwPatN2DnKsUMlOAWLJ0YYaC5AQFjt5Rk63wi0+gwAuLP5ZxT4VqGPGZFykBCDCha
	8A7I7qy3P1LxGeK7oHGZUID7z5MY9hVI0X82z22pjJn3G38yxV6hotg==
X-Received: by 2002:a05:6000:40cc:b0:4f1:5595:51b6 with SMTP id ffacd0b85a97d-4f15595538amr17050195f8f.31.1798460275155;
        Mon, 28 Dec 2026 04:17:55 -0800 (PST)
X-Received: by 2002:a05:6000:40cc:b0:4f1:5595:51b6 with SMTP id ffacd0b85a97d-4f15595538amr17050137f8f.31.1798460274613;
        Mon, 28 Dec 2026 04:17:54 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm27362726f8f.5.2026.12.28.04.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:17:53 -0800 (PST)
Date: Mon, 28 Dec 2026 07:17:50 -0500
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
Message-ID: <20261228071731-mutt-send-email-mst@kernel.org>
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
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
In-Reply-To: <20261222153907.3967572-1-shshitrit@nvidia.com>

On Tue, Dec 22, 2026 at 05:39:05PM +0200, Shahar Shitrit wrote:
> This series fixes unprotected access to the admin virtqueue info while
> a virtio type specific driver (e.g. virtio_net) binds to or unbinds
> from the PF. It makes every access to admin_vq.info take the admin
> virtqueue lock.
> 
> The admin virtqueue belongs to virtio-pci, but it is set up and deleted
> together with the other virtqueues when the type specific driver binds
> or unbinds. The PF stays bound to virtio-pci meanwhile, so
> virtio_vfio_pci can still send admin commands for its VFs.
> Commit 4199107e3912 ("virtio_pci_modern: treat
> vp_dev->admin_vq.info.vq pointer as static") assumed no VF exists in
> that window, which is wrong.
> 
> For example, unloading virtio_net from the PF and then stopping a VM
> with a VF bound to virtio_vfio_pci sends an admin command to stop the
> VF. It uses the freed admin virtqueue and crashes the host. With this
> series the command fails with -EIO instead.
> 
> Patch 1 fixes this use-after-free on unbind: clear admin_vq.info under
> the admin virtqueue lock when the queue is deleted, and check it under
> the lock before sending a command.
> 
> Patch 2 fixes the remaining races with bind and unbind: take the lock
> when setting up and cleaning up the queue, so a command can no longer
> read admin_vq.info while it is written, or be left pending on a queue
> that is about to be deleted.
> 
> Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
> 
> Shahar Shitrit (2):
>   virtio_pci: Fix admin virtqueue use-after-free after driver unbind
>   virtio_pci: Access the admin virtqueue only under its lock

Why is this "net" - looks like a virtio core patchset?

>  drivers/virtio/virtio_pci_common.c | 20 +++++++++++++++++---
>  drivers/virtio/virtio_pci_common.h |  2 +-
>  drivers/virtio/virtio_pci_modern.c | 23 +++++++++++++----------
>  3 files changed, 31 insertions(+), 14 deletions(-)
> 
> -- 
> 2.49.0
> 
