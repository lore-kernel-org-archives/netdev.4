Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144152;
	b=NSFkKqGs9yb2jBuOlKYP/2o7SDMtqe9uFMg7FdRwSwjEqbOw3VGIlE7LE3Tzpowgkees
	 PCZLh+eCU3ZxV0EWgrL8uRxffPEfLttbXp/JCdOYPxj1p3O3uKJPDPPxydu0q96EAZbo6
	 cYAYv08efjexjUoedfQEIZrDHD0H2e8PFKS0a3Hhq58v6uGKcCmVCbwD2c7YOlgsPaDph
	 35sC+7LpOSdDBxwP7U4F9TUNq2pDDsmoucaNi8C14mi9stdY/IOJgkZmOf8iX+iJ57o7o
	 VniM6T/tw3itEGLIkq0rg1bPP36QdEp9FTMk9mi+0+Eues/BbMYTDLlQrYQNmGc+wlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cECL67p0QtwG/l2Wn2ke/cyfm2zfORZtrSZAK+EiP1k=;
	b=FGRFhoR0Uc7iN494U15fliWp5JkWHpu+er4e8l4X0R+4dffZGP0VgAmSwcAN7x+UiT+n
	 DGw4pazVK1SyIKpSGKS+Eug0xyqo42t7ScTahfKapfYou39dKybqf7Kpwo8pvb7CEh1RJ
	 c6KsNcxNnEylOfMH3BetzkAPmAj4zBYBhYYTEB7u4Q/rHQL4xrGhcokUgobfAftl5ygA1
	 EYMXca9weVc6D0qrbJB23jYGBeuLj7joz6vCUrYf34J9Dtf0XW7JdvLMhhtOGNEDq981d
	 Dj9UNSBIJ4zV8D50eCAIrIuVR+TAQY1ah0vrSNu6uRnxUcR3LETYh3fF1TqvDqhwG/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=c8zMPvro;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622C7606A324
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 20:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622C7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=c8zMPvro
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so3613736eec.1
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798144150; x=1798748950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cECL67p0QtwG/l2Wn2ke/cyfm2zfORZtrSZAK+EiP1k=;
        b=c8zMPvroLorOPQAGoqhoOMBByOAjQaY6CYSqX/T+qMcdZTfe193TjUqWFDppTD6hcL
         6JVSouu4uXJiZZEmLeQdVK17VzR/2ODKqtf99ymyjj6rw4pzcI7GwMGrZAwZTnaZ3+mf
         nPdX4vO93ZKRfP2X0mYQI7RftqYUEgZ5C3JRQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144150; x=1798748950;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cECL67p0QtwG/l2Wn2ke/cyfm2zfORZtrSZAK+EiP1k=;
        b=uDGRHaqcdmNnOrAvMWRUVd2A420PTEO1uXMdOPgaSWXLmNzO4gLA6pN+iAvReiuElU
         qth3wQ/UtthoSogdEoBZD1JCw77aMDBefL/hkUo+0uhtIOk3E/Of3ONybQeTTO6/A8W6
         nF6SFnwp8YEoHp6IpAinqxaN9f6pwELRwJtRzMPRkiyYo5PQnOpaHYcc6HMXfZ2kmtqX
         Kip1mWiOeURdGMQS/HO/06JX5ffgbp9K6pPRYdVRjQGWvLCCCeNYzg06akvnxUPZRNZs
         bqMZ6mf8HPn7W5hzGnfX/qljh/QGYQUl3j+ocpK5Pd62s4Bys3FjYxIDmmXXZCEGLoAP
         R6oA==
X-Forwarded-Encrypted: i=1; AL+hErFbTzWOXGX8ePmMQ4QoLXC9zoa92qGDR8QTHQ+Cb/ElXknI6vjYz6cj07ReI+i8Dy8gyYbWj3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz+9RHOVaLmnQKNADsafzZOFC/GNa0YgFDMs3TH/lNuP9HuCfM
	bN+SDOqadeiWsXGijCMuvUZ0fvRkUC24u8eNR7Myiconh7JPNWvFS5BmQKjeK7Fx+Q==
X-Gm-Gg: AZFdTZfy3lZpvDIbPl0SH03kk9GesKEBV8S+MeS7iHleO/vL5Dwrh++05SMdKDS9k26
	gv/fnXnsKQRpne5JIpNFFkVeNE23rLSu+DN8kszEelfKdvJnHRuBdfXMtKU9TNLIr1ULZn2j/Us
	412ZoxKCAwFYQay1K/ZlqddExePC+dSHuE5IfOZ79NlR740+wuQUB/Z9/kqOxnHDdshnhVmBU7R
	i/hvJA3znHVJ+jJBXhqNFPDcvfYB8JEWtbHl6iaer/Gzmi1nc2E3EZbu/LNXAuYmYBwavB5Tteg
	FVGJMMyG2cdIheOILMXSp9F70EMaPLhPZJbDUUEcLRkOfBe04fj/x0dqrWdE+jrn2WEKrEJfzkJ
	bfsbgoXde98hJQVN/a1AalKpW8OMCgIAHUB3ReeQRmfFNrqH2kkS2VEOQBoadrwARdzgI+6fTvE
	EeNd+yZgDQw0Pak0PZdsIlID1P8SYDoFWFdBJaO8sRW0we7OJX+GhyC7NnFcew8Nrt1MoQVg1fJ
	R32Nq6HFTrXMTZH2NT3EYQCjehWKhMtxV88Dd4iRYQ3C1wd9Klw43eN5M/icOY9m/BmjJr6YRQD
	AqhAjNxkMhMq+6LrIa1DZf4O9GrqAHMI7B1jq3IQft4WfwU4G4v/5bjm1KMp
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr15235520eec.11.1798144150248;
        Thu, 24 Dec 2026 12:29:10 -0800 (PST)
Received: from ?IPV6:2804:14d:5c54:4d67::1c9d? ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm15852785eec.8.2026.12.24.12.29.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 12:29:09 -0800 (PST)
Message-ID: <e610619f-3a35-4cdf-b18e-3ecb1195386a@mojatatu.com>
Date: Thu, 24 Dec 2026 17:29:04 -0300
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
Subject: Re: [PATCH net] net/sched: pie, fq_pie: stop the timer before the
 final reset
To: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Mythili Prabhu <mysuryan@cisco.com>, Vijay Subramanian <vijaynsu@cisco.com>,
 Leslie Monis <lesliemonis@gmail.com>,
 "Mohit P. Tahiliani" <tahiliani@nitk.edu.in>,
 "V. Saicharan" <vsaicharan1998@gmail.com>,
 Mohit Bhasi <mohitbhasi1998@gmail.com>
Cc: syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com,
 netdev@vger.kernel.org
References: <20261224181829.1824527-1-omermetekaya0@gmail.com>
Content-Language: en-US
From: Victor Nogueira <victor@mojatatu.com>
In-Reply-To: <20261224181829.1824527-1-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 24/12/2026 15:18, Ãmer Mete Kaya wrote:
> __qdisc_destroy() calls ->reset() without the root lock, while the
> adaptation timer is only stopped later in ->destroy(). The timer can run
> during the reset and, for example, divide by avg_dq_rate while it is being
> cleared.
> 
> Shut the timer down first when the last reference is gone.
> 
> Fixes: d4b36210c2e6 ("net: pkt_sched: PIE AQM scheme")
> Fixes: ec97ecf1ebe4 ("net: sched: add Flow Queue PIE packet scheduler")
> Reported-by: syzbot+35aa3f316d1a1d6b905e@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=35aa3f316d1a1d6b905e
> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
> ---
>   net/sched/sch_fq_pie.c | 3 +++
>   net/sched/sch_pie.c    | 3 +++
>   2 files changed, 6 insertions(+)

Can you break this into 2 patches (one per qdisc)?
That way each one has the appropriate Fixes tag.

cheers,
Victor
