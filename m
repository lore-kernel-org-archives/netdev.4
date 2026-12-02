Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213343;
	b=nXFPaLWkIdaeDHQA7c2oXQrDyLLnjyNjLHUh1A/qr/Uz3M0vedpscNUc2O0FDkA2qTYJ
	 KTxN2pas805Xqb3fTHHNIw2Uwnc5i7eDSQicRaQxZHI/qMprnAocZO3jH8DXdThRDGuon
	 xcaLp9xeGw4gRCAKNWTHvnh5ajrsnRLKi9FCSnVhwYyGLSoXxCRL59+ehkV1xhYV+sWxw
	 E2m5+xB4J1VNMlvj8sO0G5DED2R1vV8rPyRvW/7Hmp15B6AvP0H9slhoIWZov75Fd6kSy
	 I5d8BThVXmCOU+eZe6NJHuHWXDvacKPqns0jVmwG/1htg6Us4452CMJFHuXnrRRB/sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213343;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XaYs3Gmf7aIs5VRZoxSxqdCiruXzs7OG/wRPOqsrDak=;
	b=WzkN0lIKMPgAbKs4lN2VqYh4bqkRwyzHaTv1MGjb9ldCmMPnPgTWs5cZg9Q+M59zlgOV
	 jJDFVJgDL3mjhSN0l4fuDrS31sXYJz04FJMzOd0p2oACLvEuQ46qJ01QjeDMQntGOE/d1
	 EkS5SzuLVRLKuWQIE8L4jRoyYqrNPjA/f2W1kAWZqGvKfn0tq/KvdB0OjWjVRj9dCSXtD
	 szdbnnA1x9jZsWXGbiRWR9Ew71Y7g2MZj3dT23djHEJDtlIo3uAKLW0eU682q2kJSBXaI
	 0ujQR2NkiYsvjXd3Ojsin7eji5MYVIZAdj58v7bVCGOUY5b7Pgk48CMKufuiflLAoyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JOHGBfik;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="Et/y6ZGa";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454C7606A31A
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 12:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JOHGBfik;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Et/y6ZGa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796213343;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XaYs3Gmf7aIs5VRZoxSxqdCiruXzs7OG/wRPOqsrDak=;
	b=JOHGBfikdZBsNJW84dmSXFE/OPmgqCn4n3hook/jVNMBJ9gVlA7ti+lOtJCZ7iPGhKyCtF
	ZhinNEs5YiqgxiM1YOrO49/DFQBiHf/9u6UcgEop341Gd5mBJnZhZOHx46VQEwfBzH6HdE
	jDYfq4hD+bPjcMKD086NT275x2D2BV8=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-590-SZa2WX4JM8WnrmSMkitSxw-1; Wed, 2 Dec 2026 12:09:00 +0000
X-MC-Unique: SZa2WX4JM8WnrmSMkitSxw-1
X-Mimecast-MFC-AGG-ID: SZa2WX4JM8WnrmSMkitSxw_1796213339
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so81109575e9.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 04:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796213339; x=1796818139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XaYs3Gmf7aIs5VRZoxSxqdCiruXzs7OG/wRPOqsrDak=;
        b=Et/y6ZGaXbOtzy4ipFAOyukWwKOxFPSOs+zmgHJLGyDWNrxNQqMKZatIHHWe3N+fQV
         9ZapcBYLt0Hp2vRDeJkUB4WdpWHBFNFDAeZDPd24T27Ow9T9LKFRsgX/zcg0+0qHrcxl
         n3vVOnB8WInRJiH4EP+aXO3kPUarVCgVzRoMXbYIxkqqAMxqXyx4WAWH4lXyFAw227DE
         w9cTVT/ASb/cKY14KKlnpAqpHPObL8zvzrHN/uroDGxS/bB4o2tTbxZTrcnkEDnyRsB/
         iL6bV51w5Zg12FaTsH1bhkUZZXPzC7BicXS5kTYAmEJYgSypsjxaMdb3rVH/3DoPqdcI
         iL0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213339; x=1796818139;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XaYs3Gmf7aIs5VRZoxSxqdCiruXzs7OG/wRPOqsrDak=;
        b=pP9/bCwig1iyEnubcjRqSODZXUeZgmzS24QAFzfBs+i6rYSFjo03cGozDBTPfKidKv
         gU0MuGtCbj6Cywzd6CpwAVxym25pBBlIRdqszMGlon9aLxduZuLy9spAoOPcxkqNdfMl
         +/VKUvQ0j7SU7fcmKvmXDmsROm6t5EkdzH1eKyDcaTxrhZkZnDaOmLvepFa/gvyLIB4+
         XBxMqtGr+ltEQWSIMnxVp7730kfJk7mNq6+HNbxUVKYmOZ7DsUPEPvu/v3b2ykKIvNt3
         SvtwKeUdkPyan/ZQNlnq0mpPqW5rsGRQfylf87+qHRF+3vTkYf8sXog+rVxiyZAQEa0y
         Y8ng==
X-Gm-Message-State: APuU4Z/vsXjtryImInphZQn1+mkxF/1u6qoqW+4AYQrYiFLDJDkqCWlR
	2qqUR7uZvslxNjOeoJsJSnv/ZPf+Kp00dNjKwxrlEWtP4+ruLPACGPs722ySX9eMgaZrSZVK4X3
	QZ0WuM1+vpRPmRMqd9fX+HlKd8Y9vN/gSMGNAGFyo8wwzD4ay7ggEB/ipVQ==
X-Gm-Gg: AZFdTZdQLhtSrU7g8SbYfP8Z4uVjM9TltLm5yB4FA4YHwk9TbCnqjEAtHn4l1NJ/2qM
	yCxjglDu93sncvldVhgxWmYZrQspbnzVDGjUlxuUaYTSQcnB2vG6gWJhveqUuNMrRuSTxSPBx+U
	ITfVK+UtjmDOBv03nyhdjrcxeJnr1ncA/01KiRjNVw0GNm95bhkkwQg4rnfNQWnqyDhoSM7oxI6
	ru+xq3ShuGzLdFpv3mGso8SCKPthN4k6EDgw098OxyFgkTVweKfMQULGingwVUY7LqGl9urYx1n
	sOwZq2VyjX2AQ9ZtOxN1XkbLHjEubz5J6kw7Mu+lPlWntuJ52pa4UmDuQ6k6u+UuT9Ezst9E9G4
	GPJHrMyvjNqOwHvVKXdaVCE1UoV3eG4AIHGDsPBebBYgHs8KNOQR8+h0h4D+Dc7YkjHPgvy0jot
	lglCDJujEv/pLH7akNpJ3HIzsOdVTdyrbf3BsSSCxAcq4=
X-Received: by 2002:a05:600c:3484:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bb88812f16mr800313795e9.24.1796213338949;
        Wed, 02 Dec 2026 04:08:58 -0800 (PST)
X-Received: by 2002:a05:600c:3484:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bb88812f16mr800313315e9.24.1796213338547;
        Wed, 02 Dec 2026 04:08:58 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm906349925e9.0.2026.12.02.04.08.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:08:58 -0800 (PST)
Message-ID: <e1ce32fb-bb78-443f-ac4a-4947aad7b80e@redhat.com>
Date: Wed, 2 Dec 2026 13:08:55 +0100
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
Subject: Re: [net PATCH 2/3] fbnic: Do not report a FW coredump info error as
 a parse failure
To: Alexander Duyck <alexander.duyck@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, horms@kernel.org, kernel-team@meta.com, kuba@kernel.org
References: <179555667294.7867.14016739586914876839.stgit@ahduyck-xeon-server.home.arpa>
 <179577269832.3135.7443187068447815834@kernel.org>
 <CAKgT0UfBW_XL_8cBJ5txwmD5Hv4Ubs=-qwwyxKwKwWPzuT-5XQ@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CAKgT0UfBW_XL_8cBJ5txwmD5Hv4Ubs=-qwwyxKwKwWPzuT-5XQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/27/26 18:34, Alexander Duyck wrote:
> On Fri, Nov 27, 2026 at 1:45 AM <netdev-bot+sashiko@kernel.org> wrote:
>> Both handlers also have real malformed-message paths: -EINVAL for an
>> offset, length, bank or page mismatch, and -ENODATA for missing data. A
>> blanket return 0 would hide useful warnings in those cases.
>>
>> Could these handlers follow the fbnic_fw_parse_tsene_read_resp() pattern
>> the commit message mentions? That handler keeps the firmware error in a
>> separate err_resp that only goes into the completion, and still returns
>> local validation errors:
>>
>>          err_resp = fta_get_sint(results, FBNIC_FW_TSENE_ERROR);
>>          if (err_resp)
>>                  goto msg_err;
>>      ...
>> msg_err:
>>          cmpl_data->result = err_resp ? : err;
>>          complete(&cmpl_data->done);
>>          fbnic_fw_put_cmpl(cmpl_data);
>>
>>          return err;
>>
>>>
>>>   /**
> 
> This is similar but isn't exactly the same issue. The problem with the
> coredump_info_resp was that if there wasn't a coredump present it was
> also being treated as an error which is the bigger issue being fixed.
> 
> I agree that an error response should be treated as not a parsing
> error, but that would likely be a better candidate for net-next rather
> than net since this is a much less common error so the priority is
> much lower, and the fix itself is more complex since there are parsing
> errors that are handled after the error response handling.

Note that at this point of the cycle, as per Linus guidance, we need
to be (much) more strict with what lands into net; specifically
'broken from day 1' are now net-next candidates - unless very critical.

I'm applying this series to net-next.

/P

I think
