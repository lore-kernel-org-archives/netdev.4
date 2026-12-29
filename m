Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573883;
	b=tpP9VcymaDLQHsazU+mX1YM4rSL7g5h69YLcVgBxB0Go+H0if6M4GShrgMCs91ig209K
	 M2hACKPYTj//4bSu6pjSnTeJr9QAVqLhiACLMA7OQF91n52goF0cI4qxdDqOIYN6MP1YB
	 rhrMRmn3eFwIxRuRC/GksO6VRzEw//6VN8P0fgg0xWUSxfVrTIXESzkgKNptTkCUswXZR
	 /LetPPq8e1Z1IaMz94eZ7kUZcUnZZhO9nI+KDWh+GBpetdZrof6f82hWkdBTUx9DhEMlS
	 6jAFsm3fYNjgdRJjAJTlU0Fg25BaJoG976XWiZW95dzDGzMLBcdoIvk5Vl8+9FsarGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5WgzOVwVWh+iBh9ha7rDrwb1q3GpTNluMhsjv3kO+2s=;
	b=aGfUhRIauNjevbJhhPoNb144c1NlH7/kMamU69+nOxmyZEcGR777KidsXaXjg+IE7wqL
	 lTBshoKY6perAhpqwxdP0rCAuaPoYawwyiAIN6CAAw5KzkFfj1AbjVFEcMBUCrqDDykFi
	 qS7+5cgoj3Fcc7T2mQ1Z2aPDLUVUexcD18p7j832LFj5t70+q0uwCzv7HtHCLV9N8R/vx
	 U7Pk0vHmhDOrMkoxHMM0zeVpXaGyema9sTU1c4Zvxj70k8TdN8ysl/loJGMkQ5Leu9+9U
	 GtJS/cASesPLJV2jkL6dd5tKTiOe6xRVrCTalKTxNur1C3TFHeyqGlPNOXs/N59o57A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la2mz8W1;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDB4606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 19:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDB4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la2mz8W1
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38acbc73b74so6343109eec.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573882; x=1799178682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WgzOVwVWh+iBh9ha7rDrwb1q3GpTNluMhsjv3kO+2s=;
        b=la2mz8W1uml7NZeMLmO6D3pZjf5MgJYkrNNnVnW0ZyzWdkr7s0K4XpfHuhOxOmSrPj
         FotZ1VZZHhJP+gk6n8EK6zv2gGeIEjLJ4jgQA7FsANJfUaEgFmMvT+K7edkkdIX0kgN0
         wUqWH9qYSt9QRMJ1kOuVcMDP3G5UrXpX5mflPWdvjUN4+p8xZ3cpdTYzRt+givEkNxfi
         FkWUq3iAZ18DiXiGKuAEfYHrlxYaejZ4MzzCXy73RGUo4oiTXSNovAckAp1gV3aUrDuH
         2HoKO2UKV4T6XHaODWQIuqpRQBp+g7DrFGiIOyJ1ZezKMzeWZQM4zfM/QzZZGWdOaIwH
         7zYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573882; x=1799178682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WgzOVwVWh+iBh9ha7rDrwb1q3GpTNluMhsjv3kO+2s=;
        b=BvsitjRzF6AKgfMLP37fAG3xfXZ2OhZIFO9e5kaaKfU2WMUCnr9VNE3BHJ63Jkk0ed
         S9vMv5Fe3p0FLb7hMy3xSQjZlBhJlfUb/W+xmpUne31hYYUy2lWSRisqTeB5C9BOI3v0
         o3kt+kESKTIV5LDJiN4TvKEUfFfFBjon37RA0m/2cXNbdN5oZNT63PjRfYrSLM06Ma8w
         uxxAV+8EWAF8UPURyxinKLNSymUUnNv0pGgr7w4h1bBHR+rf8zQn+bmAO7pyzAgiPqDQ
         xXb2zOip5raWkaU7zgohzUEhF3G57mby1TkgQH7EAerZMg7yc5o6p84bs7Ff87HL3oXv
         s0cw==
X-Gm-Message-State: AB4q+uEH0Lj2NNwXTzu1kjYYdVtK0nQJLmfjcQUaa5FVPu+4542e2jJz
	3U5HuyMX2qT+1i9my8cr88mrFEHxcPY4p9IhEwVlHChpy3hYoOjx1Xjr
X-Gm-Gg: AZFdTZeCtyvw9KHt+guOqy2cEA8R+ithG6o+A61SOGDgPwXLwn8pFg+TCkO+G9vsSwn
	OEX728gqd3/4VA6B5oL/MMX11MXxpp7bnKpQMLj52BAbZZ6NeS28DQMXJ6lki8z1rMJRpZbh8s9
	TbaKilUc1kFj9EK+H1mQPOncdRqW3e42h/8Zsd2CqY0JGYcd8S071J6LGDouVQin9tEq49ISRu5
	CqO51V0h2xsJj+11qhr2Iu6DLnuHqPpZzYR45dhdBFtgEyPvo1xiJTwAeqjCSSADk3iDYbWRFhX
	OYOggEC8Qq1LtZdIFcJJ9f0nL+s318v0rwUynfwvA57HiugdgJ0JNu5NLX4r5xfqA7NSGhmTO2P
	6zI2pMto/+TF7qSrcgTZi0jQBjp7KYRgZVNnQdXIDeFTTWsWse3c7ZyiFz6CJhI/A1Z5ydRYLU9
	EZern5gvzaKQT3ZVlM3f4YvQDLGrfcof54+ylwL6Z/kPWAv5mZNzRi2Dj5nzEhgcUjB+4onKCAG
	D+Pai2UXU5231vorO5bRgGxKRxYXJO3QuUDPzloc2AjTvqM8B9lhxdNrlKf1z6bJBB3FuxJvtSc
	HKOOZKY28KHo8USN99dLTAyi5Rs57+htMhzjocSavmaxznL0iO/q2hSqyzvP7CgKInrVaSvMtVs
	I/VezmEE=
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr27785457eec.4.1798573882298;
        Tue, 29 Dec 2026 11:51:22 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::11d5? ([2620:10d:c090:400::4:aafc])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm95699754c88.5.2026.12.29.11.51.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:51:21 -0800 (PST)
Message-ID: <c7eee567-abf7-435a-96bc-f640751283d6@gmail.com>
Date: Tue, 29 Dec 2026 11:51:19 -0800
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
Subject: Re: [PATCH net 3/4] veth: turn off the peer's checksum offload while
 XDP is attached
To: Valentin D'Emmanuele <valentin@devling.xyz>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
 Toshiaki Makita <toshiaki.makita1@gmail.com>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Tianyi Gao <tianyi@cloudflare.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org
References: <20261228224107.3297441-1-valentin@devling.xyz>
 <20261228224107.3297441-4-valentin@devling.xyz>
 <0135039f-8bd9-4db4-b5eb-52a062254fb6@gmail.com>
 <20261229190618.1144434-1-valentin@devling.xyz>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261229190618.1144434-1-valentin@devling.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/29/26 11:06 AM, Valentin D'Emmanuele wrote:
> On Tue, 29 Dec 2026 09:27:13 -0800, Mohsin Bashir wrote:
>> I was wondering that the software cost (as you noted) may be too high
>> for certain use-cases which may work fine without this fix such as
>> XDP_PASS. Should this patch be sent as RFC?
> 
> Hi Mohsin,
> 
> True, a program that only returns XDP_PASS works today and just gets
> slower. But with XDP_TX or XDP_REDIRECT these packets are dropped, TCP
> doesn't even connect! And if the program removes an outer header before
> XDP_PASS, a wrong inner checksum can be accepted. veth can't know the
> verdict when the peer sends, so the patch does it for every program.
> 
> The other way is to complete the checksum in veth, just before the program
> runs. With XDP_PASS in a KVM guest, compared to net:
> 
>                            this patch    in veth
>    sendfile(), MTU 1500       -41%         -16%
>    sendfile(), MTU 9000       -32%         -13%
>    send(), MTU 1500            -3%         -11%
>    send(), MTU 9000           -16%         -18%
> 
> send() gets a bit slower, but the worst case is much better. I'm happy to
> switch to that one, or to resend as RFC if the maintainers prefer. What do
> you think?
> 
> Valentin

Hi Valentin,

Thanks for sharing the details, this is informative. But the original 
patch is more aligned with the current design where veth already turns 
off GSO on the peer. I'll wait for other reviewers/maintainers to chime in.
