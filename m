Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298924;
	b=ePaR8Q0slLWPhaHih0I9+nR7uQAN5RzZhFoFx7kO2Kyuofycah9mvMbDfvwcQp8GtlWO
	 zNffkQIFdOkv9b3oNK5dYBI/ttoR1/fzHSbKTwTu6a9wYtLMBPDGCdMVmAtVd2FqgSUS0
	 YaSb8PXsmwmd8wxjsp85vFuKV2A4j4SsOL9ctjGf9hJjCv0HgaXlFLUulWyRSD33rUWQK
	 s8o0sVYepBkeka/HhQun/tHkd3qTj62NVST/gDC6zFy0bILnr5AEziJHIWLSVsVaLkoR3
	 MDMwyNPNlRvvrLO8FTSd0Tc5Ks0ZeXISKJu8i3PQ7kKcOn4OpvdseU85VhWUyVOJ6QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298924;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=k/2Ecbu9rR82D4QfyfQm406AU/qadLjbRm2BAPNaShA=;
	b=fM0cDy2Ur2ItPS432elcr8DrJshF+NThi65WvWdW7qja4z+GCGNPBSTelPnhLA7fZ8ss
	 VV/mk3vS7PpRRU5Br5GhgohpHSvg62WEL7uvyuugxQ3s2IIGJSevZhpLcuOovFBa3z5t1
	 lgE6usKFc0oJjvy+lvjdVR3VQoZT0Aly//7ADV/AKgG9ZNKFjV7armJHL1rLbuSI7dPzO
	 u98+ye5aBritPH7R+RbulhG1+Sjw4fZk2Rd3K8SjJfpn92szuIgoaQqS2dRmBC2Hqwwqj
	 XwlvO4aK2reMDcZwFFwg3TRmngZbPCCxgIgAYYZPjtNv9bFJIMjuPWuc8BCJbAcDctw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LbpgtuDv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Z0joWyNu;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF4E606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 11:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF4E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LbpgtuDv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Z0joWyNu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796298923;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k/2Ecbu9rR82D4QfyfQm406AU/qadLjbRm2BAPNaShA=;
	b=LbpgtuDvolJoAzoWkLJi92+EN/ajHSJKQdI6lo4KRS7RPS8QVXyRzvIdz20aU8NGfAt8Qb
	Q0X/S17OR8b+JtW/6LAEvKJQx2PYconnHR04qzQ9LcahNoy0VTq0vm10C+bIrKBKJ1F+d5
	V8nPCT83V1QD73mVyrQ6f+BVQMiKz/k=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-505--6sMt1TIMjOG66RcvDQ6ag-1; Thu, 3 Dec 2026 11:55:21 +0000
X-MC-Unique: -6sMt1TIMjOG66RcvDQ6ag-1
X-Mimecast-MFC-AGG-ID: -6sMt1TIMjOG66RcvDQ6ag_1796298920
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4c42d1a8d38so2748218f8f.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 03:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796298920; x=1796903720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/2Ecbu9rR82D4QfyfQm406AU/qadLjbRm2BAPNaShA=;
        b=Z0joWyNuUaTYgwcnYFzRJEkaeVBuzHD2jH6aCqMvhHKIXw/5THLrZn8fgKzqa6SevF
         YudFO+OA6gN9SCfjx7i+BH3/Fi1Th5XZEXaiVOH+IzH2m/4dinIJMImauT+tPMbrQ/yV
         cj6+MlMTXxPcTof+8V3TRMwMqIR708KvepJdapWqX+oFyVfsC6zpUerHzNECUjxyqktL
         3+0XWpJ0Mzqssiii5cZX+EVRzxyDJW+gGCPx2Fv9Zb+9DIctPmjo6IbHB3CAPAFuW2JT
         lxKAQZXLk0SWg01hHjiC/mQzLQbobj2+NFZ7YrIQtqJwq2d0J7A7HwDEcy83voH1vS9Q
         QqzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298920; x=1796903720;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/2Ecbu9rR82D4QfyfQm406AU/qadLjbRm2BAPNaShA=;
        b=jGUDk8hxoqRkldJ55gODWY9cknwGY+VkawPoeQbLECSVM85BzgcqAQz1IogCyzS84B
         dCmyfmUyqQYUcQAt4tjwQVmqSFz9lkZCOcib359VNYTOjraa/zrAqAHJQkjiQBHif422
         VZ4Vl+EjDccKLCr0YfK3/ogn0UhP70pkCJnvXbC9qxAGbgYG/lhW8dPyRW6wwrDid07H
         h39ezTfn0OKoxG58vyggH4J59k/AzKQMT+rOXwr7k0v8Dx4gEksIIcmkJPyqEdnPnn7z
         cCCgacyn8o4YaUuUkeDpEr6ud9Ln7tLp34VrqBDF0GMdMXIgEL4KtzOjnNHirexB9j3I
         BAAw==
X-Forwarded-Encrypted: i=1; AL+hErHd/ASxWDrtqm5v8PIC6lvTaHPjk7DFeIqxiSM4dsNUfnk6hJPNlnLb/VtGzyCUYhQNqDGOxKE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HeU5IntCTZbHWqwOeWgs/rXIH377WwEPk6+FrE4vf8/zU3DF3
	BYRGfzXFjJeTdXNhg+wMILuUYdxZvtYKdXN6TgdESSU1kxkxPorxynaxAfPTpsXV3MxtzTFNjkl
	ovHQiyQ+IcEnkg1DBDAth++ERXLt/8Ogl3aPCKjs2BxBxLDadrwR/cY5xLA==
X-Gm-Gg: AZFdTZdOV1FwuE/EL7K9b7l2NpptofGZ1j52MMxwaTZxRynOlqyX2ADG8nJX6b0vqte
	7hkkzW7br0/i30kIXiplCQtmANbDOeYYl3RcNTqqD/xBlA4VrTZFIYj3r6ELralt/f3FOTLh7Bz
	Y0ZsM9ku7w57O5LI2YHrqt4rq6KEI8qVj1gQplKJsotC9pnacDOBAZtloVnEXMhyV5YbtHzZTti
	GhZI96ICyb/qBMi0ledqgVMI84Nh4G7qYcAA8RNmlkLBuU6qWVvnelamFdY0JMKXSZiPEqk0Ztw
	ck1Yc2wxKvBi4Ijw5JTpbYyYFlDvcoEjQAI6TuBdc7EJnvw9GUbvNddZSS4VQz1plD4c1OPttIn
	P6Be+GwIHS5cGB8bPI6CG+j/BxdmxgPHdyyq2ZORUNbBjc8cXDEfE7IjG0c3Ai2tqwpdQwFb54U
	6Km+Jee5HR4sv4szQk2o1kYGO5/m73CoK8Z2p1XlZ6yjI=
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr62692942f8f.41.1796298920101;
        Thu, 03 Dec 2026 03:55:20 -0800 (PST)
X-Received: by 2002:adf:e010:0:20b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4abb348dae1mr62692911f8f.41.1796298919654;
        Thu, 03 Dec 2026 03:55:19 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm78164029f8f.34.2026.12.03.03.55.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:55:19 -0800 (PST)
Message-ID: <6b264883-3a37-490b-bb3e-bcd0e061fcb8@redhat.com>
Date: Thu, 3 Dec 2026 12:55:18 +0100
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
Subject: Re: [PATCH net v3 0/2] net/sched: serialize qdisc timers and defer
 SFQ rehashing
To: Kyle Zeng <kylebot@openai.com>, netdev@vger.kernel.org
Cc: jhs@mojatatu.com, jiri@resnulli.us, kuba@kernel.org, edumazet@kernel.org,
 horms@kernel.org, linux-kernel@vger.kernel.org
References: <20261110044450.51921-1-kylebot@openai.com>
 <cover.1795540952.git.kylebot@openai.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <cover.1795540952.git.kylebot@openai.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 18:38, Kyle Zeng wrote:
> This series retains the v2 timer/reset fix and adds one focused SFQ
> change for the detached-timer accounting issue identified in review.
> 
> Patch 1 has the same source changes as v2. Patch 2 moves periodic SFQ
> hash perturbation to enqueue, where the key change and rehash run under
> the packet-path lock. This prevents the autonomous timer from walking
> the live device's ancestor handles after its own hierarchy is detached.
> 
> The separate HTB queue-association and offloaded-leaf purge findings
> remain follow-up work. This revision does not claim to fix those paths.
> 
> The original PoC caused SFQ memory corruption on an unchanged kernel.
> A separate unchanged-kernel QEMU run reproduced the detached-SFQ warning
> in qdisc_tree_reduce_backlog().
> 
> Changes in v3:
> - Retain v2 as patch 1, with its code unchanged.
> - Add the SFQ-only detached-timer fix as patch 2.
> - Preserve the first perturbation interval and use deferred skb freeing.
You must post new revision in new threads, otherwise our tools will
get fouled in multiple ways. You need to re-submit.

Also patch 2 looks too invasive for net/stable, any additional
effort to shrink the diffstat would be appreciated.

/P


