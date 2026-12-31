Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712979;
	b=YBjCo6e9wipXYkFIiTzEpEj83tFJyWQsl4i4og+WX34hlETUaZQOPo70PeYrR0+/HG9I
	 cXHM9ucTYPFThX5VdHIRpN+1FHm2alGqlLV1kkm6oCIWU7CcfTYp2jz4IofkRKs9a8ILF
	 sxYMHAaCokK6nYCKbPJzJdQ8D1pT6B4LXDfSEFlbpkjfVGvFXBoAGWe3rs/I9qjrWHGw3
	 G6reA8gbxXHPjKQ1zels8PAs8+uBQilgiuSFV9H7zYpi3gM0khuB08GHMIvk07/zRx4re
	 Jd4xL3IbCNdb/DqqfnBsBP5UVYuS1MXdb2QTnBwDyHxA323eUH53SkJS2mRx89x1WEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712979;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=SAivnZQH2BKNA5lOZd7SihgZcUrhGydshf0ltvmFQ+g=;
	b=IgizFMBpVLjsyJeVw271yTiks1XYHLco+3ZtLygxjucgB89PpWyTt+5rffN1B8L/FiDw
	 a8JoQSRG9WGzNt2b6unccslQ4CpfBRDbKyIsC9U5n1FGDOQo5mmCaTB/yWxgpi/54P9k+
	 MjubK1e7lZIkDewVqK3qyDIE0dm87R/s8g2W5BfwLMCLbWVcfFPywuyXPdhBCFRGLTlAU
	 Ajd9R5uDWKBV8xaMivBDPNXSKxQZRnWSolGXvMXBQwLAXip+WL9UnJzyMEu4WZekZJXrR
	 YvXwHYWLr3u5RcIHXMaEHpzChHKmHpnvoEQfnNQkf17S0WLUOlWtfZQSRqcRzkXn9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GysnIqnS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="dGAo/kcA";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GysnIqnS;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="dGAo/kcA";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE92606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GysnIqnS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dGAo/kcA;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GysnIqnS;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dGAo/kcA
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5BE331F388;
	Thu, 31 Dec 2026 10:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1798712971; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SAivnZQH2BKNA5lOZd7SihgZcUrhGydshf0ltvmFQ+g=;
	b=GysnIqnSwelSdZwZhVD4Bhcrg/WDpVZig9E/5aElcviIfp3t1DniZ+smrrfSocJFEuLywj
	UVUEhxGPSsfrNYflCJ730lWvb2oG9B4NIbhZ9+L9EJuIE+VboMXVwG7ElYpiHwXwtaQ1Np
	ozzVo4BIZ6XSWjHoBxlZKdoElS80GT8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1798712971;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SAivnZQH2BKNA5lOZd7SihgZcUrhGydshf0ltvmFQ+g=;
	b=dGAo/kcAqBYEBtazFbjx6eWIlnO/OXjVuGPs+D8kTjSQGCdFLOkA2Kkw2nL8mgfX8wA3zM
	CbivPWKP4BUaWjCw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1798712971; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SAivnZQH2BKNA5lOZd7SihgZcUrhGydshf0ltvmFQ+g=;
	b=GysnIqnSwelSdZwZhVD4Bhcrg/WDpVZig9E/5aElcviIfp3t1DniZ+smrrfSocJFEuLywj
	UVUEhxGPSsfrNYflCJ730lWvb2oG9B4NIbhZ9+L9EJuIE+VboMXVwG7ElYpiHwXwtaQ1Np
	ozzVo4BIZ6XSWjHoBxlZKdoElS80GT8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1798712971;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SAivnZQH2BKNA5lOZd7SihgZcUrhGydshf0ltvmFQ+g=;
	b=dGAo/kcAqBYEBtazFbjx6eWIlnO/OXjVuGPs+D8kTjSQGCdFLOkA2Kkw2nL8mgfX8wA3zM
	CbivPWKP4BUaWjCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D4EF413316;
	Thu, 31 Dec 2026 10:29:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id MdR6LoouNmt+ewAAD6G6ig
	(envelope-from <fmancera@suse.de>); Thu, 31 Dec 2026 10:29:30 +0000
Message-ID: <1f9dc3e2-12e4-4e2c-a95f-73c2eca5d48b@suse.de>
Date: Thu, 31 Dec 2026 11:27:35 +0100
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
Subject: Re: [PATCH net-next v5 00/16] Allow compiling an IPv6-only kernel
 network stack
To: Willem de Bruijn <willemb@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, maze@google.com
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261216113212.GA1917794@shredder> <willemb.332bb7b19078e@google.com>
 <20261219063938.29ef2848@kernel.org> <20261230124838.GA1367402@shredder>
 <20261230070320.04e72f37@kernel.org> <20261230164157.GA1549845@shredder>
 <20261230114359.61b94281@kernel.org> <willemb.170fe3c77b90@google.com>
Content-Language: en-US
From: Fernando Fernandez Mancera <fmancera@suse.de>
In-Reply-To: <willemb.170fe3c77b90@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -13.29
X-Spamd-Result: default: False [-13.29 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On 12/31/26 3:04 AM, Willem de Bruijn wrote:
> Jakub Kicinski wrote:
>> On Wed, 30 Dec 2026 18:41:57 +0200 Ido Schimmel wrote:
>>> On Wed, Dec 30, 2026 at 07:03:20AM -0800, Jakub Kicinski wrote:
>>>> On Wed, 30 Dec 2026 14:48:38 +0200 Ido Schimmel wrote:
>>>>> We are left with some hyperscalers that "liked the idea" and others that
>>>>> "raised interest".
>>>>
>>>> If you mean me - I don't see any practical use of IPV4=n within Meta
>>>> today or "known future".
>>>
>>> No. I was referring to the users that Fernando mentioned:
>>
>> My bad.
>>
>>>> It's more that for me the patch set lines up with the general industry
>>>> scare about security. I'm not sure we're doing enough strategically.
>>>
>>> So far nobody said that they are going to run with CONFIG_IPV4=n.
>>> Distributions will keep it enabled, so most users will not benefit from
>>> it. They will only be impacted by failed or incorrect backports.
>>
>> Ack. Only use case I can imagine today is someone building a sandbox
>> for an AI agent and intentionally trying to cut the configs down.
>> No broad-use kernel can compile v4 out in this decade for sure.
>> Chances are sandbox builders will vibe code a new kernel in ${language
>> of the week} anyway, so yeah, not very strong argument in the first
>> place.
> 
> Not mobile? Or cloud instances. I can see uses for IPv6 only.
> And it does cut down on the attack surface.

I do see some use cases in Cloud and Edge/Embedded/IoT. I am CC'ing 
Maciej Żenczykowski from Google here too. He provided plenty of feedback 
about how Google is using all the technologies Ido mentioned to have an 
IPv6-only environment on runtime in their datacenters.

> 
> My bad for saying ifdef. I meant what Andrew proposes.
> ~1000 loC is still non-trivial, but perhaps worth the cost.

Yes, it is completely doable. I can prepare a v6 to see if we can get 
consensus on that approach.
