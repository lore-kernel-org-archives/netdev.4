Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740056;
	b=AyP1snzYjcJczZ7VwVU5lBcnewG5X4JKfyhEDcsxs2Kn3I78moEEBf2tcanC2PegDts8
	 luJuDhT6mjHZZvBvgTWHfkYvutL0c8jawWXgXqrEZcaWGZcG9ECfSObBjNsS4tqJw3xTN
	 QV6JKh5sRwyPWgWfUwBefbGCeXxgkpLnB1xWfIXVLQCsCD/ycIq7qpAlc+Dcph+hiWjUd
	 QHEpY92ZHD9RayhK/5Co8PN0cCVF+zCC4iAIdTlOp1lUoCWS5ogqzkKKG6xyq9bxNYdiy
	 fHEgaHo2KkdiIBa86fj3vGmSEqiUYWJpm5G9W2wOvxFhdBgkoahAIZUc4r+0u9FB5Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740056;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rfoKgb6ImFgLA0n5ubIE3/67Aq+9pS3rj1D6fMRGldk=;
	b=yld7kQeXP2cf2gdynFoeGfLvwm2sRcHq5K0Yvw/YfII7T8M7I3H4pYyOEa6UeYuWww46
	 pIClSYKUV1W6QixcliCqcBXC36o+mLc7pF3J+EXkMVYdIdPu+tdWCU74VTJ/BGVOq9aIm
	 jWs+s7lEJ+wesYJWA1STGP7JyMGHjsMLPg8Lw3Vcmc30hOwabuuerIXywysjWfNHhOYWa
	 mfxcNcbQ0OTA+VZe8i7FwOnkvNzj8BaIhKXIJikjVVZZaKI8tW9O7Ye1Hj0Poiw0kdaNy
	 YJf/szXV+y3kpd/AzeMcb6aUCdWN5m6JABo7i2WbInpR5DlFAM8A0U92sBtlH3htA2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B8p5RbRb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kt7itFjw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E85606A33A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 14:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E85606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B8p5RbRb;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kt7itFjw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796740054;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rfoKgb6ImFgLA0n5ubIE3/67Aq+9pS3rj1D6fMRGldk=;
	b=B8p5RbRbP15Qlc1jvbbk6sknkWxZgmC95MurRMOZeOLOFzdF6Zpogidgfqbeplf4lhv8WH
	2+4TbeKPZpKAdT3Gu2TN4XyEPEFyFCEXfh807lrGKaPGjW4UDQpd3QyUWb4U9oJfTZVHL2
	oeqpCwhFXWovoLzFm41dpet5MO+YNx8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-32-bG8FeF-tMU6bbq4F8WmUUQ-1; Tue, 8 Dec 2026 14:27:33 +0000
X-MC-Unique: bG8FeF-tMU6bbq4F8WmUUQ-1
X-Mimecast-MFC-AGG-ID: bG8FeF-tMU6bbq4F8WmUUQ_1796740052
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-492b5408dedso2740028f8f.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 06:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796740052; x=1797344852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfoKgb6ImFgLA0n5ubIE3/67Aq+9pS3rj1D6fMRGldk=;
        b=kt7itFjwLN7PY1VoquwGEHORVy/GKQAD6+ju2CO7lonA5xOB4FM/GlyX9aqQIvqVIo
         dUyUA+OA13U2zB43RSW/QiO4tLhzRSewEmUZ9GOUXUNJkKDPcj0/uMwtKQy86dcjgqXe
         QhDIyHEDe9gSdAK8PXpGY1xt/zX/xuYi/Wqi9A6SAcu6X+qzp44NJzSt7A4VN0IIKdsl
         rbzDvJ5HG6F8W4TbR0Ewq7Wo5kEmhidTpE8COeJhpKwdKalFMNaAgWg5nUWQ6GxJUMdd
         7BXgsC7JMpEAaRXfXJAL9cCdxt9y8ZR3ShSq8hH5Fnvzk/URbtI1edlk0/QqHrnauEOH
         qV4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740052; x=1797344852;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfoKgb6ImFgLA0n5ubIE3/67Aq+9pS3rj1D6fMRGldk=;
        b=xo1Lxf2WLpL9jdF3JIC2J9bbyVIbpNgBUn1I4MMcc2C5Hyw3b3MSqFcIxl2HLStWoz
         b+XyWuVFxKjB/PAefq+2QSEjJrJT0/GJaq9zYa+/TAI6ens/ccamvR01uZw+6mwPTY8s
         ooPuHh834zHCmQv/eTx79BXysIqo8OPMzByoYoRPAjzg78c5KRDHCGBdPy40fevLJf/P
         J6RJpMFYec8Ub5eBj1ATR4UBRHo2dyw+GIBMQgW9Hk9QXvtw2wS0Y+MTzz2e/hZwes2x
         Ul7rr43xPtfn9U1Iit/0WnMaZMSpMCXDiY+oLgnSUtVNwNmElIKPpR8LDJJktt9D5TpG
         4xVA==
X-Forwarded-Encrypted: i=1; AL+hErHWs9b/ckVp9aljP/kfm368aOaLV3AHGe/unlOTg+PCw/tk8hCq7pyuJKoRhug2oQhOctEnngM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8iXvDYVuc6KzFZwAQm8aWOezGg01p5nm0A7gcUygsCadXUj9s
	8bXzKJRHJUcGfRMvyFIFgeOF6ANZZxlPx7L74JLBAVqphljhyfKR+n2hi5KzvXMe3AMqvUkBveM
	oChkjfrXz2KSkZ4Nft7uZBQ65VXqPSUXJYCN84ExR2zDZZ6jY0D6NgogRuw==
X-Gm-Gg: AZFdTZeSP46FhZkgVLgxoGx/2nagM5hqV5pmy/zmMz9sk7ZnvKWRLN70EfV2p8kISt8
	KvMK6x7LgKEHzEBQkOEbHXMs+cRJ+/eh8I3+S2Mxg5qXtVmLgY/hfRxkIHPIa4JJ1GXCdpcp8fV
	aFm5ezAZv5JfYAZ8X9nl5RWeSH4jNEo9M+R5ZfrcC1T4nJ8nP+EkPdMlcXUg2LsQ62P/nDR2SxE
	GF0hSgAFaO1NtYD2D3l61LK65jhs42uiA13LOxQiF8F1MnHkaLXrKuB5kuKYl5BWgUSN6OqggG+
	U3qrEz8usqpUXsD86+CVNdkuMpKAIVOqW5kdAtA4wrrycdnJr1Pk/vNMdoL7MJkEB9fb+MjYH+p
	dJqrfPayYGN64vMbUqSN5bEFGAfUDgvs8b+U9HVqu4e1pZqT0zMNxYtWa8kfj4UdcUSXrNfZspe
	CiCLssejL7jNuOdMXacVOwoY8Jiv6q23ubzQbUb9iql6w=
X-Received: by 2002:a05:6000:1786:b0:4a4:f86e:d90 with SMTP id ffacd0b85a97d-4d1ecfcc876mr29366142f8f.52.1796740051669;
        Tue, 08 Dec 2026 06:27:31 -0800 (PST)
X-Received: by 2002:a05:6000:1786:b0:4a4:f86e:d90 with SMTP id ffacd0b85a97d-4d1ecfcc876mr29366095f8f.52.1796740051174;
        Tue, 08 Dec 2026 06:27:31 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm31063257f8f.50.2026.12.08.06.27.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:27:30 -0800 (PST)
Message-ID: <17e30043-cb98-40cc-a41e-fa01c302c338@redhat.com>
Date: Tue, 8 Dec 2026 15:27:29 +0100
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
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <253241ce-bf42-45d7-a84c-6b7ca3f8d0cc@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 13:53, Przemek Kitszel wrote:
> On 12/2/26 1:48 PM, Przemek Kitszel wrote:
>> These are fixes for problems that are already there upstream, found
>> while working on the XLVF series for ice and iavf (more than 16 queue
>> pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
>> for net first.
> 
> summary of sashiko feedback:
> 
> ice patches - no/or pre-exisitnig only, please merge as-is
> 
> devlink patch - too many bytes allocated for same netns handles (8B),
> please let me know if you want v2 of this patch or its ok now
> (more precise allocation would result in more code ofc)

I don't think a repost is needed for sashiko's sake, but IMHO patch 1
and 3 should be moved to net-next at this point of the cycle.
Are there any functional dependency between 2/3 and the others?

>> Patch 1 fixes the queue count passed to the FW when ice moves VF queues
>> between ports of a bond: only the queues with a valid TEID are filled
>> in, but the command got the number of all of them. Reported by Sashiko
>> on XLVF v7.
>>
>> Patch 2 takes vf->cfg_lock while ice changes the MSI-X vector count of
>> a VF, which could race with a VF reset started by the PF and oops.
>> Reported by Petr on XLVF v7, XLVF also extends this path.
>>
>> Patch 3 makes the devlink dev messages fit any number of nested devlink
>> instances. ice already nests one for each subfunction in the devlink of
>> its PF, and XLVF will nest the VF devlinks there too.
>>
>> Known, not addressed here, as XLVF does not depend on them: the MSI-X
>> change remaps the vectors of the other inactive VFs without their
>> vf->cfg_lock, and its fallback to the old vector count, after a failed
>> VSI rebuild, can fail too.
> 
> sashiko has not bothered to read the last paragraph...
IIRC sashiko did not propagate the metadata from the cover-letter to
the individual patches review, at least up to a little time ago.
Guidance to sashiko should be provided on a per patch basis, after
the '---' separator.

/P
