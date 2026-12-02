Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242585;
	b=lQylTVZ/Riu49bm2YlZYEhZGCcm9qKgddFhOv2FfJ+H4+3ZTZXZwO3ADy8OM+WjYJJ6P
	 4ib+QajllOOz6kTBTppGXGuhloIVB0zWYophMRQwZik4KD+sY5MmXv6cbNXkEfcs0xzj3
	 +xn0t9xTCDVIBJCWmJRGibs+IT4LlLit5ApWjQl4Cqi99QMxP8D89ToDi0S1B9OwkCGPg
	 5l5vYOUqNyTMytdOKbQVa2Dz7pGPZLotyo/l9ZLMcyjCYYNVQJj3MwRKx4ww4CFBlbQpI
	 J/tANODnBBD4dhf3wdf1AQ2Uk3e+24URgUT7s7jvOL5w4jBwLuTNZOnzYZYaGwYAQ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9wzgQfcxhzIY2+wEebH7LVBgVJaJZykWWd2KBhH+PEo=;
	b=5Zt3RGcfobuQh9dpBymzXvXMp60Y+MhTva/RPqZcsQn4/SAam41NuvrnpV1zDs4LIu/b
	 UUhmMYbd7wmbD5zNc189Go6SXe4OFrSItT0L8+UYx4Pig/bYaAGAS68VFUl6QVVj8hcpk
	 zwTPBVOCzRJATGjeY+e/U1L4bfCuNHqnF8Be4Je7NS63paw8fOrIegWXl+LbdSBvK8NXN
	 tVMP48vTNCoddlbB+gCcpSUBTGYgZBiCre33E/gJuuRpFxY72IPa35ngElyHOWJbHmf+A
	 hYVRX5Br8AlSI5X+WuxOCxQ3mgFFkvxq51cgxb44NUiXEOdf03X4Z0rN9thDvZiitVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1GeTQ77;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F3C606A333
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 20:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F3C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1GeTQ77
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5b910c838so4054202c88.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 12:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242584; x=1796847384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9wzgQfcxhzIY2+wEebH7LVBgVJaJZykWWd2KBhH+PEo=;
        b=e1GeTQ77Au9momuvdVCCzOo1UamwRuuPTK3Nqz1cT6hfvcKcX5F4fJEU3DMURNv0qo
         j4V11JMMTpe7AFsQ2qtNVdboSABnNusvxn+cv2TWCiwCAGEqKvrxeHl7+TVu/D9K0ekD
         32lKZ5s7+JGC8mA2/rIjElz1rLv+iteuyC0G2MwzXEc4dFbH4miqWYLjDlETTD4ADivo
         25PpiU0f5IGUBgkyH6J2A/Nd9W+E2JL68Ic3fUMOyR95wpwnpfn+2M4cAF9m81neZo13
         zVcjNiIXubAohENRNrZ4L3cShyS2q6KJ/VNZW6QRulEdZkAAY4VJ1IYdtJF3Gl36h2VI
         Yb9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242584; x=1796847384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wzgQfcxhzIY2+wEebH7LVBgVJaJZykWWd2KBhH+PEo=;
        b=YvIdLYpUal8FJJd8/96KaSUSa3hvDUFP93GLOznK4mgpmF2OHIMNgZKY8YugqBLikT
         Wh5ZHr6b/ulB41upVvOsVpKdVXoHVubfjmm99QHYnW6lG53pasvFGiVwL52Unq+LooHf
         sAN4l+pcaV2LWRn8RupIXg+gZq3K+aELODBSjoraP3aQJPxP1UqOnX6yIN/GF94b5iWP
         Trf5TTGyXl6jfwzTv+PsvGGsTgHaEsnyjh0QGQfqEEurubrc5NM3On/6eBwCn4CNznIj
         8P0YuQfY92UaZZCdy/lVCJ9UcyuzxSItuRiBNckiH8jfOzosPV6Akyqaz0qk8bWuLTTT
         6cdw==
X-Forwarded-Encrypted: i=1; AL+hErGHeJC6CT5FSqWJ9oFyS1XBbkHPwQBMxZFLoi5SN3axC1bQtVWXcJmcRdUsTn1GRtZEy/yAVNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cDHppftnqRzHvfqbYuYned3uQLbIvZUlwel8+X8SepAx5Oa1H
	iLmolDMxVpNc4zCtwnAne6OY5aiejGEO8T5IWUK9IEOKAfnxnFG4fxgb
X-Gm-Gg: AZFdTZdpjJmQJ/TSBY2PBU1DlNfk8AV1/1sWcPc83Hhdu1dJZw54oTpBmtHFbePgwM7
	vXb+PSfKjRgf1oZQOzemRYq+wNoWMeN+WiQ3MQevzPUbOucRYbrmh6A53vGbhP4glbf8nPhZ5HF
	uMWy8cz/iD5eLyZmCJhl00ndCUPlCprvnRaewCJfEeq1QmNTorgGadtv3rY15+L26HFr1TYM0dm
	df+Se5DKbmerTbLhVAtS0xZw9G/hUJ3FjSqoznkTMtSiPTqpw6DUnwHWRniYNFn27Ii2qeWZQNA
	s1xZiemSbZsOR5Odnryyc4uEjti4ceS5ErYfpc8wbNOnsqJQFnRaKT9f5nVn4uPOsG5plp4LIUY
	Md+hKUQMXs3+Af6TdJY7fM5RiKzRIznCa1vcfCc2JhtragtzumqrTq7GGDQcJ0BamCzF9Iuy1a2
	eLvlJSQWMa4ALcUeJJi8w1qoXdbFg+jDHzNQ4KpsHxU5HyXnQagZVHQ5ms4CjHRM122kiAvsjM1
	DCCVHZ8LggYMx0ZH+W1+4Dq0axNfh3ZPquZmRaAV7PJib9Y9SRJxgb/hrSAVsKxFrBVt6JwFsiW
	zNhAqUbFnFV1wxoV/5Q9YmJ7JbYfMXixoTX0+6KIG+eTd2DwDH4uyIAVwwiR87Jx1yQ=
X-Received: by 2002:a05:7022:6985:b0:1af:16c4:d06b with SMTP id a92af1059eb24-1b55686d5c1mr54378247c88.10.1796242583387;
        Wed, 02 Dec 2026 12:16:23 -0800 (PST)
Received: from ?IPV6:2a03:83e0:115c:1:2763:6171:8d29:cbc3? ([2620:10d:c090:500::5:32eb])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm106125902c88.13.2026.12.02.12.16.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 12:16:23 -0800 (PST)
Message-ID: <04caf16b-1f9f-4952-a0d8-889d848fe930@gmail.com>
Date: Wed, 2 Dec 2026 20:16:20 +0000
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
Subject: Re: [PATCH bpf-next v2 00/13] bpf: Embed local storage values in the
 storage object
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 andrii@kernel.org, daniel@iogearbox.net, kernel-team@meta.com,
 eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>, edumazet@kernel.org,
 ncardwell@google.com, kuniyu@google.com, martin.lau@linux.dev,
 netdev@vger.kernel.org
References: <20261123-sls_f1-v2-0-76474de9b052@meta.com>
 <DN84Y298SZZL.3GHOLS9WYETHQ@gmail.com> <DN8A36W906WG.1BTUYRC2FIIR@gmail.com>
Content-Language: en-US
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
In-Reply-To: <DN8A36W906WG.1BTUYRC2FIIR@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/30/26 4:58 AM, Alexei Starovoitov wrote:
> On Sun, Nov 29, 2026 at 04:57 PM Alexei Starovoitov <alexei.starovoitov@gmail.com> wrote:
>> 1. Move sk_bpf_storage to a tx-hot line. It's a one-line change that may remove the first miss.
>> 2. Prefetch early. Under a static key, prefetch sk->sk_bpf_storage in the TCP transmit path, well before tc egress runs. That hides the second miss.
>> 3. Prefetch the sibling. Once cache[] is loaded, the other map's pointer is already there, so the first lookup can do prefetch(cache[B]).
> 

One more thing: currently prefetches are removed by clang on
x86-64. There is a kernel patch to fix it: [0] and I opened LLVM PR [1]

0: https://lore.kernel.org/all/20261103060658.696994-1-martin.ankerl@gmail.com/
1: https://github.com/llvm/llvm-project/pull/248194

> Numbers are back...
> 1 gives nothing.
> 2 and 3 together are on par with this series.
> It's better to do 3 early too. The diff below hides both misses:
> ...
