Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496310;
	b=wfnpr4qrp1prF4tV6fcuYrY75Al2x1fnz6QBmXwCenSOBRHXx3xPp9VP/LAj/Rd33CdE
	 6+/A2DFAfTqNhFWlb/xo7Cqx5x5Hjdv3XIT7e6vCbD4prgtpVSYK7Ib5NATrnuknr2I2p
	 2rG+e8m+tGuXCjUFWpmyHraMi2XvRr97rwnPBnM/4Uc+1jBZ5s9rJrjtetrrRHPUyXCTT
	 qdmSKeF2tQc2HiWRx623yhpdzKGPexeBfaWtOg0grGM0GZAJPCtpNMmFdHnbpbdjVgQ3Q
	 Aey8P+rQbhytmWbhwl9B1nWPhEMAovXDGlMVl7r2gy/STr3NRke+Zq6QFV3JpkRae1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496310;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wo4ZtGYk6vUqzhkrGhnvxtPFbg+ZeY4XSV4ACvU+MCM=;
	b=g5Rq9XoZKJZmDuIdRvm5PlvOGqMdL0SZ2MReyb3pAdqHa07MlymPeAylNjY+3OPFB0w+
	 NOMYjr4xg3meQpRICH+qA6QP+AIfH7bqxm7ewiG6JkG57IzUpK6N4oAa2Fqkp31VjSgf7
	 /3v1TEj8bkgZ+Y+91fyjyvFndarHgf0LICU/QU5iQ16kpKTuu3QClVASL6l6hFLlx1Qpo
	 +gclZl2HheTOZbyWJ/jU3r6fQ0bZtb4fUQdQPOcB3uZJ9cHjPliUIoTK/YzcH6tW7JZNi
	 B6Wedh7TEO5mIJ+7bn/gQ5xjcJIZsFWsKRLDiI7i9GX6KkwepUTr2TGOf2wL3FlkmYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ciWtNlZW;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kYDanO+X;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D69B606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 08:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D69B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ciWtNlZW;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kYDanO+X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797496308;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Wo4ZtGYk6vUqzhkrGhnvxtPFbg+ZeY4XSV4ACvU+MCM=;
	b=ciWtNlZW4vU1r4C4mMOtjLvaZmi1PEv7wxzldxTYArUv0vJlH50DyY0+9DGayCfM3wMLVo
	AKWQxubRiNxnwJXXg2tVxdUCcwCw2f8sjvAtLI/ykVsH1G13UZmuCyYCJxfBXi/QWsUVAe
	WiQaj41fZOfiUHdhW7s2wGxBCkzs1uA=
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-386-lWwX5ZhYOmKrLM5tuS1GXg-1; Thu, 17 Dec 2026 08:31:46 +0000
X-MC-Unique: lWwX5ZhYOmKrLM5tuS1GXg-1
X-Mimecast-MFC-AGG-ID: lWwX5ZhYOmKrLM5tuS1GXg_1797496305
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6c2bb63e89fso318796a12.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 00:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797496305; x=1798101105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wo4ZtGYk6vUqzhkrGhnvxtPFbg+ZeY4XSV4ACvU+MCM=;
        b=kYDanO+XM9ftPzH+cWifK7f+hWCmlFn8I60H8kcBIfCHOHN1JQZmStPOAMU978Y6yp
         NarqCtxMQHyoRkTrs01qMeBTjEQbpmF4JCrv123LphT8bHA75AdgPATIFRP58ikgV5F9
         YX4t9v7WM5kebDql4RftVD8S3hInHkAaREGT0jnQKeGxIDEAF21DarcRqjhk8jZRZ2e5
         d5Gitpdho2MTXLE6rm5M4YonQqWdCECie8uctjozb9K15WJPTQ2r2i2ZTmaEdcbq/0UJ
         kYH1OmJPeaAL0YC2Huk22CON/cPIjIVqOqvrKhP6FRDvmjd2dl1L1aMme8fnhlWLchne
         41Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496305; x=1798101105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wo4ZtGYk6vUqzhkrGhnvxtPFbg+ZeY4XSV4ACvU+MCM=;
        b=jbVlpOldvQGat2H1Q3G0+1kneW5u4ov2xbPdzdWfcCaX/1ECqbNF+7orPQMHp0ZJ56
         UGpwvJKKdAE8QIAzV5BJlP8uCSu/O/ViX39VfafMkYp/oh1UISmUuOX4q5u8Y5Qkbo4P
         7iIOaZWOJxLCxq5oVGStWfYQssQr9p3W2BCvg6IOjLR3+ARUtjuhJ2X0d1OS1pzfvhOJ
         RUKV3O2tZTTTPRSVg6q6hddoilk1K6R0djAM6cbOPnuRFNx9enqZkfr1VyAxPzUu+5lz
         h6FD+krqgpCcTSRGp2tdiW1MkCWTzOy3iNEonCXB7u+rv7vZMglSJmOwIavi0LglN7GN
         eO8w==
X-Forwarded-Encrypted: i=1; AL+hErHQMxvWe83CuCFnoAFQQjUZWuViTpYP6n0tOCjho0jzGp7PpCqGAUqGGDZH0HF+yThwRlQX9U8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKgLcyOPtv6k5ejhfhNxPX6hnYTh5giKfHGMBoq5rMQ6OLHx5p
	UMD6uvBhkShgOeEGG+3CpwP0xMHzoTR1A0VRKEOclQfkXTmGKDw8PNSTfYT1choFYCOoIpXi5+1
	tSxwHuYHW+zcC/TfAgx3GAVjixylBQk3yNDIfmxyVNzGyT7kshIQo9Pc/nS1t1V/5qw==
X-Gm-Gg: AZFdTZd8Zfn/z8gNRUYkYZ5w1IIN1eWGyg/vxzDkgJOn5W2ZLN3CZdbMCt/Vk0sYqp6
	Va6H5OxALMLQ2AlOPeyXYy/rurW8zv3AtH60eMWT2CZ9sdcIvmZ9wn/MpLVgi+46YkB7eq8oRoE
	MFLtyPQ4cDd8/jRwg8Q8VbLCFrVb8KJMELUR0SkYyaLFruJeBi30OPQFwCirAWGpjM37bFBHG32
	q/7M/qG6idlw3BxxJhKZUryVktNBvNZuE18EEZvXMH+2BAzI9yZ12a7nXkUY5yQrMflduaksrsR
	SutwHGYWpi6///MUXufcmGiovEemUmgYOVLveO0Bk2viU7LqrmFJ8sblhGZM3D+5Rgxd5STEal3
	UqVPR+PtZMorfn905xjknoL4jXMPKkGLVkpcP38hVBf3F/OMdUTRnJW2SWxf5VxMaYvuVtNL+05
	ALyC71uXpvTyxucjqSA6GD2DuSdueeD44PLR1VtbJt2zSwgQWJv1P31tk=
X-Received: by 2002:a05:6402:2808:b0:6c8:78f7:3a38 with SMTP id 4fb4d7f45d1cf-6cb349b83efmr624443a12.15.1797496305229;
        Thu, 17 Dec 2026 00:31:45 -0800 (PST)
X-Received: by 2002:a05:6402:2808:b0:6c8:78f7:3a38 with SMTP id 4fb4d7f45d1cf-6cb349b83efmr624414a12.15.1797496304711;
        Thu, 17 Dec 2026 00:31:44 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6a1sm11200386f8f.23.2026.12.17.00.31.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:31:44 -0800 (PST)
Message-ID: <fdb94c98-9975-423a-85a0-fb00f346237f@redhat.com>
Date: Thu, 17 Dec 2026 09:31:42 +0100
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
To: Altan Hacigumus <ahacigu.linux@gmail.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>, Fred Chen <fred.cc@alibaba-inc.com>,
 Cambda Zhu <cambda@linux.alibaba.com>, Philo Lu <lulie@linux.alibaba.com>,
 Yubing Qiu <yubing.qiuyubing@alibaba-inc.com>, netdev@vger.kernel.org
References: <20261207220307.67956-1-ahacigu.linux@gmail.com>
 <da56a1c6-0f84-49b9-b2fd-6792a2be3c3a@redhat.com>
 <CALjTKD=4WOWhTeb4h56YF8-im01xMsjMxoAJhJrgNtJJyCCo6A@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CALjTKD=4WOWhTeb4h56YF8-im01xMsjMxoAJhJrgNtJJyCCo6A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/15/26 12:13, Altan Hacigumus wrote:
> On Tue, Dec 15, 2026 at 2:12 AM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> On 12/7/26 23:03, Altan Hacigumus wrote:
>>> When a UDP socket bound to a specific address connects,
>>> udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
>>> reuseport group. The socket remains in the port hash chain, though.
>>>
>>> When another socket binds to the same address and port,
>>> udp_reuseport_add_sock() may find the detached socket first and create
>>> a new group instead of joining the existing one. Depending on the hash
>>> chain order, this can leave the new socket as the only receiver, while
>>> the existing group receives no traffic.
>>>
>>> Prefer a matching socket that already belongs to a reuseport group. If
>>> there is none, fall back to the first matching socket, as before. IPv6
>>> sockets share this code and are fixed as well.
>>>
>>> The lookup during bind() may now continue past connected sockets to
>>> find an existing group. The receive path is unchanged.
>>>
>>> Found in a KVM test bed without error injection. After four SO_REUSEPORT
>>> sockets joined a group, a fifth socket was bound and connected, then a
>>> sixth socket was bound. The sixth one received all 4000 datagrams, while
>>> the original four received none. With the fix, traffic across the
>>> original four sockets and the last (sixth) are balanced.
>>>
>>> Fixes: 78c91ae2c6de ("ipv4/udp: Add 4-tuple hash for connected socket")
>>> Signed-off-by: Altan Hacigumus <ahacigu.linux@gmail.com>
>> I'm not sure this patch is a good idea. mixing connected and unconnected
>> UDP socket in the same reuseport group is inherently racy, and all such
>> problems including the one fixed here are addressed with BPF_SK_LOOKUP.
>>
> 
> The mix is a supported setup though. See acdcecc61285 ("udp: correct
> reuseport selection with connected sockets") which says "UDP reuseport
> groups can hold a mix unconnected and connected sockets". And the
> 4-tuple hash was added for servers that connect() a socket per client
> next to such a group.
> 
> The race in such a mix would be the window between bind() and
> connect(), where a datagram can reach the wrong socket. This is not
> that. The sockets that lose their traffic never call connect(), and it
> stays that way until sockets get closed.
> 
> BPF_SK_LOOKUP does not address it. The picked socket still goes through
> inet_lookup_reuseport(), so with two groups one gets nothing. Unless
> the program sets BPF_SK_LOOKUP_F_NO_REUSEPORT and replaces the group.

To me the above sounds like another way of saying 'BPF_SK_LOOKUP already
solves the problem'

>> You need to provide some good motivation here.
Meaning you need to resubmit the patch with an update commit message,
describing why this patch is needed (i.e. why BPF_SK_LOOKUP is not enough).

/P
