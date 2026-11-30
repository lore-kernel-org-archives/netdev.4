Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025314;
	b=Bwr9KtruVHdQw51zPCJ6V5NCGosf8ZP9hyJsE0lWERu8tzUyvBGi5SQOsXjdrFXzUSkw
	 bovplM/3ytiJiyr070j2vgGmNPd2oQDwmlRlimf5mezF1I2BGRVk8cDw1Xd5sN8Is1kk1
	 oorwImHiQgt3tKOp6xbmgC3gmx/Al21Pftoze4mRqRLg7gM8inG0yLEPJ6npB1ZWKmZ9f
	 XQ/DGtBJJEqHWogzY5lGxdwYNna5Pao4o4RCLoJF8W0CZXZcW6ScMsEOCEdFvoqpiwXsI
	 DItfmtfNiUbMsny4NUH6YoCiNkKme1B2KuIfYcnVZrBbk2a02dA1JkFRxJ/s19zoSjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OfI17SllQacIVJYxV+j7ZwXMZsC16PRyEwpCQgFlGSg=;
	b=r0jB65kM1nwFGvrhhepJLeEuQ+WPFKEreFAD42ZzJOAv1l1n293k7pLETSAd25DBStKU
	 9B+tngTcyZWVshOZv4VKWolKKEtgmf1GFJ17ZNxY5BEhUpSMMK1+2PwL/cWUNKA5vKgig
	 0e9WxNZ2rFEn12lIUZNTY2ksBjdamquUtVbKXOGOrzq/pboKPMtK+Pt96YjH7M8JUULWA
	 S75bYTCPz+ojpGQNaAY8y23pqcddn4xhCIH2dosAgdmsD8JmIOWRf2TcPQmuDx30qOcXD
	 bp9ZWDomxd3XvMUJXiKTkU5p7ZAyixuFGCebfi4LuDlGCzsZ/q/4f1O5XB8/7BGuIGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sigma-star.at;
	spf=pass smtp.mailfrom=sigma-star.at;
	dkim=pass header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=G0Mxn2EA;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9FD606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 07:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A9FD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sigma-star.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=G0Mxn2EA
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so103991265e9.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sigma-star.at; s=google; t=1796025312; x=1796630112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OfI17SllQacIVJYxV+j7ZwXMZsC16PRyEwpCQgFlGSg=;
        b=G0Mxn2EAKUCwMcYRXeh/eWMixdSFkFzP5fo+SMNJvf0IROgCqR9owcbU6XZdinn5uE
         DYO7lqjv6nCzZR/L5dlNFfki4ovhYb7XiU3Y3cYIDpA5PqfFHp6454QfCySrrtXS0QPX
         Up9WfWBfi0hR5RdiWmP1wq5BC0VutLWBcvEEps7sYguZyjCYsttoHuArpY1U5PMfyDtI
         yIdm3BEf1GjUZ59aTTALvXm6kGc6wTE+J9sivur6ytNDil/ib8OD9MWY811xnpAM59V3
         6D33JFZtBfALWMMo61nkYDOt1J8FjrabOgUpm2EaHkRYhNutqcGjoS3PoS4UWr4SHboe
         dS8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025312; x=1796630112;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OfI17SllQacIVJYxV+j7ZwXMZsC16PRyEwpCQgFlGSg=;
        b=ir/jinZt9pQkh1hqMabTMk5tVvc8FY+tQb94MqrJZKfApU6voHZKaAjr/wSyV1hKxy
         hVGBdveaDCqDbwkJZGV3vebRUjFQUjLD1hKgl8HD59BXQEzBBJH8SBG9NpX+kk5K833M
         w8vmK7S+7d41qgsaruQebDsiG6D8Hhr69Elq4Eh/97E0ZwuhFj/VHrqSmPkYvZ7nxNIr
         MnEKmsKlBvqPlgYTw3obPFzPBI1ckR3fOEIC2GfogpOubULaudkoXW5uZtphmetiGCWq
         L9YKc3J0JaHIRgecXin6dcTyP2tvafM6QXTsWiyxUjtvbrrmvXMqKbBZaAsqYYwiO46b
         +WGg==
X-Forwarded-Encrypted: i=1; AL+hErFGVDQqrQgHRI8nv/xdR/2vvSc7kXk4cqE5LYG951JaJlllq7+jj7e2KIwTSR8AHKAkzFS+CT0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mCpGFZrAZvQAnbapu58KQs7sHA6F9H0p0NDbuBUlcpu6O81Le
	Ucp2YdY42IJwaRfK8r9IyLP+E77g5o//FiutMCL0gc2RNtL41W9NTx7ofVu29jG/BK8=
X-Gm-Gg: AZFdTZdioXuZqoQuZywU/FMDkQc/r92y0pBpXwCb2f/Rflmnug1EavAKkcJtvdGkve1
	ZI2jXletcZw1PXtlPyoc2zAvLP+VYQbDuvVmNt85yBitEW2FWW1ZH2JmfDsqy+CpRVreKmJDPCK
	7cDtZe6GkgFrUnu5439zDP0RtFIlcBI0USAWVwGWGtN/ZUWIcrZVTKkTRztiAL+rDS55jbnVWOI
	ZYzDKNMmdwg1QYcVq3bgv/neLcd6LNLU0+N+CYGPuPTo3njkqX8RxbTRaU3QEco/9bxHvSxtt+s
	82CT+RUboUUC1DirSqOjlrwqTF02cCW5N+kngVlIHohRzX0sWLA5vugH6iPeYptPu0snMP0As3U
	QlUGEb0tb+TRVAkqf9OVqOXLVljB47eVc5/mptpM9MOTLBhBPgz312JeAcjTxMJ+1DCDqhKf8WN
	dGsK8vXepZvYmSTteC0GDblHzfnCMlkXSzipdrNlu6j3dgNv/2kMIXFnw0/IJ+D77Om6hba+RxB
	2cPs1ASmhBCuCFn1eRT0BLcYJmeU+G9/CWFYj/PUkGs4ZRQjs7b3llk7fbAlxU8dy63ScpfKvq4
	GL5jFv2W/ozN3F+MN7mz6xCzbuhs/1gXu/CmesNraZfXOM+z8Fo=
X-Received: by 2002:a05:600c:4e16:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bb88810991mr691485695e9.21.1796025312485;
        Sun, 29 Nov 2026 23:55:12 -0800 (PST)
Received: from [10.115.255.165] ([82.150.214.1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4abbd84e661sm58763585f8f.18.2026.11.29.23.55.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:55:12 -0800 (PST)
Message-ID: <f2916171-019f-4e9d-87d0-52c76f788fff@sigma-star.at>
Date: Mon, 30 Nov 2026 08:55:11 +0100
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
Subject: Re: [PATCH] net: ravb: Honor the promsicuous mode state on device
 re-init
To: netdev-bot+sinfo@kernel.org
Cc: paul@pbarker.dev, niklas.soderlund@ragnatech.se, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
 upstream+netdev@sigma-star.at
References: <20261130072856.16909-1-david.oberhollenzer@sigma-star.at>
 <179602400313.3305.8034427961133358606@kernel.org>
Content-Language: en-US
From: David Oberhollenzer <david.oberhollenzer@sigma-star.at>
In-Reply-To: <179602400313.3305.8034427961133358606@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 8:33 AM, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 

The issue was hit during development of a new revision of an existing,
production device, where an older SoC has been replaced.

Bridging between interfaces worked on the old revision. On the new
revision, multi-/broadcast frames are forwarded, but unicast frames
addressed to the device on the respective other side are dropped.
The silently disabled promiscuous mode was considered to be the root
cause, the issue no longer appears with this fix applied.

>   - What hardware the change was tested on. For driver fixes please
>     mention the device (and if relevant firmware version) used for
>     testing, or say that the change was not tested on real hardware.
> 

This was tested on a proprietary board with a Renesas R9A07G044L2 SoC.

Greetings,

David

