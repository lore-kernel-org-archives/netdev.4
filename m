Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832115;
	b=ZNkJFc8qHlgnTbyBI4kfcComrRk6WhPx2FG0AutC2flih7fL5w9Up2Rs5OP/lwFCqNT+
	 ANNNnqmM+UEggYQOcqfrjt8ymlNDahW134e71N4NIiz7gqD8/3SPdHaHr/+CysTajMYQy
	 TkqHtlSsaFlkvjh10MVYKfd1ccrFsYE6XqBMgC8swEnpMZtrrVv2uxXUoXcJRlU5ysbze
	 1HN9SMVy0U7u3612iJQdGwCnKD8+E0vMCxqP0iqPRSoTIdTWMmiM2/foV9p9TAGR9uJ3l
	 Jaq0qUWloWo4kQ12XU7Y3MQU7rdTcEsZl4FmckFR2JRUYhPzMeMK85AJ/zw1Rg2OfFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832115;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1vF+jh1I61jSGjZ4iqZ6YXowwUE7ZNUgReHAucxG3wQ=;
	b=xIzhzw56ogWQMfg2xzPwuPN1md4JYTFAXTST9DLZn5ksYeYaqEUVqeC0lRaiZodsEYre
	 ViKV2AnCxgZ+EhFeUc8E26l63bDNUHaC0XO1n7Qty7/6rpr7K4QvdiSAqvPPji26pEC0W
	 hdd6wx6sQErtjgW94kNq/DTKzbXo4Fe6FVXBQjqmoHBm2UJafmFKPKWb2Rm/JtM37VXx/
	 kGS7XbLeQ6ilQYFHU22yG2aNcLDeJfsgzpX3Rsm6pdDNIFBXm2IOLlidq+REt1acbvXNC
	 rAXbN00CPyttVtUimdZAcjZwBmLsB15EXh58j3wx4Rimm1u2m7uYOtJVgzozhKsPSdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U2d+68a8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hw+LHYqT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A523A606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 16:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A523A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U2d+68a8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hw+LHYqT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796832113;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1vF+jh1I61jSGjZ4iqZ6YXowwUE7ZNUgReHAucxG3wQ=;
	b=U2d+68a8Y+ShcJfDzlRDTJ7yTNzJKDn/Aj2mqt3/usNlZQtXGMI092Pm8MU/WfjeLozkCu
	RHIwBjNoRnlQbZlJuzAwT1MkvlJKs0bYtbcKtZo2k0iZQVSZHzwWIXLKf9iT+mu8H/5Sbv
	u3WMPQPVhGHXxsyoZ0qyI4MlDfYodcU=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-570-v8k1PRXuMaKbhHtJYsk4JA-1; Wed, 9 Dec 2026 16:01:50 +0000
X-MC-Unique: v8k1PRXuMaKbhHtJYsk4JA-1
X-Mimecast-MFC-AGG-ID: v8k1PRXuMaKbhHtJYsk4JA_1796832109
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6ba810fb848so828463a12.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 08:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796832109; x=1797436909; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1vF+jh1I61jSGjZ4iqZ6YXowwUE7ZNUgReHAucxG3wQ=;
        b=hw+LHYqTfuMhw2syWY44AU3uBjdIpujqWMDHP78IDmBTBsBdKgE85bY77r0uF6kMOb
         10FWrB29Q1TqgPFQgHh8ntgZg67VdkRF5s33lnPlSKWv+d1b8tQ/JulcQzhXsbHJbMQ0
         NO8IUG3BplUbES5Sb9Cz5XZbxIJ8Ub5xZzrv5iJgqgXaFnss378rOo8uzP+wsyp0wkq0
         9jEkGy55pM4Foa+IeUD0/vJkIkTB94LoDtURS7qrLQmz0e6Gq2mHE4LWoI9SnBtK/EYy
         7Pr0mGhilocm5xHVXHDLiBg++lcYs2hsBl5yLTm8VDUKadK5iD4ZvBZp8O1ttXMVw8ye
         5HFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832109; x=1797436909;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vF+jh1I61jSGjZ4iqZ6YXowwUE7ZNUgReHAucxG3wQ=;
        b=Ej75PEULkqejv5RDarWnnvUAbRarBeU60mplyVKxh33RFSMXwlUWysIdY+w9OPc8fF
         tzFmZirzkcUpC0C9O0LBLe6NLYcWes7TVVKALWdac7Zr5LKnBzkqNZqBo3Ysk0l4xpe1
         NBnRq6oWUeJ/QYQskij1rk1p4CIXWnlMVC74vpDEdBqXBYSW2xRigXsUlZn6vrA5REdY
         QJZ96c/q6nKIaLUZdKwMYfJj9TSMs9zzi5HEoMUWmJZbW25WC8mR7B96+tZMOOFNm/pa
         GHofueYCseQR4vP+bk/aDqwRnLyyp9SBzQ+ADBFqYpO6/3Hr9fg0ollv8At9DWYjb4qZ
         Yq2w==
X-Forwarded-Encrypted: i=1; AL+hErFqQ6TrGyoWeQbI8fwE74PDY7JZgiUNI60cN5w7U2r5LxGRv1VBlEYfuh5hUj7RMZOr74My7GM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSU7lIykYqk8h14P1mxTkVnGxGAT9JJoV0KPtSnqZR+1BlLTTm
	onBmEWQMSVCIVGJBYwlUWg29xzyIkUyeBoN7ewI3pPVZngwS/4BQbUJRE+5cqgTVvP8JzeNahJ/
	lLP5/Dnw//5uJEGuYq6HItp8MXsmWnz/KCvj/2OiIofQsIN3kave1sWctIQ==
X-Gm-Gg: AZFdTZd7fsfM1Kpih8zN7IrgpJkg95XtSksvth6IQLFDUrChwOgOvs/y4PyP9URVKvd
	rPpz+acQ9erOM/eKZ1qGGFI19HSHsNrmqzkADWx2MCTZuQOfLCJir5FgJoDjxll/0mYeo9hdqQv
	eNmlCdTt0NxyXIA076iuCLQ+/I8cIyHvXH+0Q764wtIegaOvazVO5qxnkH3mjVVd8gyzIotrWPS
	3B/y9ZWW55aPycnIx7iGCBLP5PJt9dsZM73Urx1CyG76woYNBAZe+i3fzwZf0sVEOztc4jVGRVY
	OzgdHb5X3w91j0AR+6V3MMcLB8YOh3PK9hhuNB/owDzk2HG4z/N+JyLdcdcZ/r03MVqb8ZAZPRp
	6DIvkQv3f1jsK0+s5UPIXvA+Slxn6N/WGUVEvUiJtBAJl+usEBRjAdmSiLRYeyQynnE/Us0Otyz
	A4kAXWCLpkrkQ3e3pz7hXVOdAEVk4fhhTl/BqlJKJ7Rjw=
X-Received: by 2002:a05:6402:2116:b0:6bb:ed6b:b973 with SMTP id 4fb4d7f45d1cf-6be65ff9ac6mr1924998a12.36.1796832109246;
        Wed, 09 Dec 2026 08:01:49 -0800 (PST)
X-Received: by 2002:a05:6402:2116:b0:6bb:ed6b:b973 with SMTP id 4fb4d7f45d1cf-6be65ff9ac6mr1924966a12.36.1796832108744;
        Wed, 09 Dec 2026 08:01:48 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm6251533f8f.0.2026.12.09.08.01.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:01:48 -0800 (PST)
Message-ID: <569db664-b291-4956-884d-bbf80e7aa1e6@redhat.com>
Date: Wed, 9 Dec 2026 17:01:47 +0100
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
Subject: Re: [PATCH v3 net-next 08/10] tcp: Introduce Generic PLB.
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Yuchung Cheng <ycheng@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 netdev@vger.kernel.org
References: <20261209030745.2198852-1-kuniyu@google.com>
 <20261209030745.2198852-9-kuniyu@google.com>
 <6745baa2-0d47-4301-8225-b4ea2b22ca46@redhat.com>
 <axkW3gp9IQBOgd3e@google.com>
 <09e854d9-9c20-460f-843b-dfb257a416db@redhat.com>
 <axluRuAACYgUd1Fn@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <axluRuAACYgUd1Fn@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 16:22, Kuniyuki Iwashima wrote:
> On Wed, 09 Dec 2026 15:53:03 +0100, Paolo Abeni wrote:
>> On 12/9/26 10:32, Kuniyuki Iwashima wrote:
>>> On Wed, 09 Dec 2026 09:24:52 +0100, Paolo Abeni wrote:
>>>> Meaning GPLB is enabled by default, right? could this be source of
>>>> regressions? Worth considering opt-in?
>>>
>>> I think users who could be affected by rehash should have turned
>>> off net.core.txrehash or SO_TXREHASH because that was the motivation
>>> of the knob/option.
>>>
>>> Initially, net.core.txrehash was only enabled on the server side
>>> by default, but since 2023 (c11204c78d69), it has been enabled on
>>> both sides by default.
>>>
>>> There is no regression report for more than 3 years, so I think
>>> it's unlikely that this change causes a new regression.
>>
>> Out of sheer ignorance, and just skimming over it, patch 10/10 hints
>> at one such possible regression?
> 
> Those two subtests in ecmp_rehash.sh verify that dst invalidation
> and syncookie socket creation deterministically keep the same local
> ECMP path, and fail if even 1 out of 10 rounds changes path.
> 
> However, they generate traffic by blasting unpaced
> "socat OPEN:/dev/zero" over veth, which causes lots of backlog drops
> and >= 5 Fast Recoveries, triggering Generic PLB as intended (and a
> flowlabel change on a reordered/duplicate packet can also trigger
> tcp_rcv_spurious_retrans() on the server side).
> 
> So it's not a regression in real workloads, just a conflict between
> the test's lossy traffic generator and its strict path-pinning
> assertion.

Understood, thanks!

If another revision is needed for other reasons, please capture
something of the above in the patch 10/10 changelog.

/P
