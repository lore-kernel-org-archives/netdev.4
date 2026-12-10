Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902371;
	b=oap069YuVZaJ5qJx/3dcvu0TyoR2OouA6amnivVG8Lnuh8Wd3y6N0+eCy4Knuuz+mIPA
	 A/TjcH/OHVEjxq5zCy41c5YF8yRTGSqt9rWrC4leUqepcGrlEPUST5z7Ia+Nv1QXomyyC
	 SiNnfdlj/dRrBr5ADM0q9Dnxv7BWTFzhNyZbTZLF6dT/t+AZ8KXUn/Nm0IMuvSXatbHQI
	 uX+LQmFZyrAfsIiH7mBFnMB7+Ik8FZIVXQtikLaoBzumY2KPs4Z2oS2jBYuneofcgtEYd
	 2Zf8d8PCOgTCHAfuRVuGK4StDOE5wZwgJ9YLcxq9OA17ZpgyAb4y8CmncP1ZezvyVAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902371;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Oufvx+hNAVjQmR1Bnnl7vVi+EDHjPLOIyveX48zPJRM=;
	b=x6A3/vXsoFhPg9lEnJUPnbOdqi+ZJiRPEKkFyq1nyVLFFrK5Pvobl6LF6rLh2o4OofJS
	 YzVW6NdcW6Xs7a3II2M0dU47N7Kt8gwMQyvW+/tpR9kzwLKjVEdgm8QJI3gOnsH0UGi2T
	 gGsYQ80ZSUzeNp7NpTNeQfb7Kw7tH5XBCG1CV8i7969t8cvIc4Vf4GA5uSc8OmHEyrClw
	 htJLT8VBxzvg+4l3ermCqJXjyk/0huZ0GPpShBRo70YO04GJOgCsAEpnw87MQt41GopiF
	 MMo+bDjTz23zxKYoKhPgTudhkIE0iclXKp/XCE6LKyZY3RRYvV2DQ0AE8Y5FKYeKUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hmrBwqg9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dLENaczX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3598606A323
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 11:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3598606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hmrBwqg9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dLENaczX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796902370;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Oufvx+hNAVjQmR1Bnnl7vVi+EDHjPLOIyveX48zPJRM=;
	b=hmrBwqg9L7MN3qaMFRJq0v+BauimtafbGSZkttdAo563MNHGKoGy/sVLPlwsYcaF+Y9tSo
	ODQfeIfbNWPPhs1sNhQUXCPC48jKp5PwETl5ivNHSvBvT47Nbi1tL7oERTX1JVVILskD8g
	0xHhd9pvJpYzsLd7SvqpIK65nPxVl6o=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-554-etEWnVwBMu-TiZCJ0xaBJQ-1; Thu, 10 Dec 2026 11:32:48 +0000
X-MC-Unique: etEWnVwBMu-TiZCJ0xaBJQ-1
X-Mimecast-MFC-AGG-ID: etEWnVwBMu-TiZCJ0xaBJQ_1796902367
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso320268f8f.2
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 03:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796902367; x=1797507167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oufvx+hNAVjQmR1Bnnl7vVi+EDHjPLOIyveX48zPJRM=;
        b=dLENaczXDgCmykK4a45YBtN3DgvNUuuPoZlmtC/tAQltwO+UqafLgJ3IxQGAJmYaC5
         uSb+dMXt05z3ScGqX/TdV+yz5vBKOBhFS4vGsP7zDCy2jt+mLSGG8QdK1zRTCGy7iU8F
         ydbuFes+9MqfbmL9GRXGcGunu9y1Fw+HBkRhXvUUL+HZSi5IuxUAIayF+JFz92pvhttH
         6cFSQK/+2OF7J/ugluA3srKQL99IQG/pZ8deCDntN7hs1dckNO86Wu1xwOWZzYBFGK9n
         okkK7gDOixH0xO/FWlwiKmkN+ECNYKciarEEw3AW5O3RruKJ7nNzrOREixFzRp1iuX31
         HQhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902367; x=1797507167;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oufvx+hNAVjQmR1Bnnl7vVi+EDHjPLOIyveX48zPJRM=;
        b=BxCgTvjjfJYk2WPQdbNBQQWngNyKicktq+807eJA7WD1+YB47r22QLs1OfXp6bEXFV
         Iqk2YdApDH5Ogv9hjRAphlvpX/u/oOlorEtMR+vjyS5VPaL5Da4vIisU97y+7MJ+AkwA
         XZ/gCg+3k68ZgiobXr127wVcm9Tr9rB7A6xQAMcg82/SjDVQTiHjbBZq0pO/tof+VlTS
         z2jO8JwW6ugwZZeyMRyouVX4oAIwVP72qe33T0xHpcpFjddo+cr8vrIY4zw/Fc46S7q1
         JG16CDdSjNbnvmvZ01iWnYXK1/izODNIlgJZLE/4qxFYSs2SHBQN2dTJsEY+dcOw7ojs
         bREw==
X-Forwarded-Encrypted: i=1; AL+hErGj6wDiNv/6GK1sXAebuUJKRhmhfYjNKouCY73jxw9hW6x3OdDKRPvFlqfHPq2MM/iiMS3l8cA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ayu8fv0QwqiXn3iYPiUMS6YnlwpvnUjSD+XMn5+/DUlQfgN7T
	DUPNB0/8+GzARL/6kIGASOal+a+rjAzJyBvrmlBH+2P8ddGLMxBfbl+TGYrlmkAe3zC6Zg/QCWl
	StY54cipPd9k/wnCgCCzwVc059F/o5JHmR9oJML0s5NtBcBirSGZMmihj1pLqbQh6NQ==
X-Gm-Gg: AZFdTZd1xfnSTbk/H+pKaYF+VpF+RCF1yXw7m2zzAPbgXKPP1FN/L4qcCMlZVgMGuRy
	nvZwZecyGwqwuqnq2ClDILe7ptvbLZ+CNczVT3MWkhJLJX/qDO+JyJB9cwAaUo4Y8oXBWLzbgKw
	JfAe/OPi2GClySkdjiRnJs7qcPrXFo3F8CC7nhIe086Ke0OYA0/emiBDyCHKy+XOT4XWQd4cD81
	WUaj+xlWfHX2EBCK7HuPoha0uQic6+w1Gk3tSIx/MLpXj1An/hX/3iGCsxbHOJCLL8GEzMnkShj
	8GEomhngrJGOadO7eKX6gFjcHOyj1Vq6/vpVdujL8/yyl4MzNdqD5TUcKOPg0kTJ9fZpUaoFS0i
	72qOx6nYOBo3lNlKZg9AxAmv2casI7AVYH0HVjMZgP3jHb9PCow/EssrHKB8HIXYhn0AdkXYSMC
	xWxyB4s89abuL1lems40HSL+v9tn/X0srehju8ny7uFWlc
X-Received: by 2002:a05:600d:8:b0:4bc:1bdd:f603 with SMTP id 5b1f17b1804b1-4bc1bddf790mr25076665e9.11.1796902366930;
        Thu, 10 Dec 2026 03:32:46 -0800 (PST)
X-Received: by 2002:a05:600d:8:b0:4bc:1bdd:f603 with SMTP id 5b1f17b1804b1-4bc1bddf790mr25076315e9.11.1796902366487;
        Thu, 10 Dec 2026 03:32:46 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0a96bsm44099445e9.5.2026.12.10.03.32.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:32:45 -0800 (PST)
Message-ID: <bde750ac-a8cf-452f-9b20-7c918b3f6b90@redhat.com>
Date: Thu, 10 Dec 2026 12:32:44 +0100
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
Subject: Re: [GIT PULL] bluetooth 2026-12-07
From: Paolo Abeni <pabeni@redhat.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261207195347.2245531-1-luiz.dentz@gmail.com>
 <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com>
 <CABBYNZKGqrkua8r-xogACNNGCMPpa4OUzNLxt-YjiARnt5VQhw@mail.gmail.com>
 <bd017487-bc0c-4dba-a3ff-0742c05a304e@redhat.com>
Content-Language: en-US
In-Reply-To: <bd017487-bc0c-4dba-a3ff-0742c05a304e@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/9/26 08:51, Paolo Abeni wrote:
> On 12/8/26 16:20, Luiz Augusto von Dentz wrote:
>> On Tue, Dec 8, 2026 at 3:33 AM Paolo Abeni <pabeni@redhat.com> wrote:
>>> Also this is quite large for rc7, is there anything that could be
>>> postponed to net-next? i.e. lowpan issues present from day 1 and
>>> triggered at device removal time could be candidates for that.
>>
>> Yeah, well I included every patch with a Fixes tag. We could drop some
>> or skip them and include them in the net-next branch, which I should
>> be sending next.
> 
> I think it would be helpful it you could. If you can do that soon we
> should still be able to hit tomorrow net PR.

I see you moved some fixes into:

https://lore.kernel.org/netdev/20261207195347.2245531-1-luiz.dentz@gmail.com/

I guess a new iteration of this one is needed, right?

Thanks,

Paolo



