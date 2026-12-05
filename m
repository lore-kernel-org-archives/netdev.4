Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476138;
	b=z1ih5PjSqoQK3aR7LjBNIADTHVLznyaEi4M8xi+YzCTzmfKYV4XV/H4mI654MGeHBvwS
	 Bt4PI8E+D0Bwd8p3hX4BN5Oxg4dbJcs20Wz4YimU8D3tzYHJeFwAr1tudKl5VwWpbHhEQ
	 W9Wp0Mw/044SHXeueDbMQgqZ019rRhJ+MpVHXvwug43YVlnjdbJQUD9ID7syETS5hSpQy
	 /nQJgmGQW4MZIJ3sH09xvD5UpKUt6iCFcZBfAyCaDd09FJZ9H6PHN3VPpTzwWnR65So3E
	 yqAXU3sqhMsX9F62hYotW7IJFaEW++o4UXlACYtx1wGOIL4uMftOl6BpEVRBsyRxIow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=PSnEo61asGC0gw2RIFOL/sN8eHMFAsql5xdxI429F7w=;
	b=N6OVHn+yc2TV45LDjx8Gu33UhycmBPdS0k/OVQVV2hcKADBgwSp6RxhyOyYQjl8z8STk
	 bcGtVnZbtvgBP21w34odoqjgPmipRGlPX9NiXAXXn/yCkB6BFgpk57jB26urDcdz6jvNt
	 Ccf44i5qXU7LJehxT/BV5ew6YyN1HKrpiLX6DNOMxsntYssHSdhHKICgniYiFo1pFJS9C
	 QMa2BcbArplzhxJ8FUTnN5dk9ULA2fM2VkAcVfaDSlRaxbbHlHtC3HDQtHUlB/YZXCs0k
	 7q3uLS+Aos2OSjT/iPfUkd6SmJPMKbGQ1REQJuRh+E+Oiq3VHgVrkBRzVTtfWj+TgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygDFM1RR;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D7D606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 13:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D7D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ygDFM1RR
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso724399f8f.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 05:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796476137; x=1797080937; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PSnEo61asGC0gw2RIFOL/sN8eHMFAsql5xdxI429F7w=;
        b=ygDFM1RRZ/Cq83h1u78pNr1XDuOn8vHS3ogCyg5a92cqu86xNnVPfDH3v+QwSGScNV
         MpwFD5qX7j48F76Qj+RX/WGTLljpgbxz6n5LmnnFDFvQoxjcHkSVfCEQ756MG6jfraDb
         xNIUJEL6zs4EHEY1pVMjCLQkL90Grgac7L3Vb6e3SlfbbvLlGdXpnj+7K3RZ3UWeZJbY
         t4JjFvX2wRRBAFtQlgedMVBpe5kZsvVsCtmjB8gWbaR3VA30vh0riLLllCFU0kyf5ynH
         WsyFWb4vpQ34sm/iZGub7KajEYLGdvBzspRdMe4pprFXWnMzITJCzS/rRSgjFhJRH2q9
         GdRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476137; x=1797080937;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PSnEo61asGC0gw2RIFOL/sN8eHMFAsql5xdxI429F7w=;
        b=WuKpqX5u7Kr5qy8EcD4VuncHBn6HoOdI/0OXt4UKq4S8pJJn117Sfo4I/79OMW/JNT
         9VMwvenRYBm0aBGZsnHsUKv9fzMudESeUJFx1VowdCjb0sYmUZzlf3xlzJLAPY0jWhTr
         8SA0lvzTjRp1Id+KHcQKWhcMRHqqVPtWeWqG8ahwSgGz2HD0lJHMqC2IbWlLJ51dvUUp
         pVKlCwkNH80aPbpi5+qGAb4jlGquESHTmTB9cETTHwO2ex2VJ1EOn26CfWBPB5uVgHnu
         oETrGYtMBhNQxEm2FbCGDkFlTQx99HuIS28DyNvEapdKA8RfktC7OhuEa5Hmx5AGEW/2
         WX/w==
X-Forwarded-Encrypted: i=1; AL+hErGuLys1HDD0TEXYL/sfQVUfJZqtm6hC7Z/18d+NW7vS2pRJRyfR5vGWha/6fX8eNHJdbcs0Zms=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVhnr8OdfI0SAf8L17xyFiuAbhTKwC6BEa76DTxR/iCbea2UfI
	s3pA+wEk5YE7TVnNikvWh4wkpQ68r0BNdt5W6owo49c+Mlq3YgOF3Xl1
X-Gm-Gg: AZFdTZeV9n3rYX71udwVRs07yDqWqeJerAWrvTb+ERgaY/KyiPouJTp/QHyNjUbW1Ez
	G2yej+q88oqQw2KoZr6XUfzXMD+PhMW9CzpupgYAfw+UG8PpnVtUhLuMbrBWeZGjIBr5e98PSEK
	s6BWKcX8fGRTdLqxVvysqDJgNZhG5mo4oD4xNrL/edJ/wmseKMcNGabspN+hNNjBQNddGyorCYY
	Zwn1cNmNqnGPqdrz80S/UGeVb5r9Ff/M3j965jYymWCO4PzASSEpCWTLBL68f78LAbtShr2GShU
	UOETgtIVP4lI0JJMif3ESfVj4quhWs05KHT0KqUcGNhRBv8ATylSy7BSzvvp/BdCf5VWpPv1FoT
	9RKYuV/zUJOfh5uemx3N0fOGUMxR9PMaufgzt/7f8ejHlmiit92Uldad069Si8GUeaOMDkgMn9V
	sWyEJL2pz/hjbzpW7n7PtmvSJ43zsdnIKFkBBzzPbN08UUuxMZmiVu2MmGYr+XjPxP8w2K3cNgF
	k/e9uUD+QDZanUbW+D8kfWVTsbAatxv7E/czy0Pu6zKOX9KZPXEjdDxxV/ajsvi+5z47z7+PX3n
	Y8ZXff7YWsl77jpJAr47HDJz9UylHeQUa20=
X-Received: by 2002:a05:6000:24c9:b0:4bf:2f54:8389 with SMTP id ffacd0b85a97d-4d1e8dbcdf6mr11956927f8f.9.1796476136598;
        Sat, 05 Dec 2026 05:08:56 -0800 (PST)
Received: from smtpclient.apple ([45.128.223.51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d87sm10627355f8f.40.2026.12.05.05.08.51
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 05 Dec 2026 05:08:56 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v5 2/2] net/sched: cbs: use atomic64_t for idleslope
 and sendslope
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <axPz7kAf0hEBQa-v@ashevche-desk.local>
Date: Sat, 5 Dec 2026 21:08:39 +0800
Cc: vinicius.gomes@intel.com,
 jhs@mojatatu.com,
 xiyou.wangcong@gmail.com,
 jiri@resnulli.us,
 davem@davemloft.net,
 edumazet@google.com,
 kuba@kernel.org,
 pabeni@redhat.com,
 horms@kernel.org,
 victor@mojatatu.com,
 mhm.dawod@gmail.com,
 esalomatkina@ispras.ru,
 netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <B815AF4F-9212-46D2-914C-E5A3392EA7AF@gmail.com>
References: <20261205073304.86227-1-163wangjack@gmail.com>
 <20261205073304.86227-3-163wangjack@gmail.com>
 <axPz7kAf0hEBQa-v@ashevche-desk.local>
To: andriy.shevchenko@linux.intel.com
X-Mailer: Apple Mail (2.3864.600.51.1.1)


On Sat, 5 Dec 2026 13:22:22 +0200, Andy Shevchenko wrote:

> So, what's wrong with combining these two now?
> 
> 		credits = q->credits + timediff_to_credits(now - q->last, idleslope);
> 
> ...

Agree with that. 

> 
>> -	credits = credits_from_len(len, q->sendslope,
>> +	credits = credits_from_len(len, atomic64_read(&q->sendslope),
>> 				   atomic64_read(&q->port_rate));
> 
> And how does this help? Any value read by atomic APIs immediately becomes
> outdated (yes, by luck if not synchronised, it may keep the same value
> for a while).

This change is not meant for synchronization. The intent is to
prevent 64-bit load/store tearing on 32-bit architectures during
concurrent updates from cbs_change().

Thanks,
JW
