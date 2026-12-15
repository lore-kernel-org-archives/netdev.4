Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358197;
	b=iEAI6JAzgriz4ZxChzpyGnoTKgFN6en4LfxCGR5cihvtX9IeRcIvRDqrERImcJm8UCJl
	 w3w28070mTtWtrOIAyk33vi+lALkFq2BQyf5uC7A4wtfKfMXfdlyRCijYtnisONauwkra
	 fk2zu/3lBXcrBNlIkdFL0d6wg4FutCAbouJSKgYVHTk6SrL05McBqwv7gL4TEy6eh27AK
	 CwaAAqAgxxQfUb/N5aPfnS8v4er3I4P6SOM4Yi0Oi18REGlAZ5AwkY4iOAGJ30Shx5ZgZ
	 msEqTd9P3D6+PrLk8wYQ4khwQ0mqB8nhZfq5DymyJSp/h5tNRWrHNfVPO7ic4pPQyZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358197;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6jHx+znCfXhGtGLC1W/26l8jqN7Cl3fCENfR/k5kbe4=;
	b=T3FUlFu2ITqQ6Mcs1mm44wkdHZM9LCM9ynviC1tPB15mIlu3bNLK1uNEO8ltkStxInKS
	 kfoHK4ezq9MAEVDUKRbscEQPl6h8JxCBscD4zQp0cEO9zZ+llkGRxU7bI1Tl/5QkEQIvc
	 6Iv4fxATvAtEss27mAjqILN1CeaMlfcGhLD00Tn5pYEr2L0KH7y78fWSH0Iwv4v440F9m
	 mAiws2j2YO6kAHXK3uQMw76CbcOtZwYTzkZLpwdIKpIe2BYwuYIWNLDABACwJnYTNuKn/
	 4bsy3RjJFCuDjD7dvs9HCa0aVjruRvHmkI9pISj+OUuiSpNJSLq9Wtesi17N8DCWGig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blRIXfF8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362A3606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 18:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blRIXfF8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3ECF1F01564;
	Tue, 15 Dec 2026 18:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358197;
	bh=6jHx+znCfXhGtGLC1W/26l8jqN7Cl3fCENfR/k5kbe4=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=blRIXfF8cbM64hf6RPJzFvO7K0vWnp92DJdqVk+4CfSzPJNE+yfBbio3minFQGwND
	 KaxwMy147d/3BlczLlunvPnSYsBrlAAba+LTgIgPQf82NI26Z4GUriSicWVVQYtwSH
	 IB6TJ3ba3wuuUfw4tNKS1Mfm1ziw+GaJRZ7sgUDZfR0b5hWJJvdAisxzHA+EvovRzJ
	 Uq75Y1VVpTwczJoZ0kjnm3B2DvSP+WT2CMrOVG3BvE5uE+z2NNCnFx9iQJTZDrREk+
	 RfTwXwR8HdwY2NGXoC30/ECAnv11RECVylz1UE63Cr8qhGZgbjWCW5NNsNeOmA3vLX
	 SWMBXavyJTPgQ==
Message-ID: <9e21ca63-c7ea-4389-8f29-46bc5f7ef721@kernel.org>
Date: Tue, 15 Dec 2026 11:09:56 -0700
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
Subject: Re: [PATCH 01/16] rtacct: use the common generic_proc_open
Content-Language: en-US
To: Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org
References: <20261215173549.460239-1-stephen@networkplumber.org>
 <20261215093839.70f63867@phoenix.local>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261215093839.70f63867@phoenix.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 11:38 AM, Stephen Hemminger wrote:
> On Tue, 15 Dec 2026 09:35:49 -0800
> Stephen Hemminger <stephen@networkplumber.org> wrote:
> 
>> rtacct carried its own copy of generic_proc_open() that differed from
>> the one in lib/utils.c only in returning a file descriptor instead of
>> a FILE *. The path resolution was duplicated, and the local copy
>> shadowed the prototype in utils.h, so the header could not be
>> included at all.
>>
>> Drop the private copy and use the common function. Its single caller
>> read a fixed size table, which fread() does directly, so the raw
>> descriptor was not needed. nread() is kept for the socket read that
>> still uses it.
>>
>> Output is unchanged for a readable table. A short read used to exit
>> with an error from nread(); it now leaves the table zeroed, which is
>> what a missing file already did.
>>
>> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
>> Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
>> ---
> 
> For iproute2-next. not sure why subject prefix got lost

It is hanging out with the other 15 patches? :-) I only received the
first patch.

Also, you cc'ed Claude Opus 5 (1M context) <noreply@anthropic.com>
