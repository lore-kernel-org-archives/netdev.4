Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738812;
	b=hLHXhlOtcnuAbmz2WmhtnO7e929IkeIy9Ax9rocyGa2b7i4ls4hDSF4rB3IpzasNvUSY
	 iC2TY2YmmnpxhMmgsvXzllTY4pNfcOpm5+qlaANxtdC9dj7WBxjcQPrqrVlZFBtE7jtrD
	 aFvNRzK3jMcSHIehH084YJ4lDoM6leUD0/j2+h6cfj+1o+9xQheYMpqc3F95mvEh5i6US
	 9lNLRxoSkInTwuO0S2q5jxHR3nvYuMdJVPBEgAHwRwuj/yVdC6Iun6B2a5BgVpeJ9yEsE
	 vp5extBiDqzBmYTbuHXyYtRpQTPRyDVUGogwRnp6ZyOaUkaOodVtWFGs7HkQid0VlwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
	b=D3M7JKjJAEdpQVibMLlsJkW8DhlM8yqnRcTYWj9PeScKNd1KGKC7iXwPRQbB7T9vZObL
	 h00G1tWfsMqxlpRqJYGVrp74BGkur+hxuUfOG56iVoLZOq6dXoq5Gltbb5O76brlm3Qo2
	 CNzlUMejKc2nJ20RJ6WQWmU6FM0Fx6ZGPgWEYMb44/Xe4h0s+tydC+GAhbNoEYQy3HYU7
	 W7ScMah+IGseudz41dfDonPbScRE3nqG9ttvT3oOkxF7L/3o4NuQhNaJXqEma7jjSqm/F
	 251/sSUshvhaGWhfG6gZOmtGcfQPPSFfJITNtPeghHWjpd61ZDnnfRzvJn2ZaPjCHcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yPi4ottM;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F25606A6B0
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F25606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yPi4ottM
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so4900782eec.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796738810; x=1797343610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=yPi4ottMDisGlJtBh9dFP4qEDU/5bbMJXgDLXOTx3QA6/mb2q0A0uPzE/eNEC06m6t
         TYrWHexa6A0BwG5SUE7DbgaqG3s0M+/XPjX7cuFYlieLT5Azmu/VIT4iup+S8crocFxp
         tZt2CumVAirbnr2aPD4GtTIivdhqY4X2adnxZpzkyUP/s+HMm7kmJcROEJ1zf1Q0ltmZ
         b9EFvOuQn98ghYEBqvMhZfA8hKan5ot2JQ1YcQ+0NsuTMllu6MPKsD7hkupj7PHlvtS8
         o8P0mMplqdpIBN7XXuWqT4OZrfha+PcL/JKoZJHEsi7da6uXlBQu0PTREqhb8r0Mgsc+
         h+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738810; x=1797343610;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=fi8xM4MqHp7ZcBY9XIBnwhiZ5OQUAgYpbjwYx/qU0+uaBxStUSx1bFFDofisttpb64
         Q6lSp+eYBn2NoyXmBfWHW7GksKceumXaaW3aTIqFVt7Pj2oWjWos0hQOglqWpWfbeOfj
         GrsbEgmoy+hUtB12B15jiwWv299nlqd8xpZVkfMoXn34Ax6BFUkxxtBB9vkwENk07zZw
         sHvjOt+SHeV9txEun2RoHCfzB22XyElVkxtwIhx2737FWy/A9U5FZt9VH1w7alTEobCG
         1MfkJ28fxuo/BSINcWMBLGchZFA7xbMBBWJvb8E1yJVGgZ2sBacF2xCv/ZK2Tcz4lx6n
         PvOA==
X-Forwarded-Encrypted: i=1; AL+hErHIbmC+MVS7x9sJ7bT4UqtC2ugZdga9YZ4jYkr2SfIqUw/dT8KQYKdCMyZz5zktfe/YQRxNdUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOhoL0f43lryEDZy8gzPf3LUnzHlsXu/ayNMAXfhqSS7rF8V45
	cTBMKAaWJkCaSG5M0+ffAL8XBIKbEh/SM2zk0eQsOxg2CgqcyzoJh8KcmKomGlsL0S8=
X-Gm-Gg: AZFdTZf1rhLRqUTPDIKJhJuDg/j5TohBEeA34p+EsNZqbzbYZGOEGI5psw4FR5dEa6p
	bxoQ7Q+UmAsc1wxEY+77Uxs5noMEGH0ONjhIgZ6qAGgsQ9FUag5PEqiIdXZDK+cxCCarQ1J7bxZ
	Ks0zRQXLPOP8c12RoCjbcfYC50lE6Hk7SdbQSR0zZ1+0HzKot4IXhjav0z65imHBCTOdRqFMySO
	BQeZzQKd6R5/G+Bp3EP8ybqF/uacr9BI5EDmjecX8J1v1u+/A+iTdMXT9pQlD7SraAFjZpm7z7f
	8a4XkJ3krJLOrNXlrkIXRkWmc9Jy4rroIKGF39Kxc1fUdu0y4K8VVfnmodTL7wqAYG9MCzyORJb
	/6iA6wT0bPjamypXqpM/PIMDCwq8TbH24XvAR6S5e8enrhJuJCOdxOOl2dxLbAF6UeanVLAM2Wx
	7GL266m4I+S9QtPnYbTEJwxbV4Qy0/M534wOeyMjXnHMFJuAmiMUkVtzap9NuC17uJfDWqeEMMV
	ntQRkq2jBUPKgJYvVXF6H3mviJq9jaC73Go9qy3BZQn5JmFuYv1SgGyO3tZc99yEY0ZKSzmvy1h
	EiWO/x+4epnptXjbrkFTocCHYhC25kHt1BR7gV4NK3ruI+q+l40nR33SJsJHdWj6JReTAWUTmGf
	lH2YbEAuy9zG+E30rbrTAGic3I9xTa6+RbxhAKsjsxIPwkDAz3DFux9XKjqXJfA7ekfdV
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr14684551eec.11.1796738809893;
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm54974293eec.5.2026.12.08.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Message-ID: <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
Date: Tue, 8 Dec 2026 07:06:48 -0700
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
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
To: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
 <axgM71ja7qe_czQG@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axgM71ja7qe_czQG@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 7:02 AM, Christoph B?hmwalder wrote:
> On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>>
>> On Mon, 07 Dec 2026 00:39:20 +0100, Christoph B?hmwalder wrote:
>>> As discussed in [0], this is the DRBD 9 rework series, for
>>> for-7.x/drbd and linux-next, and later the block tree.
>>>
>>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>>> replication, a transport abstraction with a TCP transport, the new
>>> state machine and meta-data format, and an optional DRBD 8.4
>>> compatibility layer. The patches are grouped by topic. Some of them are
>>> large, because they replace most of a file.
>>>
>>> [...]
>>
>> Applied, thanks!
>>
> 
> Thanks Jens!
> 
> Just to make sure we're on the same page on how to proceed: can I
> infer from the naming scheme (for-7.5/drbd) that you plan to include
> this in the 7.5 merge window? Originally, I think the plan was to only
> let these patches sit in -next for a while so they could get some
> exposure, but I'm obviously also fine with it landing in 7.5 ;)

You can't infer anything from where that goes, I just wanted it to get
some exposure in linux-next. No current plans on including it, I'm going
to let bug reports and you guys drive when it should land.

> Second question that ties into the first point: do you want fixes as
> follow-up patches with Fixes: tags for the above, or should I continue
> to send respins (v6+) if any findings show up?

Either way is fine, I'd probably prefer follow-up patches for issues in
the committed series, and then when you do v6 at some point we can
replace the series wholesale with you having folded in the fixes.


-- 
Jens Axboe
