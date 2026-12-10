Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936083;
	b=RA4AbO75okQozjN3nmcTu1XslHsTDF81RZZ+p5LC1V+S5RIvczD5rzrAEEaPcj4CMz1K
	 0nnSJoxEe5A1fQ96ltP/8f4DuJY/lSq/gKqiB1xQclPCxT4sbxYDm5HfX8ce6AIIoSsNs
	 qBi1iNSPbNG7bUIWuQTbfu7723+tiu5we0q/auszAj8TVBXOdLkjQhddC/C5O6B0qBALA
	 DeOyOLNYhwymccL0yR7vhnvC/y7Yc9uMc4PVYkudRT44Gb615EQoPwEWj09PBM7uQeYAR
	 bT6rH1hNcxC3Omh7SyZC4Qm0hhGbg5/KgApoFBOOJtmAJERDZNk7dgNOdopPfQAvJRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936083;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=5tTZVMU39HV+DgzkTHrSmBPKB37suH6AuugiPio7rJM=;
	b=a3u1TyCc/3wvd8T3C66R1sb/ZRrESbqvkvFm8zYAx+eg1/6+A4q86PBvvfU7gVY5zXZc
	 gHr7Z1HfGuTyHNXNAmJIhuDUY0BXK60cvm2z38X1xHYHRnimnCYQ7XqZn0p6LC+pXrCQL
	 wB8etJmaH0hDutUJVA7Pntemk7SkrohYP5WE9Tvnyu2VdZCO5ws5TEehjg9S3chlBT9us
	 nq+5+IZPqeql7ktWQ6aY3jKcVqQHddJZ8NEI9w80CyAtXTjr4dQpS5Vg4MF8TokCtsReY
	 vT48Loyy4+12Pq/6aJ9KMzV3dvEffQs1AmrbLYW6+TOX/8TfPxOsx30xkY8ISQrxfJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="B/bkTTXP";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC454606A33A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC454606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B/bkTTXP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796936081;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=5tTZVMU39HV+DgzkTHrSmBPKB37suH6AuugiPio7rJM=;
	b=B/bkTTXPElryPg59KOnRzipynlgCFUusqQbp3ddJqYbIGLdorAl+qvTU0ruRNuLecYvr+n
	TnTWLrZPUZSNZKV29nweCDOV7zsY5G9ebM1M4MBhs4XRt0IdO1Kv/uuJUkC4zZ5suGrRTc
	b1Zg4U2pcTkkFUgMb5RxkS5FSfwm8vY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-167-eHq5-JqbMbWmV3ZgsUrcMA-1; Thu,
 10 Dec 2026 20:54:35 +0000
X-MC-Unique: eHq5-JqbMbWmV3ZgsUrcMA-1
X-Mimecast-MFC-AGG-ID: eHq5-JqbMbWmV3ZgsUrcMA_1796936074
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4D9B0195604B;
	Thu, 10 Dec 2026 20:54:33 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7AA8C1956086;
	Thu, 10 Dec 2026 20:54:32 +0000 (UTC)
Date: Thu, 10 Dec 2026 15:54:31 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org
Subject: Re: [PATCH v2 0/5] vhost, vduse: honor IOCB_NOWAIT
Message-ID: <20261210205431.GB401640@shajnocz.csb>
References: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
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
In-Reply-To: <20261209-nowait-vhost-v2-0-4fdb58124b3c@kernel.dk>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On Wed, Dec 09, 2026 at 11:35:48AM -0700, Jens Axboe wrote:
> Hi,
> 
> vhost-net and vhost-vsock IOTLB message reads and vduse request reads
> only look at O_NONBLOCK when deciding whether to wait. Treat
> IOCB_NOWAIT the same way and set FMODE_NOWAIT on the device files, so
> RWF_NOWAIT works and io_uring can attempt these reads inline rather
> than handing each one to io-wq.
> 
> FMODE_NOWAIT covers writes as well. Patch 1 fixes poll never reporting
> the vhost IOTLB file as writable, which on its own keeps an io_uring
> write to it from ever completing. Patch 2 lets an IOTLB message write
> be done without waiting for the device and vq locks, and patches 3 and
> 4 then honor IOCB_NOWAIT for both directions. A vduse write doesn't
> wait for anything as it is.
> 
> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> ---
> Changes in v2:
> - New patch 1: report EPOLLOUT for the vhost IOTLB file
> - New patch 2: IOTLB message writes can be done with trylocks
> - vhost-net, vhost-vsock: honor IOCB_NOWAIT for writes too, rather than
>   have an IOCB_NOWAIT write wait for the device and vq locks (Sashiko)
> - Link to v1: https://patch.msgid.link/20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk
> 
> ---
> Jens Axboe (5):
>       vhost: report the IOTLB file as writable in poll
>       vhost: let an IOTLB message write be done without waiting
>       vhost-net: honor IOCB_NOWAIT for IOTLB messages
>       vhost/vsock: honor IOCB_NOWAIT for IOTLB messages
>       vduse: honor IOCB_NOWAIT when reading requests
> 
>  drivers/vdpa/vdpa_user/vduse_dev.c |  4 +++-
>  drivers/vhost/net.c                |  6 ++++--
>  drivers/vhost/vdpa.c               |  2 +-
>  drivers/vhost/vhost.c              | 42 +++++++++++++++++++++++++++++++-------
>  drivers/vhost/vhost.h              |  2 +-
>  drivers/vhost/vsock.c              |  6 ++++--
>  6 files changed, 48 insertions(+), 14 deletions(-)
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261207-nowait-vhost-4c67e8aae842
> 
> Best regards,
> --  
> Jens Axboe
> 
> 

Reviewed-by: Stefan Hajnoczi <stefanha@redhat.com>

