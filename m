Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008832;
	b=FNfa7pgWyzg0CetWSFFXNHRLNym+JBxUiIMMfMFaqNlxJ2+sy+93DsfsRhGWt+jkXeo2
	 UPObhhrWftpOTnWbQEGveHlJSU4lV9h7ENjMr3hGoJgSxAg9SbWO8ONyhT7eWYM5WKdh+
	 RjkqB1gU21FmT9/KwfL9CYDBoFSI9nx9Svr2mVBHpoFImkgeEd7TQ1yuWxOQI90v1ATqp
	 qTn3O1dWVV3bAkvWqusZsajnXmkc9zoFKcJ1QMCyhYXpJkriN+gpYKNV/DN9NGQMnLpUW
	 ophZFCtQA3OF0unEAnXv1uGJk6AKWeY7RQ/Y9xAuoJPUKQrBt0sQAwUoG60srkIh3KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008832;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
	b=ynva2cy6Wkx28gHjP9SQlNChLHkPv7GfVsDIteftZW7AqumgCzBAIaryDS4gNs6BOlCt
	 3ZLkizYCqFGfIdjM21ZhPOxhHrG/y/VmoqQrKumth/SSINicmrIhYvYOjdSoB+sErnVtB
	 StkgaOzZQSr3FimZWXLekMiDUhTR5uU8D2UwpO3GvGIzu7gtSD/FtGE6NCIdWdTj06nws
	 UbUEfnUY8eCyQct9hr+tjbujO5SWkB1fJuRUKGlkW5Ay4D4SjAJwJ8t+P3dBDhEH26oSb
	 tP2sHUoSPa8bmqvXDNmRe5+yU6Oym1XGocWsyEHl5A27a7/k1rbY+rso8hqUfkOQ+jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O34gxw+J;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JW7ZfiDN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A80606A6BE
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A80606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O34gxw+J;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JW7ZfiDN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797008830;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
	b=O34gxw+JI45wOUhae4LHGYRcHHfHQNTg4+2ZXcRpAN4CaMk/DUXjN6OFEJ5F4fgqFlHQnn
	iV1VWa2M6fE+cJh9oSsK2KNERjdAJRKaLUYKh/DAGjSXM5VXGnanF9MrZ8WkeKwwR4idjb
	+5gYjxI9Y9s1564iMzFbdZ0jsUQ589c=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-326--sL19QDhPr2m3SCRNo1qpA-1; Fri, 11 Dec 2026 17:07:07 +0000
X-MC-Unique: -sL19QDhPr2m3SCRNo1qpA-1
X-Mimecast-MFC-AGG-ID: -sL19QDhPr2m3SCRNo1qpA_1797008826
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4e1fecfe012so818784f8f.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 09:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797008826; x=1797613626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
        b=JW7ZfiDN/I73J+qRKaSiYFqsJUSiBlJxT14HLF9u4WZPNkUtertqyFkJpPtHrUEV9r
         zDOy0uTKZ+F7gaofaT5BpeoTANsE8Rd6zs50Fa0qWzIW3Kcp5rGUIpXmXpxa/om3OHcU
         dee6HCTL0OjYPI3GQxYyZ5QhwAMPOvWOHW5M+DFo+KswVuOxNMo4Ri10AhxKUrGhywte
         vKIpVeUCe3vfWjGXzBR5hc4T3RkN7yMHZBY9o6mpj0O9YAwB8ulW9456GdOZTsccIRgp
         XgwEFLhhyCGxZ81rohFWNOtzrXIarQoWC4aDki6ANqA4UvjAhMBvDLwB46nDWtbgzxFe
         WWnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008826; x=1797613626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vTnKIH058iESST3wvQfV5IiS/3NT+IX2o8he808u0Ao=;
        b=rZ3MqLv7WcYdjHwEb4rcK8ASnp7H3Ed+t2fBQdJ13pE9UMHT2UgVLwyw96jUtXsTDk
         L2aDuTWYqSRfZiXBYijHhrm0lRlYJe5fryLdI4nm5Wim6FVRF+qoZk/oB1HcJlFLSpz/
         bqCZii7hrpdMPRkomXoNH5bo7ctZtNWDSiKNeztYJCeUS7/Sc9Rd9+Bm+dcwVEcrP+yI
         xll1/fqjP5U6fFkDZRlLHHTqGweZnBeGto9v7+zUyDT9TVFei6mnQSP5T6xdyfZe7J/Y
         rojZ+aHKXjzVPt5bvF10y2ugurT2nlzRZuSfZnq0/uDVyWOnrDyf/HWrac5ar3EZZop6
         AoaA==
X-Forwarded-Encrypted: i=1; AL+hErHf4wTDEK5MGeUnvLl9j5t7vi2gO34rjNEArDQ1I91qIpt/8bJ7EnDZ6jrpFwhxR3JAd/od1kI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy0IVxKGNvy7x7Hn870eLdNIT+AgY7miMEPrDdju2e3PrIthNA
	Kep9qcH46A3rQFLq/KTWsxbSXZikv0yi/EBfWMorQVn9EujpEtOZQowpumys4ErosvyeXDhgOdp
	uN27DC3GcONER/U04hI8HenqbBNsN3ydhmLi7dCtqfFbNQr1oDzSsdMaJ+A==
X-Gm-Gg: AZFdTZcJvuHNuL+7UG4usRqk7TyBTTmiZ6TcaFkbiE8wVWNnmxOdGoDotYipw6+2Gwf
	24cmf9oCg62jncAS7NurLUxFG4E0o6QnXAl1ROiLOtRz14EO4a5+PHwKuj28QZi462OmmrhfBwT
	rEkozX+v86T+mURVu18wUnl7NQk/vS5vnVmXUPvxbgP37Ah9gKIXpEJExYD4dK08jzz6gDPjWuM
	RFAPn9T/rXjW4KSqepq3PvAGX+dlmqTiRv8fNaX5Rl29n3qvJr12iD+vtGAv8wP2pf1dtxjFhCA
	2XXiA3vBrjAbbZZOPkErSQN0U/NIFsv0vZL2zdkE4SfSilWM9eAtWPeq+lbpnU5Nq9udIwhFGy5
	z/03cXKQd1pTe3t/L8xt2XBgkCMBpz6wjTjFNewgMLLIrw/eqSRMRrD+wO63wQgZ9jH4PQFx8Re
	tPtt3Bii5L4y+K7/WFqOwlpqDT/fpNVw4y99sUggjM5pdq
X-Received: by 2002:adf:e007:0:20b0:4be:385b:afde with SMTP id ffacd0b85a97d-4e33f316b4emr4580150f8f.46.1797008825970;
        Fri, 11 Dec 2026 09:07:05 -0800 (PST)
X-Received: by 2002:adf:e007:0:20b0:4be:385b:afde with SMTP id ffacd0b85a97d-4e33f316b4emr4580094f8f.46.1797008825488;
        Fri, 11 Dec 2026 09:07:05 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b730asm6521464f8f.57.2026.12.11.09.07.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:07:05 -0800 (PST)
Message-ID: <1f852390-76aa-4d09-a0a7-d76659198dde@redhat.com>
Date: Fri, 11 Dec 2026 18:07:03 +0100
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
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
To: Antonio Quartulli <antonio@mandelbit.com>, Joe Damato <joe@dama.to>,
 netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, linux-rdma@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, bjorn@kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
 <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
 <336ade9d-f559-427b-84fa-c41dc019239e@redhat.com>
 <c2fd8da3-af2f-4fa5-9f44-ee929e00e7d3@mandelbit.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <c2fd8da3-af2f-4fa5-9f44-ee929e00e7d3@mandelbit.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:42, Antonio Quartulli wrote:
> On 11/12/2026 09:14, Paolo Abeni wrote:
>>> BTW: I just noticed this patch was originally submit over a month ago. I have
>>> no idea, but my guess is that it aged out of patchwork (?) and you may need to
>>> resend, but I really dunno.
>>>
>>> Before resending, you may wanna collect all the tags from this thread (esp
>>> Dragos') update the commit msg to add all the tags and cite the various
>>> performance numbers reported by people as evidence for getting this
>>> applied.
>>>
>>> IDK though maybe the netdev maintainers are just waiting on ack from some one
>>> or something? Not sure, but if it were me I'd probably resend.
>>
>> We are simply more far behind the PW backlog than ever due to various reasons.
>>
>> After a couple of weeks patches are archived by PW and fall-off our radar. If
>> this is still relevant, it need to be re-submitted.
> 
> The patch [1] is in Awaiting Upstream state since almost the beginning.
> 
> I am assuming Jakub set it as such, because he expects any of the sub-maintainers (Saed, Leon, Tariq or Mark?) to pick it up and send it through a PR?
> 
> If not, I can just respin.
IDK who changed that patch status initially. In any case it feel out
our radar due to the mentioned time limit.

I see it's acked by nvidia and still reachable in PW, so I applied it.

/P

/P
