Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144333;
	b=IAiGkE6PuZL0xxL7Z0u/9sxz8KIZSlPhOse25Y3IXDRKa2y4O9WNKtIGTxMVm4cvtjBe
	 s2Xp2UzBOCUwJGLpM9TkOHFOCY03lSKb4LCmz81CkXuyz+bdO7GBlVT3Rj0Yu/yGfixty
	 SQ3wOB6pmrxzEaaa6rQo/uKkUZl2lk+58xIXGYAA5kcIFbqAw3u7oZk+M1/iP9keNiD6t
	 1tOWyBqMt62LI/Oih75kOq63444cn4h2fnS3oa1LqDOSRdWTcrTd/3sNxzbLarCU682aL
	 kva1UovEGRLGU9tmU+WnBzZ/ci84/awGEh9LGrPUJXaZQfxJe7YIPFZUExZExDfAKmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144333;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4+0eNwziAEFrpY1C06WPxtp+rK/4xdBpSDPXugSrDbM=;
	b=NBiNJa3qPvwsk7uCy6zfdKZ/G/0oQOeegBC+VuHEJ0k8fZxaD5k42x+iTxldA+2scLV1
	 EX/6whPwBjxb8Ob0ldlfPjRQxytoNDRhwIMu0lVKAtk+NUzV5MtO22MRgcfnC9Tboo3+M
	 ieDZYm5h8VE6mbEFaZf0EjuxYSDCq4iG5kgpsOF8ZUP/+GxIvZtOBFxXcEK1Jib9P2+4H
	 vtRlnrg9XoeKBzg/KrtYgDB3Dt/70uM6rSjVdsud9Wf7rsMzf6zimsTzU4lSTP16e8rMK
	 LDE8R1PF1sM149/UFjiKRsIOaM+lqOqAEQbVx3Q7rFk+5PUXpEJ4KMHltuw5aDMoDCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NKIGxHdD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Dby+db6P;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE01606A32A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 16:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE01606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NKIGxHdD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Dby+db6P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796144332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4+0eNwziAEFrpY1C06WPxtp+rK/4xdBpSDPXugSrDbM=;
	b=NKIGxHdDHy0SCu8RtwxmjcQ4gJ7KkokrVh9S8wixEWUbIzDzJhd0OPxVUB0J4OaN8LsNSP
	o62qij4ysNw1O3GcBQjYo0soEeosVJ9wKka1CdVXoosvw6j1eRfGrKE5YWxgzqrSU+aUA4
	EzWp/dydGpAX+RKAS7bu2AHXZEG33OM=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-81-gmAne3oyPPGgaAr1l2lPig-1; Tue, 1 Dec 2026 16:58:47 +0000
X-MC-Unique: gmAne3oyPPGgaAr1l2lPig-1
X-Mimecast-MFC-AGG-ID: gmAne3oyPPGgaAr1l2lPig_1796144326
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so104974425e9.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 08:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796144326; x=1796749126; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4+0eNwziAEFrpY1C06WPxtp+rK/4xdBpSDPXugSrDbM=;
        b=Dby+db6Po3CJ7Y01uljlJuShxfzHUwspPaorB1WVEo4Sc4gyHeB+6wKKoO51qHwGMG
         J1iAdQ1nzwV3XbfvA05zx7kaHhp8ja6y7sO3mPUIjAodl/YsNMSNCptYd3pVD+2x2kuS
         PNz2OhVMUJiZt6NWF7vNU7kks5nxNQeIrlEiQRWdjvalI3oOvOP2x6IVosezTCxMDCz1
         DEFv8uya1x/BcuTZG6j0QkV4TPZoxBgtXoWTQgrtJ2kcVrO3tBNAljsAArzfjkv2QMk7
         6fbosgbkGYOyvmHBdmhDaEuE9ALPx30IyeGDky0GJa/7u2UoDQnAi1cBsZKWyujgNBj1
         6l2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144326; x=1796749126;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+0eNwziAEFrpY1C06WPxtp+rK/4xdBpSDPXugSrDbM=;
        b=tSpC+8qw+FojyWQbn2j/Xrz2wPGwQXzTC5aYWbKwES2SvSsEuZ+5JMzZ0JowoNdERI
         UBsF8CqTH3Fb/d2b53creFGRop+B/eO+hSqtCzRpHgVC+dAukJ7/SnNGBwq0fVObhPzm
         /lckcNDN6iSkJTlbqOEeSnl3r1ogkuU1RNIWYmWT5Txcp/0988SbcgP7ERsEZZ+00nJl
         UsV8gsyQ1I7kgWoWRUN/k17/Hl5r9I0MWq2kBJkMEVanVk6PllQJ4w4VNycHu2PWAqxe
         uMEaYEe39fG332jHFlmJM2RU1U3rCUQaVs9+lAhE0X7d0+OG991gh9fyjFaMIhH6j0qf
         EZNQ==
X-Forwarded-Encrypted: i=1; AL+hErGwBPB+QnK2qcMpzzpfY2rHs0xzLtWJNcZP9rXRUOtKB8eV/IZsV+oJuXvaHcN7sr03H7LrQAg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HcWB3YtQ+jJxV/gUf9GfWHUUQez0S1D+a27vCwEzsVxBr4nQ1
	Zcy539zmfq6esqPPElqT30eVmfsnb8K+Cih/IpuTp7FO0FNph5Yd+ZooeIPdHRZ2P4V50Zy3oin
	J3t+0H1r7yaM7XmDyqxOWBTZDr+ULBxQke+ECC2ZJRETMf1ON2ROA6bKCZA==
X-Gm-Gg: AZFdTZeASBZ94nU8G2EuyU5yuO4I4Zq+EOrVTPJGOjJfN7tqdm/wWwXAGn4D6vZ7/yR
	uGKBl2VelElpK6nG1QzNTWOlaC7x4yoVTVp0yRnFMgpIBJEC0/gPd6BqgrSoskcOv+Kgf0nIr56
	BOeS8SZQMrPZIU7el+ZGNl/PfINFqu47fKXDqltxUUpJJtMB1Iea2zb6Y/T7WArtl71O/scij4s
	6D3VGMpQVJmK0tsVmNCb/VJKsj7Pzcz9zqJR4/LGDHkWzd5mofxs8EEylaCd53xZe4/9gvTMsBv
	M+ku0cHenAtJx1Gt+PCpYozRt9lgrW/bqX1rqGd/BxMocOii7wFrgVo2JqvBn8gX4cMbzdR1gLO
	JBnkLKcgYnxBcDVRHb0vHabV4Kj9Sopa30nsLOvplpQ==
X-Received: by 2002:a05:600c:1548:b0:4a3:5aea:21e5 with SMTP id 5b1f17b1804b1-4bb887fe7e0mr771655115e9.9.1796144326237;
        Tue, 01 Dec 2026 08:58:46 -0800 (PST)
X-Received: by 2002:a05:600c:1548:b0:4a3:5aea:21e5 with SMTP id 5b1f17b1804b1-4bb887fe7e0mr771654405e9.9.1796144325622;
        Tue, 01 Dec 2026 08:58:45 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1384986405e9.13.2026.12.01.08.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:58:44 -0800 (PST)
Date: Tue, 1 Dec 2026 11:58:42 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Bilal Hashim <AeeSec@126.com>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>, phind.uet@gmail.com,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vhost/vsock: wait for RCU grace period before
 rehashing CID
Message-ID: <20261201115614-mutt-send-email-mst@kernel.org>
References: <179602872770.13688.17108715679213800277@126.com>
 <aw7fDHS1lUMOlvb2@sgarzare-redhat>
 <179614298864.2872.3567081270371906851@126.com>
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
In-Reply-To: <179614298864.2872.3567081270371906851@126.com>

On Wed, Dec 02, 2026 at 12:36:28AM +0800, Bilal Hashim wrote:
> In vhost_vsock_set_cid(), when a vhost_vsock instance already has a CID
> assigned, hash_del_rcu(&vsock->hash) is immediately followed by
> hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) without
> waiting for an RCU grace period.
> 
> Reusing an hlist_node that was just removed with hash_del_rcu() overwrites
> its next pointer while concurrent RCU readers in vhost_vsock_get()
> (called from vhost_transport_send_pkt(), vhost_transport_cancel_pkt(),
> vhost_vsock_reset_orphans(), etc.) may still be traversing that bucket.
> This can cause RCU readers to:
> - jump to another hash bucket or terminate early, missing unrelated active
>   vhost_vsock instances (for example causing vhost_vsock_reset_orphans()
>   to reset healthy connections or vhost_transport_send_pkt() to return
>   -ENODEV); or
> - loop indefinitely inside an RCU read-side critical section (RCU stall /
>   soft lockup) when two instances in the same bucket are repeatedly
>   rehashed via VHOST_VSOCK_SET_GUEST_CID.
> 
> Fix this by returning early when the CID is unchanged and calling
> synchronize_rcu() after hash_del_rcu() before modifying vsock->guest_cid
> and re-inserting into vhost_vsock_hash.
> 
> Found by manual code inspection.
> 
> Fixes: 834e772c8db0 ("vhost/vsock: fix use-after-free in network stack callers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bilal Hashim <AeeSec@126.com>

Some process comments:
- pls include net/net-next [PATCH ...] to indicate the tree this is
  against
- send new versions as a new thread not as reply to the old one


> ---
> Changes in v2:
> - Drop READ_ONCE()/WRITE_ONCE() changes on vsock->guest_cid, which are
>   already addressed separately by Nguyen's patch (thanks to Stefano
>   Garzarella for pointing this out).
> - Update Fixes: tag to 834e772c8db0 ("vhost/vsock: fix use-after-free in
>   network stack callers"), which introduced vhost_vsock_hash.
> ---
>  drivers/vhost/vsock.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
> index 88a3103..622b9cc 100644
> --- a/drivers/vhost/vsock.c
> +++ b/drivers/vhost/vsock.c
> @@ -856,8 +856,15 @@ static int vhost_vsock_set_cid(struct vhost_vsock *vsock, u64 guest_cid)
>  		return -EADDRINUSE;
>  	}
>  
> -	if (vsock->guest_cid)
> +	if (vsock->guest_cid == guest_cid) {
> +		mutex_unlock(&vhost_vsock_mutex);
> +		return 0;
> +	}
> +
> +	if (vsock->guest_cid) {
>  		hash_del_rcu(&vsock->hash);
> +		synchronize_rcu();
> +	}
>  
>  	vsock->guest_cid = guest_cid;
>  	hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid);
