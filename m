Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986778;
	b=IHccbVm8DeROr86gpI1RjZDPZ02rDKJBzfLtrkGVS4qX1W0RVgB4fwsaiLWL3G50FvFI
	 xB9uuKdz6dqkMaH8RoeWJ/+Izw+TuB/NET6InW9AdiEy4h82SJoLaf+alJL7wJBB80a6M
	 tp8AhhPfr30HzFN9qDLx6uCWDdi/YdxI7yphYIyoGqi3QWBM2dE9PEns9gctsV4JufyB2
	 8dhVVIe6o/UQE/a07blCTj7TJtVX6hu00WkRonHT8I6qGipbzh0+WnUVE5A5mis61mulx
	 EMRURSzqesb+QNQXMDuzPFUz0rSKkw33k5buk3pDFS9Y/st1WuHl449FED5nSnDG/TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986778;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
	b=ibfPlnwH/nbUzi/EQy36El+kDaSvdoaAZdTaxRs8wO0qTka9+apZRtm5jGhOjRd1pFg/
	 jlxDFXIGxoBRHEYusyj5I0JUZKJ65xb+kRh8Nzm8reabtEyqaHEnv6U6YJkobg8ZcT1o6
	 /CKKWethf0duo7OZuRE6S4IngwOrpXm7cxlzbNisgm4ZjEiIgRdPBtdbhylw0W/eZHg6p
	 IdnwMtEH8dRmB6ofGrSJn/0LtL0TPOd24buAkbFMO96yuf7PB6rFQozJktzICIlTO3wJ4
	 AXpZquuDBQ/mlqFrU3TwFJ6aqSIRF6NTahsMk7qD9ElhWbPpcjz7MSfj/c3SsfIXhbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWOJJHBN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IxaZp6lz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EAD606A330
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 10:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53EAD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWOJJHBN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IxaZp6lz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
	b=SWOJJHBNTml2mAYoYZlE1qrIEVWpM6oJ5dbzWoi3wiXVut5PH0UVJnsm+W+qN5hYrZb8oH
	5oxbrjY8GspDuHq3G0a7Aizx5LwRds/zvvPEENvAgYLx9ryLBoIUivTXVLe3ZGWpSzIbgy
	uDQTcubTITfQhc1aqtO6zvlOBgS+7TU=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-73-lpAzhlPePuaJLv9Krw2x9Q-1; Fri, 11 Dec 2026 10:59:35 +0000
X-MC-Unique: lpAzhlPePuaJLv9Krw2x9Q-1
X-Mimecast-MFC-AGG-ID: lpAzhlPePuaJLv9Krw2x9Q_1796986774
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc1a133e70so3922985e9.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796986774; x=1797591574; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
        b=IxaZp6lz5Q4EGiQ6XvptToIvb3Ie/fgsX+TTR0bOp9RzdCK1EJkNwbaxjjBWJi0dKQ
         fWKzsn9Zre8TdmWl2kzutqu2aZ3+s5vO8slJ1thdB7ge91VqVrSlah8/3ECahmiFUFVV
         e5B/7qSJdkTGmbcYEVdyKxdhLMCGtlNm73BcLKG29iUzfFM7x9VTqtM32laV4vrBOT6j
         vgvBoQuZThTgzh2NcgwQnAzPq91Glw9P9SBz3VSRySI7+unBnWymWnwYB84ENXjY+dAa
         ZA+2CmcXU21mEnU9oYKnnprfTSTJTWQ/L2kj0LHg4mwac+T/ZqiLo6Xc2PB/RM0nrHvh
         FF5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986774; x=1797591574;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
        b=Qtuz73cDJjqxi8itn7DDH6NLubokdpa22XQbtcPvdj3Mk4OjZYyMLKu+1OskrXP2qs
         7Hvjz9Wphr8JTsZnTWipr3Gy8LkSF+rIuBU2HcO4ksfNMNBuq4ZEX0h4BJ4aBn0uT/gR
         z4eNiccgs2SE8+hzp+H7+XIYc26rimlg1kM5HjrGQfyghS/ON9FXk5486GqhE4dEbH1X
         EpV/PfN/mkiN1V9d9hHxM9FVeaE7n0vGwqoFIKjrbVUGcjoJpfMPCJITJ3xCe/LyZFHU
         fJQUgSQ1T4GT/0r+xlwgsDqHwvZvsnpjEb7hlWljxTZoURPm2MVJnx4E/gjikMOCBoUy
         jI9g==
X-Forwarded-Encrypted: i=1; AL+hErExztgEXeCbs4+OmhWI0pi6MXLDCuEmRR2SJTey6erFNXN/xxYto6ChtpmTir+Sq99nD6b4Y4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cIXEMn0mxTbKe77Cmu8/SllGZI0kgZDCeS/4GcDGJFH+y+F8C
	yUNNdRstdaWcAykVXBcTPs7tvZiz7XwJBc0kw5LmKH5ui1iLNyqwU7sPaLvtVWm2Yo/1AL4jA1B
	FwNxsZ4XhCSLo6mBSpcNd+sxw54gmIhKDtBRc9RbSaXE/rpmuJXhCecWJCQ==
X-Gm-Gg: AZFdTZfGrjKJ7Vkit7oSOeBI4hA+mQQ9BJHBBw7f9ZbXxAiFQ78iXTmoFKYapx5LkM8
	RIOGx39ybZQezRr9DlRdx6ugtDQvkB8qYsmR784aq/61xqgyy5dCIROPpHQ0g0SbnFL+HenX2vQ
	0u5fHeC6KukxgWYbMAGOdfd00OqIjHZFmRsqSTxgamFP6K1V7ttsZPp+z8ruuZ6z1ncbAiMb04R
	5qutXOjn16/7ufJsdmMXbGjTbDUUuZoA7RtzCwtyiO1IhDfUza2tblJYJ96PhrK3gIF7yLZxlmb
	zDHJH3pOaj+/xXb0xdwD6xoYmqHIpLMjHkKRiKdnLGJ2WYVNBmTqRHEqp9dgZDjmo2GRnN4hzRV
	BaeprUkA0nm81Qbpb4KDs3tgAB90f6or1ryiJvetYQ01+j5LBAO6dxQ==
X-Received: by 2002:a05:600c:4ba3:b0:4bc:eb1:5575 with SMTP id 5b1f17b1804b1-4bc2c0786admr16910215e9.16.1796986774363;
        Fri, 11 Dec 2026 02:59:34 -0800 (PST)
X-Received: by 2002:a05:600c:4ba3:b0:4bc:eb1:5575 with SMTP id 5b1f17b1804b1-4bc2c0786admr16909945e9.16.1796986773872;
        Fri, 11 Dec 2026 02:59:33 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b336bsm4863386f8f.13.2026.12.11.02.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:59:32 -0800 (PST)
Date: Fri, 11 Dec 2026 11:59:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Krzysztof =?utf-8?Q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 guest_cid
Message-ID: <axvXbpa4TFiraWd4@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
 <axFG8LeimFx1Zrk9@sgarzare-redhat>
 <179630003262.439139.12879743486189024236@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179630003262.439139.12879743486189024236@gmail.com>

On Thu, Dec 03, 2026 at 12:13:52PM +0000, Krzysztof Woś wrote:
>On Thu, Dec 03, 2026 at 11:43:29AM +0100, Stefano Garzarella wrote:
>> 1 commit for all of those fixes?
>>
>> BTW it seems your LLMs are founding the same issue in the last weeks,
>> so, please, before posting a patch, can you check if there are patches
>> fixing the same issue?
>>
>> Please test those patches already posted, and comment on them if you
>> think they are not complete.
>
>Hi Stefano,
>
>My sincere apologies for the duplicate submission and for bundling
>multiple changes into a single commit. This is one of my first kernel
>submissions: I checked torvalds/linux HEAD (d06ce6f1eb5e) without
>checking net-next and lore.kernel.org/netdev first, and I should also
>have split distinct changes into separate commits. Going forward I will
>always check net-next and lore/Patchwork before posting.
>
>Please drop/ignore this patch in Patchwork in favor of Nguyen Dinh Phi's
>merged net-next commit c68d8b4cb2e7 ("vhost/vsock: annotate lockless
>accesses to guest_cid") and Bilal Hashim's v2 thread
>(179614298864.2872.3567081270371906851@126.com).
>
>Looking through Bilal's v2 and Michael's hlist_nulls follow-up there,
>two small notes in case they help that discussion:
>
>1. On Michael's question whether synchronize_rcu() runs on every VM
>   boot: on initial VM boot vsock->guest_cid is 0 (kzalloc'd in
>   vhost_vsock_dev_open()), so synchronize_rcu() is skipped and only
>   triggers if user space calls VHOST_VSOCK_SET_GUEST_CID again to
>   reassign an already-configured fd. Still, holding global
>   vhost_vsock_mutex across synchronize_rcu() blocks unrelated VMs'
>   vhost_vsock_dev_release() and SET_GUEST_CID calls during that grace
>   period, and leaving vsock->guest_cid non-zero across synchronize_rcu()
>   lets vhost_vsock_handle_tx_kick() keep accepting TX packets with the
>   unlinked CID until guest_cid is updated.
>
>2. On Michael's hlist_nulls sketch: get_nulls_value(node) != bucket
>   catches cross-bucket moves at end-of-chain, without needing
>   synchronize_rcu(), if other == vsock returns early. One subtlety is
>   same-bucket CID reassignment (e.g. CID 3 -> 259, both hashing to the
>   same 8-bit bucket): if two instances in the same bucket are
>   repeatedly re-added at head via hlist_nulls_add_head_rcu() without a
>   grace period, a concurrent RCU reader positioned on them can bounce
>   between the two nodes without reaching the nulls marker. Also,
>   hlist_nulls_add_head_rcu() updates n->next via WRITE_ONCE() before
>   publishing head->first, so rehashing an existing live node (unlike a
>   freshly allocated SLAB_TYPESAFE_BY_RCU node) needs smp_wmb() between
>   updating guest_cid and overwriting n->next.
>
>Thanks, and sorry again for the noise,

No problem, but please post those notes in the related threads.

Thanks,
Stefano
