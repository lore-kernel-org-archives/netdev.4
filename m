Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803311;
	b=k3obpK78oSZNPWYe4CC4g2ta8U20J6oM3/DLSQF8+mU7n2CYGw7x5zJbl838E31a0Zxi
	 Ujmn3eud6U4v9wpbxHbfPLXlB+ygMPYFffmywuiuwYJjvY7N43IlIFU8/JUcaVX2nmCKu
	 Zj42LafkAGQHX2tf47fhiSe0pmHNfWrTzXgWqPrUIiuEHg7HP539LNLwJuZWePHdOXj3H
	 2MmHMU8fVGxeKQTJqPODxiq2K1vmAhbWmvHnuw32KrslgmL/Ur7pCtBdEzyJMNgwLrbWL
	 ClHTi62BawkUZIwRvrxDQaPGQvHbCiY5WxcNhO60P8cL79vqD8vBD5PIvBT4xVW2fNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803311;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=v/6RJD8US1qgwpF2v9NRbvKCk0hZhyiWLSrJSAdYIrc=;
	b=ZE+bZps1aKetOEY3OST4jkgwqBEcegreVFSH8zvMDn3vLyd467R5EauM4BoW3tEMGZ4F
	 2w9JsUmo/R74sX0EoKxQveKMQhcQtvmRc37GKwC5E5Bar36jc90fy7PocBb5cGiIgzCZf
	 Q7Ngp5oJx22Yka7CgQP14bVeTa4YFKw7k759J0D81ZcgVMgy5db6hwfcywTidel5DAuqM
	 neHHqmHT82Qok1APnWkI5aZ8CqqiUnD7d5S460okDehjs73gAWzfMRQODZXJKMWmBTKt7
	 8c9XNwF+eZgnnSSyM8RXhPojKpDcJUaJPJAH21ZNFSg4oJy1Me55+8vmzzJEk24xXVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="StTY/xVq";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m+RMXcVo;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EA3606A684
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 08:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5EA3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=StTY/xVq;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m+RMXcVo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796803309;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v/6RJD8US1qgwpF2v9NRbvKCk0hZhyiWLSrJSAdYIrc=;
	b=StTY/xVqtUpwmMrR9QjSF+6w/Ronq/1jvp0uvKno72MAP2K8PA4RFj/niwCrEYAeo4tBq/
	iQ480QiNbVq8wMy4QHaDXxiDG++/3Ma0JszgD4+R7fTyTvqYYFZAy1OfSeTHuzMmPTycgJ
	bXpNv3PypFJ7CId9Au4teCR3n8ohj7s=
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com
 [209.85.208.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-341-yia65ZdoP4mNsdmOMciofg-1; Wed, 9 Dec 2026 08:01:47 +0000
X-MC-Unique: yia65ZdoP4mNsdmOMciofg-1
X-Mimecast-MFC-AGG-ID: yia65ZdoP4mNsdmOMciofg_1796803306
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6ba91bdc511so456946a12.3
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 00:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796803306; x=1797408106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/6RJD8US1qgwpF2v9NRbvKCk0hZhyiWLSrJSAdYIrc=;
        b=m+RMXcVon9nGCDsIyUDJivI6JL+rwncfXRrylP2iipKAA0Bj+thJw83nIUGFlcSYKt
         sOAj9z6ytSkzvcO0eqeuQ5YNHgdeMkArborEza6x46EFGV35jti5fGMKlZcka27djFyk
         3Kso7ZwfissiVO/Si3AwAxzgFOVLdCyZa/+Z8o4JfzyhKOE1x2TiFG6wBUV2dDYXzIuO
         UpOG7oRidqTO2qP8tKZeWREjzbNXFPmr58232Va2eIoMLdVZA8lUzxdXMxN9O/saMqNC
         I5O0nX3Vbcd9n4GMtHgcW31LVObtlVsBAyF8ytySYjXdNxXcRDH/EYhvetFBkAf3PWKj
         W8iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803306; x=1797408106;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/6RJD8US1qgwpF2v9NRbvKCk0hZhyiWLSrJSAdYIrc=;
        b=Cxcx7roeCUVF7wTugmNFx3eCIZq2LzDoMP9dlTUNsmbQTecebkJcaINomlVL6UKlVn
         oDGnWxnYRgtqZGI032QPA1OXxqTtb3P6QmSjN/oSG+T9rp1N1d09V9wNFOY/X5mi3Gf5
         CZcUc49BS2K3FleZXIDOnQZRZiAGcWILupbXXxBpDTMXW3ECDKR3vdTwJ8BlNv7SzgAq
         5aGaHB36NeKjNcEWGE5S/7hZT2OKZcINQeXf5Cxn+eNRR2D93AJ3FuBIiVepDGcBykX0
         iYzZvlX6NQle9gLGk7CfsxwbeltPnY206VnsDg6RLycRXqZHXc1NE8BTtcaiBlDBwb6I
         jN/w==
X-Forwarded-Encrypted: i=1; AL+hErEPDCPuUFT5lhrB99/gkeHrrTFhypuUdzjFyk7P86w7oJjZdfqQ6QuY4yfeLXxs3tm04RFDsvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaBIPvBp1tPTHiXqtw7Z8VDmBUIU4pNp1XOIXaQ7gDkpUB5KWF
	uNy+sQRu2ptZj/OAch4ywp0aD/N1YUolTL2Y5rqOGnDNmSGNmUU/bd7theESdoiNBDdTkwecUVa
	wZhKl54tO9VAfhpjkt+HWAHac75mqUyIzhfZOr0nNVAKBaTM3prmZTaimPg==
X-Gm-Gg: AZFdTZe9/IF60l6EcSlsa8eJwrz1iAOcsM8/ppxg0jX9CPEJ+fUEKb7ubbTQavAwKb+
	7D1V3wZC/vPGlRWZVeyPBT3q4XHQ3QTdiuSMYek2yTe0KQYICLKb7SqbEYueHKncEj6czRxkPHZ
	qgr3dqZbrXIM9XuArxmICqruiKhDwW2A7DEtKcpKyk7zjyTnpV47ofRX9m9oz3YqjlL0FXeLXsR
	eqdU5hO0jmVlrPC/NLTS35Y5BZBz1vr30FSrXgtBlfzleRSrnuYkNXS0EsKL5xI83JFpuH/KY0t
	JWHCBqMhjH2asJyDTFuU4dCLJ/NbmK2qYgs/u6KK5YNpLu7G8bvm/7LXitLZknH87AqEik4SL4j
	knVr/fzc8XKOEHS6MdWXdycGGRxbGDNIeBgIjpdrzJzyTwJtAzN3EnVwX52AfLX68K7+28qxKsv
	ZNvHhHw6Q55LXZTdq9PZnkLAxIV1vB4Ci/VxGoTCPHm+k=
X-Received: by 2002:a05:6402:c9e3:b0:6bd:2fdd:4d0b with SMTP id 4fb4d7f45d1cf-6be65fde917mr934252a12.42.1796803304995;
        Wed, 09 Dec 2026 00:01:44 -0800 (PST)
X-Received: by 2002:a05:6402:c9e3:b0:6bd:2fdd:4d0b with SMTP id 4fb4d7f45d1cf-6be65fde917mr934149a12.42.1796803304036;
        Wed, 09 Dec 2026 00:01:44 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca713dsm4773308f8f.3.2026.12.09.00.01.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:01:43 -0800 (PST)
Message-ID: <c7c91238-f292-4fb0-a5d4-0e52f2e2290d@redhat.com>
Date: Wed, 9 Dec 2026 09:01:42 +0100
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
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org,
 willemb@google.com, jiri@resnulli.us
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 donald.hunter@gmail.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 Petr Oros <poros@redhat.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
 <253241ce-bf42-45d7-a84c-6b7ca3f8d0cc@intel.com>
 <17e30043-cb98-40cc-a41e-fa01c302c338@redhat.com>
 <e3c74600-54f3-4b3b-afe1-75354636e78b@intel.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <e3c74600-54f3-4b3b-afe1-75354636e78b@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 19:02, Przemek Kitszel wrote:
> On 12/8/26 3:27 PM, Paolo Abeni wrote:
>> On 12/4/26 13:53, Przemek Kitszel wrote:
>>> On 12/2/26 1:48 PM, Przemek Kitszel wrote:
>>>> These are fixes for problems that are already there upstream, found
>>>> while working on the XLVF series for ice and iavf (more than 16 queue
>>>> pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
>>>> for net first.
>>>
>>> summary of sashiko feedback:
>>>
>>> ice patches - no/or pre-exisitnig only, please merge as-is
>>>
>>> devlink patch - too many bytes allocated for same netns handles (8B),
>>> please let me know if you want v2 of this patch or its ok now
>>> (more precise allocation would result in more code ofc)
>>
>> I don't think a repost is needed for sashiko's sake, but IMHO patch 1
>> and 3 should be moved to net-next at this point of the cycle.
>> Are there any functional dependency between 2/3 and the others?
> 
> all three are independent between each other
> 
> note taken for "late in the cycle", apologies
> 
> would it work to merge into -next tree from this PR or should we resend?
We try to avoid re-submissions when possible. Sometimes I trip on tools
limits, but it looks like this one should be straight-forward. No need
to resubmit unless asked for.

Thanks,

Paolo
