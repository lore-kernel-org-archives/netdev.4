Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460570;
	b=X1ToITSFB26hqGhFEdm31TtltzNShkw1iRU1J1zUE9CMUudcDRXTOsz99PTgT/Bt+2V9
	 xooMrN1n+gmY3qUtK7z6iJfj2Fr+6gaiFDC/VWRNrNYclagKcmxRKKnSz217zeDTtUOcW
	 RN4Bpxisf6AIT+ERWE159cL6GAHWI8RnGVPpAfFVrQli/FGdDvzFK2hxwfwoyob9Kp0cg
	 F9p3xCp6vv5aI3i43b3UuCraGM7X1h/XWcc4dVozr0z6bSMYdX1xXHGHVKe8UNqXAJczi
	 avXNtwm9h5eP5okLSUFy5/nxctC0AcDzb3wTG6BoI47wVjhQUl/o0b7hILKMuMkqFNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460570;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=iyO+IGA0j5ffLwkZyl+A4pAnf3pjJPNWJd1jL8qGR+A=;
	b=wCHzGP3LRagM/Rfl6NKBAM2LgWsVkXc6vcm+24xGfcDJhqr/+UAGF1bcCm4bJQ5QVh+h
	 cjXpESjYgJSQAvkJFWc4EskIPF0aMBKYBbqcWj6hTeqnB2AdR7uFTJocGoxDNrvPN0qHP
	 zTerHp2qKLhEBJHXfXwzuX75v3h/F6/ilID+ymGtN86r0gmdpNjLF7IJhOfV9Ri1occlg
	 blkQ7u9+To50p6cg2vXbXDUMmwFdrvfrySo8xwYlGVLNqyA/xBoT9UZ6LX1LRgcC0E7Ik
	 IjS+/ED+foq7fX/xm5u52RAigKcCmkdSjEbq8MMioBWNcas0/xJ+KsPIdMFFAtSyVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TOc36KH4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=r0+mT0lD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6FC606A684
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 12:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B6FC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TOc36KH4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=r0+mT0lD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798460569;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iyO+IGA0j5ffLwkZyl+A4pAnf3pjJPNWJd1jL8qGR+A=;
	b=TOc36KH49XGTSo/cqz7x280/ZNypIQghccxdLci2WCyVshpY1IfhVAKwLSCR9SqTLfRPr2
	7GMdcClFYZgHzUOlNjSpU9Gi0oA0Vd8DT+Iz05Ouv6xUcq9kca7qcKpFu+rxfNPglKIfXe
	WJE2gv6ypSRWIxDjj3ghwNWMi+grO6U=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-425-xnxKMRcnO0K1HMP_6KbBIg-1; Mon, 28 Dec 2026 12:22:47 +0000
X-MC-Unique: xnxKMRcnO0K1HMP_6KbBIg-1
X-Mimecast-MFC-AGG-ID: xnxKMRcnO0K1HMP_6KbBIg_1798460566
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4f14e8c4a35so2483320f8f.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 04:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798460565; x=1799065365; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iyO+IGA0j5ffLwkZyl+A4pAnf3pjJPNWJd1jL8qGR+A=;
        b=r0+mT0lDJjF0JYsfQCcEsjAH09CjjurMYil8u/D6125ZV6heVG2kQseFMKqn0oPbjD
         4nYloXJnGqtzMlbWtwx2Yc/xNY55L8xwDwDxMDvofKqUDR+uAsbxf6a6gHUiaiO4zwdo
         uYS5UbpNgvvq77ECza4LIlLoRXSLufFwX6I4ERRlqnLzKyWuyxGdHTFxTGpRUdq+X0V0
         ZQrsaeGjP/avolH0PDsXyrP0ZMVSGwI2yd2BB4sdrL0lcf6WRUS5J96NhlwQw9v0bNpW
         plKuu/V6QfSP7JcRiW/Br9YzA42C3zOnnahnJ/Wz8FuKMMBm8C4CnCMwIYzwlrWHLG6B
         SbCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460565; x=1799065365;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iyO+IGA0j5ffLwkZyl+A4pAnf3pjJPNWJd1jL8qGR+A=;
        b=NTXesqMjaARp+VpWN2NXtQsCUkKXDPBW+SV6OCH0ErBej+iw2pQb8+stCSxejW1n+m
         RydW8rZq/7W8JBm8izbukmd/d8nx7QQZFbrKteQ4It9iTnlroPcjrMxQgdZUAR1HNZ5g
         aZv2rpkDcd4IXH3jrnLWmoWpFVm8Q5aL7ipr0ripE19u0FHv9U335FrFy7ug5qmEFom0
         S82oUcLjy1BAV2p/Rrtga0m6nGQs6tQrRvUd+Gyi+YVgjWmD20egbpppXdr+MyjmVl+k
         2EuWKCQxqsAl1dE4BQIJuhnDuAkhByAEJ+uWCWg2+J4BxL/Hk2JXinmMfSb/b6NuXtTs
         6KsA==
X-Gm-Message-State: AB4q+uGuN+p7vW+4AKQJnxTXZn8mqtj79sv9euP8ndkTDyJdqwnaA8Xg
	J2sYtKDfJhVHmwzmYLGYu4PuLTzNtjmvpy6r0HiFPh0QOjgFIasQeTRbSpu/V5LzjFosLcD6zFH
	5lPJDOLFXL8aWNXf/X/WFpwl3/syn0uH8gkRcKP3jN7rW+xW6oLW4mp9hbA==
X-Gm-Gg: AZFdTZcs4xquPT8BKaD4eoL8hk9F7fKdqDwu+/T+aVmcvzxhjLYRoLV7bl0/0IzP/+/
	EixTavIOHyO0Qk3ghz1/jO7rKuxzOsB6f0Ka2KVXNu3TXKjBjGS20cwVHlIYmCE0QylIGl3hSl3
	Mp5LGiv86iXyOK7dcdpojQaXoziAzc+KPNFS/70J7ALRfnT9tkcJuOb/CL8Md+5GGBzHVL6uh2O
	OHLvuzUktWuqpBqsfignKWl45XYaQIviFQWqcWzShBWjyZwEZ8zgQrSa+K39vT0Ry42wQQiElyV
	AOMzsUrShbm0jtRjlty0G5kQ5DytfiF/IDUhd1cD9Be/BAY4j0GITK8N8JozLKkgksfnIQXmI6Q
	Zz5x25BhR701CvwQyN8FSk2Qu0us6lUJj8Qlq56ZIoITgBBN/sp/26A==
X-Received: by 2002:a05:6000:d8c:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4f00e1d8e8bmr23221330f8f.56.1798460565404;
        Mon, 28 Dec 2026 04:22:45 -0800 (PST)
X-Received: by 2002:a05:6000:d8c:b0:491:6a7:b4ac with SMTP id ffacd0b85a97d-4f00e1d8e8bmr23221289f8f.56.1798460564762;
        Mon, 28 Dec 2026 04:22:44 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm52046731f8f.6.2026.12.28.04.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:22:44 -0800 (PST)
Date: Mon, 28 Dec 2026 07:22:40 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Shahar Shitrit <shshitrit@nvidia.com>
Cc: netdev@vger.kernel.org, jasowang@redhat.com, pabeni@redhat.com,
	virtualization@lists.linux.dev, parav@nvidia.com, yohadt@nvidia.com,
	xuanzhuo@linux.alibaba.com, eperezma@redhat.com, jgg@ziepe.ca,
	kevin.tian@intel.com, kuba@kernel.org, andrew+netdev@lunn.ch,
	edumazet@google.com, gal@nvidia.com, tariqt@nvidia.com,
	jiri@nvidia.com, feliu@nvidia.com
Subject: Re: [PATCH net 1/2] virtio_pci: Fix admin virtqueue use-after-free
 after driver unbind
Message-ID: <20261228072034-mutt-send-email-mst@kernel.org>
References: <20261222153907.3967572-1-shshitrit@nvidia.com>
 <20261222153907.3967572-2-shshitrit@nvidia.com>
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
In-Reply-To: <20261222153907.3967572-2-shshitrit@nvidia.com>

On Tue, Dec 22, 2026 at 05:39:06PM +0200, Shahar Shitrit wrote:
> vp_del_vqs() frees the admin virtqueue but leaves vp_dev->admin_vq.info
> pointing to the freed memory. When the virtio type specific driver
> unbinds from the virtio device, the PF remains bound to virtio-pci,
> so virtio_vfio_pci can still send admin commands through it for its VFs.
> 
> For example, unloading virtio_net from the PF and then stopping a VM
> with a VF bound to virtio_vfio_pci triggers an admin command to stop
> the VF. This command accesses the freed admin virtqueue and crashes
> the host.
> 
> The pointer used to be cleared on deletion, under the same lock that
> admin commands ran under, so such a command failed with -EIO. The
> cited commit removed both, assuming that no VF exists once the admin
> virtqueue is deleted. That is not the case. The admin virtqueue
> belongs to virtio-pci, but it is deleted with the other virtqueues
> when the type specific driver unbinds. The VFs are removed only when
> virtio-pci itself unbinds from the PF.
> 
> Clear admin_vq.info under the admin virtqueue lock when deleting the
> queue, and check it under the same lock before sending a command.
> Return -EIO if the queue is gone, and skip admin virtqueue cleanup
> if it has already been deleted.
> 
> Fixes: 4199107e3912 ("virtio_pci_modern: treat vp_dev->admin_vq.info.vq pointer as static")
> Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
> Reviewed-by: Feng Liu <feliu@nvidia.com>
> ---
>  drivers/virtio/virtio_pci_common.c | 11 +++++++++--
>  drivers/virtio/virtio_pci_modern.c | 15 ++++++---------
>  2 files changed, 15 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
> index 79d3395f37050..806d26dedc8d9 100644
> --- a/drivers/virtio/virtio_pci_common.c
> +++ b/drivers/virtio/virtio_pci_common.c
> @@ -274,11 +274,18 @@ void vp_del_vqs(struct virtio_device *vdev)
>  	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
>  	struct virtio_pci_vq_info *info;
>  	struct virtqueue *vq, *n;
> +	unsigned long flags;
>  	int i;
>  
>  	list_for_each_entry_safe(vq, n, &vdev->vqs, list) {
> -		info = vp_is_avq(vdev, vq->index) ? vp_dev->admin_vq.info :
> -						    vp_dev->vqs[vq->index];
> +		if (vp_is_avq(vdev, vq->index)) {
> +			spin_lock_irqsave(&vp_dev->admin_vq.lock, flags);
> +			info = vp_dev->admin_vq.info;
> +			vp_dev->admin_vq.info = NULL;
> +			spin_unlock_irqrestore(&vp_dev->admin_vq.lock, flags);
> +		} else {
> +			info = vp_dev->vqs[vq->index];
> +		}
>  
>  		if (vp_dev->per_vq_vectors) {
>  			int v = info->msix_vector;
> diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
> index 28ccb2130e277..107f3d868aa79 100644
> --- a/drivers/virtio/virtio_pci_modern.c
> +++ b/drivers/virtio/virtio_pci_modern.c
> @@ -85,10 +85,6 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
>  	unsigned long flags;
>  	int ret;
>  
> -	vq = admin_vq->info->vq;
> -	if (!vq)
> -		return -EIO;
> -
>  	if (opcode != VIRTIO_ADMIN_CMD_LIST_QUERY &&
>  	    opcode != VIRTIO_ADMIN_CMD_LIST_USE &&
>  	    !((1ULL << opcode) & admin_vq->supported_cmds))
> @@ -97,10 +93,11 @@ static int virtqueue_exec_admin_cmd(struct virtio_pci_admin_vq *admin_vq,
>  	init_completion(&cmd->completion);
>  
>  again:
> -	if (virtqueue_is_broken(vq))
> -		return -EIO;
> -
>  	spin_lock_irqsave(&admin_vq->lock, flags);
> +	vq = admin_vq->info ? admin_vq->info->vq : NULL;
> +	if (!vq || virtqueue_is_broken(vq))
> +		goto unlock_err;
> +
>  	ret = virtqueue_add_sgs(vq, sgs, out_num, in_num, cmd, GFP_KERNEL);


Actually... wow. GFP_KERNEL under a spinlock. And we never noticed.
The locking has to be rethought here.


>  	if (ret < 0) {
>  		if (ret == -ENOSPC) {
> @@ -354,10 +351,10 @@ static void vp_modern_avq_cleanup(struct virtio_device *vdev)
>  	if (!virtio_has_feature(vdev, VIRTIO_F_ADMIN_VQ))
>  		return;
>  
> -	vq = vp_dev->admin_vq.info->vq;
> -	if (!vq)
> +	if (!vp_dev->admin_vq.info)
>  		return;
>  
> +	vq = vp_dev->admin_vq.info->vq;
>  	while ((cmd = virtqueue_detach_unused_buf(vq))) {
>  		cmd->ret = -EIO;
>  		complete(&cmd->completion);
> -- 
> 2.49.0
> 
