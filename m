Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145278;
	b=ciYKT5hIjY8tYOEzm1iPeoT3Nkk8xR+lwGHyuI7vVlLSJYVxNTJdTwsnM0hD9t9EYw3Q
	 yTPIEnJEIrDcQZh7HUrQ6zJ16jf8urbiDkAVza6lI6uBxtiCJCIW9Mq3IWRCzOpJ0xnbq
	 tiuRolb3ZSsHp0xNwiKUTREAgNNupQqV3Gfl/gPlyeIb56LGk2D0CHg0XQlvvBV8yoGBn
	 lP+pXqCN3HRlkPsDKwwWJtjG/cd8I2se9JfaWMH3tDWM6txdgV7ITg5KpFZqAAqVkUJ/p
	 D0kBo5SXfNiz4oAOkXdox38hpIzmLJzp++DCIFToinjlviKjOLq488Kxk5sIbFiV2wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145278;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
	b=GQA0ZjWRUZBuowl1+5dr+PcP7ZQCJYYYm/HQ4yaGyIO+7w6rAuysRSVH80qrkSIm4XoN
	 rYJ+x62D/rzU6km8XyB432ZdxFgzYfBQQv/UxiVu92KBtgRcwGhJGFq9Su3NOLcurITPL
	 K8hJ5XMzkBDhDXHTlszDNmvY9by6nI0niyRCvzMfQyJN3FO7JCvKov2B+ss6vy5HAdOQB
	 p/vhqS3nJ5DAD9Af2A2xM0/8F5yZWVNv3ZqqIGefvZGaG319+Rux8MYB7x4XA31TfwN/Q
	 4EqAflye6lj+nKqtmA9YgrfBcm9SFHbGxDqS7LJtUpEnEG/nOZVPHM1+m72Ix81pS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RwWuObfo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KgrUx3MK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1926F606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 17:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1926F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RwWuObfo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=KgrUx3MK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796145275;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
	b=RwWuObfoocYaGW1B77XBM3jYePKvO5p3eFHiOttrtLcdur7xfXanqitSi4FgeHGpIMjiZe
	wLhmVu/zrLGDM7buxNAz3W1DKA6WBqYosuz1H6ePCkoXHJiuKMlbc0LKlVQLjeDqooDMJ0
	yTjZ/JGpRmSKnz2WrA5FFXnfLY4/69g=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-98-v2ug1W6sNSOTRKiM82XKCQ-1; Tue, 1 Dec 2026 17:14:33 +0000
X-MC-Unique: v2ug1W6sNSOTRKiM82XKCQ-1
X-Mimecast-MFC-AGG-ID: v2ug1W6sNSOTRKiM82XKCQ_1796145272
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so5588453f8f.0
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 09:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796145272; x=1796750072; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
        b=KgrUx3MKo5Fk5mtQgt0jCourwYqHbsuOmkWLqfcg9557JDh/+jPKx7wU8ZnMZrIFHZ
         zbcXc3Lsy+pyaJnsy9jrq/nVOhsJ9cd7Qvm0kXzVBl3mgRZDJnrY93LNkdo53ScZYQCj
         6ba83oPTRiA9pG0yw2cftxvGfMzrUsIhTYTJ6b7fE2HDeatataO28TaqrJwfx4/gkObH
         atwbMLGxyYqAhB5sS5Q/mGtEO2ngpQRRcU+OwWOSMvnn7jac1RcpWdf0UUs6TpqXGA0Z
         l4rwj5AC7ASgUoCgsZBNusvWfuVUl7ooIXsY15ojovSM2g7uM7Zlb2KfPobuK/f6evlX
         RhUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145272; x=1796750072;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mfjqNq9VqxcqXovfZtwwxbzJ3ttiqS98gJfYWbASCD0=;
        b=graK3rEfPCxvpFD0UKFZ42rgtjOE4Idje2ALLb/5ZkAR2RExV8l643PlAwWZWaw07A
         gUuZH6o33/CuoW2f7sC/sPbQ1yRaMChvfb4HJTl4h2RW5q+CwxmtJav196Uf+Bwe1bkB
         ZgZIHGaWy0R6YpcKv6b462UvHts7xg72J3vfgM4OwN+U6fYiCmBs+rcex14U5JsBvb1b
         TdKPIQola3DvPVFeHt6KyZCrs9SaOQ+ZWVDnKI5MqsE4TPNM5bUe2Y2iIa3u4t7CgEbN
         o9LhH57URzOa54cVpGzDsg4s47mPZ1SmNOYaMPyNqy7U+WCl0/AduF2inhIOaDVul6cb
         e/Vw==
X-Forwarded-Encrypted: i=1; AL+hErEOUuQZio9JP8qWJMy1PZgy/FJJpSgwQSTxFSKB/EY0ZEsXpWiMMztBPrpcek8gr3ZLIGLacCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jj15xslT61C8TLJRgvW/aHV2xANlAz35iDddMVFX/QNYNojvj
	/74KlLYFYhdnFYdo/6ZvCHJgqaZwcs5d+gDByXpAiRc2Ls/9kIp6tYU8P9hcqcp9oxoffYqsbaL
	lfBopWpbRXuD8U1cYSkwPBO78/GSjy0q9Y3/8FQpQLp4Z1Vh+gocB6E5uOA==
X-Gm-Gg: AZFdTZf3/lxuraj/J6foPa6owB6/by9YmIaHYqSi0MT6C7/l/9Rv79LTo52kSnSbdKN
	3qKLIKgYrrRqdDiwTm6ylGXfd+6+3csnKl3vz/nnNDy/6lvH4kyO7ZmRcFDAGE+rrJ5L+SMNO5Q
	gTOVA4hNcNoJG74Bw6LIgu/Urn0kBiFcWGfu9HisK5eAtz7VpwI+QMkrZ9hOsNXn2mxhb5VkBQx
	SFCb4AKcOOoJU9d3iLsTi9h8uBHaF2+UMLiPFhcqbwuhJyUhzRWZ2XZr6hR8BtwpnUzlw2wjnpU
	9DOqnqaFOpG8rPgaj8Z89UrQ4YHCYKzOxRWAmBtKMpeSqIs8d6q/QxHGJc3HU9OrfDLH/kOsygc
	YkwfTRptoIltaTT8TVYUOzT3MFKD5kYxV3cTvr1HIr3Nk8CTCuXzTksn2T50Gqu/U/YIcB6MIXF
	ji3OTTDHXNcbCYxw==
X-Received: by 2002:a05:6000:4616:b0:4a8:714:7ae2 with SMTP id ffacd0b85a97d-4abb32a3f61mr73047884f8f.29.1796145272302;
        Tue, 01 Dec 2026 09:14:32 -0800 (PST)
X-Received: by 2002:a05:6000:4616:b0:4a8:714:7ae2 with SMTP id ffacd0b85a97d-4abb32a3f61mr73047811f8f.29.1796145271739;
        Tue, 01 Dec 2026 09:14:31 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b1ed8b6a05sm46949361f8f.43.2026.12.01.09.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:14:30 -0800 (PST)
Date: Tue, 1 Dec 2026 18:14:23 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Bilal Hashim <AeeSec@126.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio Perez <eperezma@redhat.com>, phind.uet@gmail.com, 
	kvm@vger.kernel.org, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vhost/vsock: wait for RCU grace period before
 rehashing CID
Message-ID: <aw8AB7LztgwYqBbd@sgarzare-redhat>
References: <179602872770.13688.17108715679213800277@126.com>
 <aw7fDHS1lUMOlvb2@sgarzare-redhat>
 <179614298864.2872.3567081270371906851@126.com>
 <20261201115614-mutt-send-email-mst@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261201115614-mutt-send-email-mst@kernel.org>

On Tue, Dec 01, 2026 at 11:58:42AM -0500, Michael S. Tsirkin wrote:
>On Wed, Dec 02, 2026 at 12:36:28AM +0800, Bilal Hashim wrote:
>> In vhost_vsock_set_cid(), when a vhost_vsock instance already has a CID
>> assigned, hash_del_rcu(&vsock->hash) is immediately followed by
>> hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) without
>> waiting for an RCU grace period.
>>
>> Reusing an hlist_node that was just removed with hash_del_rcu() overwrites
>> its next pointer while concurrent RCU readers in vhost_vsock_get()
>> (called from vhost_transport_send_pkt(), vhost_transport_cancel_pkt(),
>> vhost_vsock_reset_orphans(), etc.) may still be traversing that bucket.
>> This can cause RCU readers to:
>> - jump to another hash bucket or terminate early, missing unrelated active
>>   vhost_vsock instances (for example causing vhost_vsock_reset_orphans()
>>   to reset healthy connections or vhost_transport_send_pkt() to return
>>   -ENODEV); or
>> - loop indefinitely inside an RCU read-side critical section (RCU stall /
>>   soft lockup) when two instances in the same bucket are repeatedly
>>   rehashed via VHOST_VSOCK_SET_GUEST_CID.
>>
>> Fix this by returning early when the CID is unchanged and calling
>> synchronize_rcu() after hash_del_rcu() before modifying vsock->guest_cid
>> and re-inserting into vhost_vsock_hash.
>>
>> Found by manual code inspection.
>>
>> Fixes: 834e772c8db0 ("vhost/vsock: fix use-after-free in network stack callers")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Bilal Hashim <AeeSec@126.com>
>
>Some process comments:
>- pls include net/net-next [PATCH ...] to indicate the tree this is
>  against
>- send new versions as a new thread not as reply to the old one

- answer reviewer comments/questions before posting a new version

Stefano
