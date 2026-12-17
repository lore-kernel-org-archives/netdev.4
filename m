Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507275;
	b=JkaU2lvi73NlGPNnwNLAykp6gXvcvq8go5QsYzdSPD9cjW1unM6fZkYwMT6cifIacCWE
	 O84uDocFGB2tGjL/xgQJH03SECLZyCirLFpRhWUplaa5tO7kYAr81zSjnXJCIufQeiouV
	 ZVL7kl/bNTmBTJGedZj6aM1pyLScO8nKjfWezhmB6gdMbKfdS7HlLoTgq2QHSr5mpQh5f
	 cAZYxn5yz+ggy425xiq+QGEVBmwN8OqxDs+pTQgaxaKnbBYip8MI3qz1PJYF97jWjjFTX
	 5ADNylqIwhgsimB/asyF4lk5ndS52wyy1Km0FOj6SIhjlAzJQ7OKxTlfhfA3rVnPewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507275;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JhmqNh8yRKzH/gzqAQ6wR1OH3gwPVnjlU0i+R5Fhuyw=;
	b=odqkjkt5Wgra9ZeU4i1DjkRTKfyfSmUCMmutbR3LjOssoHH980VJhTKSZzhDbo9Rd2Y9
	 mMToWpOKue9NIi20xKJrqXceMhtpynAK86TkyJvbcfduAseTtNO/vXVheJ3yE9Kb6KFRJ
	 ez/OJ9/f9r8OBWSYQbTANvznvtAh1iNykbPcAmTXdLJAdBk0IyyhbqsRn3v8QYeqJe8Z7
	 516CPTi0ja3YdQ3uoflgY2247bForhGF82oDm8V3MyZ7l9HGov8Dwq54MWbQ0PTMjUcP6
	 FpIDcT8w3N9cuZHd/+uaTNTFQLwXY0q8Gg4XteR/FYyApalAWdh01PU+y2TEgNbowHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TdVUcyFo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=U7b7wmuO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075F9606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 11:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TdVUcyFo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=U7b7wmuO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797507273;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JhmqNh8yRKzH/gzqAQ6wR1OH3gwPVnjlU0i+R5Fhuyw=;
	b=TdVUcyFoWiWNgFqKmcwJjBtCHvFQ9ETcUV5AGYAf+BH8emwZM1dUHa+tmvnxE9irIuI22d
	alFmzTAk6hbij2TDEKpuRuJITtvyKhP5NpZBb0pC11O6jx6to3lT+0W+7dx2RNjZc+Geo1
	UyUJI1XhQWwt0MpFS4p0mGYjhr0qw6Q=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-625--Z6xjZATMTisePGgZl5sfw-1; Thu, 17 Dec 2026 11:34:29 +0000
X-MC-Unique: -Z6xjZATMTisePGgZl5sfw-1
X-Mimecast-MFC-AGG-ID: -Z6xjZATMTisePGgZl5sfw_1797507268
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc23a9d3ddso6869795e9.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797507268; x=1798112068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JhmqNh8yRKzH/gzqAQ6wR1OH3gwPVnjlU0i+R5Fhuyw=;
        b=U7b7wmuOwQXXzubghqYchiEL7+Bm5+S3YBqmYA4o1W+znr+e+MGvMIBrJH8o+syuh+
         1L6yZWbowwNFa/7IR/EFOzOCuGikaOrSQFYNiohZe9kFQeugIAeX/PRzpJZ7SZK4ft1F
         t0I4NgXKOSR385DqdK2ArGvMsVZ9PDnrL/biOass0dtXCzICFSRDpf3AzIddsDQuT0Ij
         shmLo6ng0TXylNeksVy43rKztcA9hUeNH6+UjxMM1CEyth73xfyvtlgwTkqvGOpoK26g
         06C7Y+tYQZ2ffxJ1L0cEM8d+08mzI4xUQUEzKZuNtF1bdzpvAA+h5CuK8SMeTwCsg02B
         mGXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507268; x=1798112068;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JhmqNh8yRKzH/gzqAQ6wR1OH3gwPVnjlU0i+R5Fhuyw=;
        b=Jv60YVkPr082LF613hlOFZr0zeVCpkMQTug8Oghgpbv/w+iC+hbZuKl//fZy0S9gu3
         b0X73gravJyK+JC4Ol2p0hdQitMRKaICjQTHnMPekyLIpNadFSmF414L5GvwzT1K2atl
         bCZypWLZk2QiqA98GcIduH2LZZYH7qYrdt99P0SE6sEzUlThCFI+kqBzHzmS/Zi7PuWy
         YaxYIHqE2RDsEe2WAgQmhpnihPX/tMJIympQ+Z0wtoYt0dfdr5nBPMn1yaZkveSECBZm
         SqNuyAwm0XyHJBROWKmtppU4EGRzCxKeSxuiVKITU2dFZ075grPyw0GN6kIgCvfU2Soe
         wHHw==
X-Gm-Message-State: AB4q+uH+jqH8vQeeOk0ZpUfyXpblUmraO1ksT2om21/qzA4uv2tqibq1
	/MYPmvBq7ADAqnqS4gTMLmXHcXnrw3V4qkmjpuODssYFyU45Lc8iR2Y0vJBux3zMOsQUkIERBGA
	t9gNE9whjj4E0EGjS8ZoGqk88SmZFpjwf/+WlRssAiIj/MHML2JLNDQMYmA==
X-Gm-Gg: AZFdTZfv6uGW4umXvH0cZ6Nfu6SI7rc5ZFB4OTtwmFMquv6UqDAkG1EjradMTkzA+nS
	kgCTN7GQy9yLS6y1CAznOUxahfAXp4+R2nLlgjHBYvP3vaWCh7XNlcsaHupfD/hw4vC5fUdmL7g
	iz7zW3ZcqcobmQbUHScpuWEj8api2HGUhtdb2vNgBp/k8rkWLtWfZk5WcH4UXnT8HGDlJJvS3iF
	nJtLdu/L3OZl5I86Sclp0nxSQpW2VUAi4pMQJ1JWiDEr17cXGCC/Gobi8HbHALXhILdq1BeaRqf
	0KpY6QNSnpD/2NoElVJWAGR6e6rqlwpLnUw2CwUoN5MTBxjErSI1dST2rgt/ALWQLZAP3BQ9Oga
	S8aX7cKCG/DJuk6hISFoYuYoXZAsZYZiGpgoD9XvnWNWQWpTG0Hus4RMDGobVlbasIVIKvsfid5
	84Weu+T1z6TH12q07Sd03t6YexczniIyt6n88vo7olJYmypEmj1pURbZA=
X-Received: by 2002:a05:600c:4686:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd9e0b406bmr30306365e9.9.1797507268474;
        Thu, 17 Dec 2026 03:34:28 -0800 (PST)
X-Received: by 2002:a05:600c:4686:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd9e0b406bmr30305955e9.9.1797507268092;
        Thu, 17 Dec 2026 03:34:28 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm98604425e9.4.2026.12.17.03.34.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:34:27 -0800 (PST)
Message-ID: <39644d23-a985-4fbe-8746-51b4380374e5@redhat.com>
Date: Thu, 17 Dec 2026 12:34:24 +0100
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
Subject: Re: [PATCH net] net: re-notify tx_queue_len when a qdisc resize is
 rolled back
To: netdev-bot+sashiko@kernel.org, jhs@mojatatu.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, willemb@google.com, horms@kernel.org, tariqt@nvidia.com,
 eranbe@nvidia.com, jiri@resnulli.us, adrianox@gmail.com,
 stable@vger.kernel.org
References: <CORE-ATNO.v2.r0.20261209023921-1@mojatatu.com>
 <179714931335.3136.17764672995718412632@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179714931335.3136.17764672995718412632@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/13/26 09:08, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The rollback notification in `netif_change_tx_queue_len()`
>    (net/core/dev.c:10237) ignores its return value.
> - [Low] The re-notification is added on the shared `err_rollback` label
>    in `netif_change_tx_queue_len()` (net/core/dev.c), so it fires on both…

I think both the above should be addressed; the `low` one using separate
rollback labels, and the `mid` one adding the mentioned warn.

/P
