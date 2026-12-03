Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285761;
	b=n6n12SP1MBnen9bpC+VBlD96tWNPsQ+su2uzgRgTelV3tn2BCiOo2QMmF2WWpF67vP+R
	 YOzhDS+Hn87sMW9/n9c9UGgay6BzAQ05uWhh7fcJlLRI+ntBt7UtfJIQdP7A7X6DzvWop
	 tABx1dkWNaE2h2e/2GM5So5ui0erQsZmXpmXGFFyKOaJsquLzSRHRtayKSPSDDtiOdga0
	 2Yam3PqIOGOmf98yLEY34Ku4Uy+vPIg7bap2QQSYHFgaCPC291Q99CGDcnxA3DqUntX2k
	 DxCy5KG65tCVyPWps5Mg+VCorV1+NGc7xxHv3gn1UpHmWLazZyunjemzy7iFQKfQTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285761;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=znC4i3j8TCQijyoP7Mxq36Ym9jP6yeY2cWq5pfSpftg=;
	b=A07HRVGRgo6NbuK5vlBjCsLWRfKfk8m7zLDF5evZl4hJjRpOQZsb5WzgnSopvZxcZ/uo
	 pFqGhV5/MoMyr2QVmS9LdG3KDdhN5KhlUb2JP6GtvUuZCxPFV2eieJOBkQ+cS3cT+PXkp
	 3u6HFoGm4tLPnDWQ0JRC+AL3IN1d4Ln49b3VgRtOVQhICkVc1w1lQRo5KqrdA4SCfH8yd
	 5Gy1ygw+8/bwRSDzmCsCDJLqFhZCvhQs5kK8b5ro/r/s9d0r7tVUmnYW+dzw07aE1lm5m
	 QUvElh+ma4vDIpeeSqPsoo2NISjFizNWtRJFK0MHtlWJa0A/yTYYjokDVy3tQTdbCdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AwHud9FI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RXmidHRJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011F6606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 08:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 011F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AwHud9FI;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RXmidHRJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796285759;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=znC4i3j8TCQijyoP7Mxq36Ym9jP6yeY2cWq5pfSpftg=;
	b=AwHud9FI11tdYZOqZckFidm+ywEv2bvXXy0MkcuzreLqNz0O5JZvHwpnQ6KPytePYQIHD9
	58W1xYDD5dVAz6AI1OH/prcTvQnixerBurl1AUpS9QCWgYu4kSgV8m452ggr7YeTnq9lAR
	O7KogPUGSPDgxO1IOztw957VgdUaUMg=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-546--pDjp3RXNzWW-B8UBTJ7nw-1; Thu, 3 Dec 2026 08:15:52 +0000
X-MC-Unique: -pDjp3RXNzWW-B8UBTJ7nw-1
X-Mimecast-MFC-AGG-ID: -pDjp3RXNzWW-B8UBTJ7nw_1796285751
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a1f03f2e8aso124506855e9.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 00:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796285751; x=1796890551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=znC4i3j8TCQijyoP7Mxq36Ym9jP6yeY2cWq5pfSpftg=;
        b=RXmidHRJkmt6ZrowJUtO6baeULvW8UD4QH55zOmBRz7GBpgSnERPlF7noDHzLcrxUu
         3aTLQ97knefcdC+h4KJwKTCKbA5c9FBIZ5pihmiqA7+S0KYyQql8YCragdrgKt5J8FPZ
         364eNcmJ9z5rUrFMWWf5kTzm/xDKCcBjJ86kH8qYL8oiyJfYEH0KMx/LG4uW2cd3+vWP
         DtBGEoYKUBONlLJoho2eNxjCus5BamSw4ufDrjNSqlZmuX96XBCz5xSgK8t2mcaNuvnC
         VXO+06yxpDttX5g963iHIDShcCag3Y6r6rgUQi8JsFhKQmxGzxaOH19Xev19v0r5Tu8n
         lV6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285751; x=1796890551;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=znC4i3j8TCQijyoP7Mxq36Ym9jP6yeY2cWq5pfSpftg=;
        b=kTHVf8mEaz1MCP33MD9Y7Jl2woLafXL2IBUnNeNlD4oT6J5C0jeTG0sNqg2ZZDkjLJ
         4Esm4UsWKV2Bp+9WroiJsh9PKwL6I6GojOdif0ad6zZ/zXrPfWbazO2THF3Tbcr9Uh6Z
         t2JD5qGGBIckP9SmpcOLcmL0AvUTxb4DG3lA6CWj2gfklb8kcWKwCWU0zsKvZFLmt4rd
         PBf1A4czcDlCHkoR3m/IxFjd6K41WAPXzCxrbTgr9pCcvYnWRRDqRNgPXdtvMOF0EEFq
         iziRHNzkL4QCA0uY6ZWeEbbFobagW8dejnJ1Vxaz5llgkicS9gkJMwMP53vZxQ0yVvo+
         vGcg==
X-Forwarded-Encrypted: i=1; AL+hErEzMyYOWB7vLRphVsx4QZv7Ro+61Pz0wF6Bw+xTJbqjQ7zE4naYXSVcj5o60kewubSLlAFRFsQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5QGs5Xy72HJrYiuRxX6oN3JNFe/6IK39VijcwyQXQSl/vi2Aw
	dFLVLcLlwOp9zNDSCOrhGDlBFP35MVRush3hlvXnRFIZhiC+x8BZ/d09D5RIBRGyJTKSJ8GbWbe
	iPLJKn7mNpdVaaHRKRBTzK6zRgQt7COzGNj6vHzzMuIjM5uewOxFc0Tm0eQ==
X-Gm-Gg: AZFdTZdcojXZWaANQiyUFKrV51Db/VcwrcfX3sCIJg/Xq12WpG8vhronnrVt9645DsK
	cyv2ECJ5PG1N0cNAKi/wjL4xegkRWB2BpdMR1zqXEJFfchR5oshvMp1UBt5D8JravVKqwAfYos8
	AER+hcSrxPX9Nxd1T16EHtjAm6Puhg1NFv8shmk/qZpepdudqdn8e7Rauzw5VJmIXFOgfAyAXxz
	45vt6kDwLL3MIKT3ZlmTzSKP/sf1PXJmIYX+80V5Wgofs4oDilShmziAGGVMPwhVy+rKBNQeMxd
	Ue/8iANqNV3u1g8da39Un1qs5egXakagaEzPUkRH8qGxv74UvtaqL0gHYTaFCSKrMgXiw1ODuBq
	QWJU9LHrh9kSe9OJvHBwFIZJrCRPQIqVW58dt5rpPRht3dX1cxMwYFuljKMm7yVXdWYn2dYJhZU
	cFylb4IQSulRjBAvkXSnA2MgvAQi7rKIaXTXaNPFJhT0k=
X-Received: by 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id 5b1f17b1804b1-4bb8880ca3cmr1022025505e9.15.1796285751549;
        Thu, 03 Dec 2026 00:15:51 -0800 (PST)
X-Received: by 2002:a05:600c:3b94:b0:4bb:6f41:39be with SMTP id 5b1f17b1804b1-4bb8880ca3cmr1022025015e9.15.1796285751136;
        Thu, 03 Dec 2026 00:15:51 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm81835385e9.11.2026.12.03.00.15.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:15:50 -0800 (PST)
Message-ID: <11661dad-1b08-42b9-b71c-ed9eced0c471@redhat.com>
Date: Thu, 3 Dec 2026 09:15:48 +0100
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
Subject: Re: [PATCH net-next V2 0/5] net/mlx5: LAG over VFs/SFs (virtual LAG)
To: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org
Cc: Akiva Goldberger <agoldberger@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
 Moshe Shemesh <moshe@nvidia.com>, Or Har-Toov <ohartoov@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Shay Drory <shayd@nvidia.com>
References: <20261120075959.2533702-1-tariqt@nvidia.com>
 <f104b1d4-16b1-442f-87cd-140a895eb2a4@nvidia.com>
 <9ac4726c-ddac-4edf-b2d7-78b300816c1a@nvidia.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <9ac4726c-ddac-4edf-b2d7-78b300816c1a@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 20:50, Tariq Toukan wrote:
> On 30/11/2026 11:14, Tariq Toukan wrote:
>> On 20/11/2026 9:59, Tariq Toukan wrote:
>>> This is V2 of the top patches submitted previously here [1].
>>>
>>
>> Hi,
>>
>> This mlx5 series (and a few others...) are still marked New and wasn't reviewed for 10 days. It also doesn't appear in Suie anymore.
>>
>> Please let me know if anything needs to be done from our side.
>>
>> Thanks!
>>
> Kind reminder.
> It got reviewed a few days ago.
> 
> I think tracking of this was lost for some reason.

Thanks for the head-up. Yes, that series and possibly others fell out
of PW/suie due to time limit in both queues before we where able to
process them. Unfortunately we are under the water - more than usual.

Please don't repost right now. I'll try to process the series later
today.

Thanks,

Paolo
