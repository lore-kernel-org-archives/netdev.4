Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322348;
	b=DwQoX8eL9u+kY9uzYtWa4OQ0x+WRDRs7NjFPSYljjgRXGoPvkQ+om9yu44SHDqzAJkQM
	 6BmIvTgrrHCqM1tXxMOC+DGlF3EgRb2cHl9RDz0/JkUykDInO7eIxuieOnYgCTNBQAALB
	 eOyzCWCSQa4sIKNSjToQPQ7fFxujjOVe/BXXMxRABgRO87ulEPQMAeMfrVFCVAgLaCl53
	 Vz5iA8r9oBjzmLZtK7tsvHp+1zC4+eaiU6d0ozAM6iWAw7AuGcW0Dul66BZCC0QLoBDbc
	 +I00Kou6wD1Mhdm2k9po/P5A8+4CPjYd5Gr4bdXvsFujuyrB471WQOne0E3SeNVr1jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322348;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XPmeK95EOuU7fwqiB2ITcR+Wdbzc7ow6gnPdMb0TaWg=;
	b=qYXQLFf0OU9OSyne6GckmWWTMl2Z/1+6V6WkL1hxELKC55c/+ns2xYjy4w+FGaNROBL3
	 QMBVrrWzG2v2nZJxcNJ0qAnpOqektNHzK7T23bMLFSmWUatmw5a85vVgH4X5nArZNlg+L
	 sp6RB2BKlYm1fPgGTzQ+Mxhp1RuAACRI0vElLJGlZBTnG1xAG4bWxGKEc43Q2JsHmOxDi
	 jUyCVLFFL0EtWS4lfmwG90MA6tjk2qwvllZXM2UrUNQy8DbWtbzcB7Fgy9Ic4Q4M5ALCB
	 MOy1N8kDAumUmDgNSX26ZlMKiM7Ft61UFryte53kQBsV2LZHJSEwfLWYT6BYEAS7TuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OTinD5Ue;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PNxMitr3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271F3606A326
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 271F3606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OTinD5Ue;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PNxMitr3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797322347;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XPmeK95EOuU7fwqiB2ITcR+Wdbzc7ow6gnPdMb0TaWg=;
	b=OTinD5UeoEowjtof6/dimZsEpGDgTZPclFFJ5DP/fjwXkDkuQ8VzjfvKyCa8S3duaclqCs
	n5kB7+Oj7n5HZk7OuzdUnBU92XGrZqv0pOoHHXJjkdI8ROEhYa1LFZaOflwg9sWQ0vJTqm
	7jQXTfgpvPC5zGQgD1yiSRjkbyLNn18=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-572-1pMjJL1MM2m5OvSj6Uflzw-1; Tue, 15 Dec 2026 08:12:25 +0000
X-MC-Unique: 1pMjJL1MM2m5OvSj6Uflzw-1
X-Mimecast-MFC-AGG-ID: 1pMjJL1MM2m5OvSj6Uflzw_1797322345
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso3978325e9.3
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797322344; x=1797927144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPmeK95EOuU7fwqiB2ITcR+Wdbzc7ow6gnPdMb0TaWg=;
        b=PNxMitr3JMh8lMAcQ487WKAUiP2i7GdPeSXYjGKplmL7hkOss/vFHlO90krlHAn+Ti
         Et7n2T0cx0uXkeTquEDJNz97W1xRSoT96HR8cRnXocGtkjPENcyiYEYuXGNSwSWS4Cay
         WRLI7WsuLF8ZLVX3QKkUcHXvVMzJk64aUcBpftQ+T5gGsSAzYREMT3vytJ5klT2iKnjX
         aHsaTj0PjA1xEP9a0+iBXZJMzsALPR7JWhFimS0uUFRCN+TQ9/4jqsM+5/Dqp1mAUthv
         NkbykaW+VvghQc0rpGwQZGI2NSXL8hd0e33ARPaytyghjr7I35vcjC/eU70VolMAaahI
         CEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322344; x=1797927144;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XPmeK95EOuU7fwqiB2ITcR+Wdbzc7ow6gnPdMb0TaWg=;
        b=H5Mq0UoBC6+zQTQHS0DMKPt6g0GTpu131lZdqq1HfacB2BHMIchZCO7yRWEUXaf4fC
         MJHSmGQQDYxKZjxEPL3SICzMC4kt35IaSAaIdSuS5fVN0sX3T08wZOAeBcQM/wX+NWAj
         bkwA7uRMdDMAxv/z+gy/lB2QeL5MQIVzii++eeXP79E+1V7edTbGz7BDq198neoV+b33
         M02SjdQeXqH94CM7EW79KqzpIbqMpooUxN7lX/3RuO6w88+UIf+DL/fqcVj3YQGH5fLz
         NeIF6YsFJCBDeHLdIyqtpW9s3rUJdvus6qh7sbyDfF95jgHMM4ZH4xj6vuhdH4ph7fxa
         SOSw==
X-Forwarded-Encrypted: i=1; AL+hErHpaFx5jXa1UREvKqHmGOUDQ++R4TpS4n+ViETHfAdFsu3eHYDIxZVPGelqRMULvBhsnEDs0SA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ni5KWXBk73BLXy6eG/A6A47PV/qV+LbYtW2LWdztSBrBZCC9X
	dULBCg42oMgTw1169IPIaI4q5ao/u6h714hLHkp12ocjHO9Osd3tnO+pUfOSMScjVQD9uq9xURl
	BZWFRlq+f0LwSJyQbKU0ocCBDyZB3nLO2VHcd7xB5+jO+UkhnPCiAU+BV2g==
X-Gm-Gg: AZFdTZdhvW05zN/cPpoVZyvYbt57Ny2Byg6QhXHYi9BBcX2mSbE/4NYcM2sNIul3SmM
	IZcwvaHx28M7T+IRBTcIGvrlWr/dDWO46/a+FvGV2nybwc2Oo4KblbqiFvci2twH7b9I9P5JF24
	9sjiR+wplpjCOSqMp64Ya869xgJSKhyEv3c7nZ9bnPXpZEmsZt5lx4JbZOjNpgKyypIDP33U28n
	/uAuL4sWDSodCDiYPNEWTLilRBsKnqgC3dfMEWFdkrd6uzu5OILKbhDPwZbfZw2aJ/iyq58ntAW
	LGUBCVI3nXRosjgNpuYUoYt4qyGWLTBCpdSRNrKnvmV02LYvzJpXtJQM7h1YfQK/CDoJeQe2jbg
	00OQFMg3VFYMM7/CN34fSbzHl4BmxwS0W+RIJwQoZfYR930sqgLGVNh4HTqwM0shbOp5Te/bHCW
	22fdyNa2SqmkH4pZU2VCK3oix/9MQbL1+Kv7zkgrmLw6Fy+d94Tc6aSQQ=
X-Received: by 2002:a05:600c:a11b:b0:4bc:549a:d4b with SMTP id 5b1f17b1804b1-4bc549a0fe6mr114410185e9.14.1797322344504;
        Tue, 15 Dec 2026 00:12:24 -0800 (PST)
X-Received: by 2002:a05:600c:a11b:b0:4bc:549a:d4b with SMTP id 5b1f17b1804b1-4bc549a0fe6mr114409655e9.14.1797322344121;
        Tue, 15 Dec 2026 00:12:24 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59f5sm1898717f8f.29.2026.12.15.00.12.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:12:23 -0800 (PST)
Message-ID: <da56a1c6-0f84-49b9-b2fd-6792a2be3c3a@redhat.com>
Date: Tue, 15 Dec 2026 09:12:22 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] udp: avoid creating duplicate reuseport groups
To: Altan Hacigumus <ahacigu.linux@gmail.com>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>
Cc: Simon Horman <horms@kernel.org>, Fred Chen <fred.cc@alibaba-inc.com>,
 Cambda Zhu <cambda@linux.alibaba.com>, Philo Lu <lulie@linux.alibaba.com>,
 Yubing Qiu <yubing.qiuyubing@alibaba-inc.com>, netdev@vger.kernel.org
References: <20261207220307.67956-1-ahacigu.linux@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261207220307.67956-1-ahacigu.linux@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 23:03, Altan Hacigumus wrote:
> When a UDP socket bound to a specific address connects,
> udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
> reuseport group. The socket remains in the port hash chain, though.
> 
> When another socket binds to the same address and port,
> udp_reuseport_add_sock() may find the detached socket first and create
> a new group instead of joining the existing one. Depending on the hash
> chain order, this can leave the new socket as the only receiver, while
> the existing group receives no traffic.
> 
> Prefer a matching socket that already belongs to a reuseport group. If
> there is none, fall back to the first matching socket, as before. IPv6
> sockets share this code and are fixed as well.
> 
> The lookup during bind() may now continue past connected sockets to
> find an existing group. The receive path is unchanged.
> 
> Found in a KVM test bed without error injection. After four SO_REUSEPORT
> sockets joined a group, a fifth socket was bound and connected, then a
> sixth socket was bound. The sixth one received all 4000 datagrams, while
> the original four received none. With the fix, traffic across the
> original four sockets and the last (sixth) are balanced.
> 
> Fixes: 78c91ae2c6de ("ipv4/udp: Add 4-tuple hash for connected socket")
> Signed-off-by: Altan Hacigumus <ahacigu.linux@gmail.com>
I'm not sure this patch is a good idea. mixing connected and unconnected
UDP socket in the same reuseport group is inherently racy, and all such
problems including the one fixed here are addressed with BPF_SK_LOOKUP.

You need to provide some good motivation here.

/P
