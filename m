Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729354;
	b=YsTXuEKXES1WtkydMFjWnmVFQEw4BxDgPv+soiY3GV3z/PgIhnqoeCZdeg1SqMIr6iej
	 WaEuiP7Xwf4olDeDAHnAOQll06HuQ7mQZnrq0XNuwMCLylQgnLkHSz70Y7ioKxSLNmuLt
	 eY5cNz+oyzUXCxidWb6zfH5f1IPgWeh2+zRHkAoV4VgccEYGDIowDqURpkUymUBJdL5iG
	 KPm7VaktmjSw2dZ8C6z9wwljcS3digOUKEueb0NJ5vYfcEx8l4H7MA6qI5qk5dTRLtZ22
	 ApdR2F6TNs1T3r2ObcLC5JB+iOoHXL4E8KfE4nNIDi1voqv7CYqIZRyeLZcHTY2vjHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y1WFlALqahlBhXMZimiw5VKdasMpLin9yCptNageYfs=;
	b=UuBzahomR/EaW6Rp5Nu2hRhbGv5I7TrsD1Kv/OZTw8lACJAxWXrDFWZQABxrbCtNkNNG
	 1KYiihmki+WM6BVP3rJdvx0b2xBqgn43ugXA12mbWO/qBmUKPBV5DOH1LlnZmKKWu/HkD
	 igRwnX/FVE+21wGYro+34rZPIqPwFYo7thvov7fuUhsZbm0t7WXerIQE+ql+fmIHHKq8c
	 i5/eCddZc/ZgclJhfbEVubVIHVi2j3dtSl3r1w7DQtI0w/UlbH8Ct1u/1ac3dIYGhnyoC
	 kMkLS80IQfyatrdAHrsakR81I4fQ0IWNF6mGh970v0hVtc+N8vFzod7z0HZ5aQw3Q8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NMbPtdlQ;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10417606A332
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 01:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10417606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NMbPtdlQ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf1681so4137391c88.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 17:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797729353; x=1798334153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1WFlALqahlBhXMZimiw5VKdasMpLin9yCptNageYfs=;
        b=NMbPtdlQUIpzcYakU+FrxaeWivKQgJmECzYQnee+pcRr+4RigX+CYlEW/BNRmb+HAV
         j5Nie4cOecmp5YngROEDpqN087dW2nKh0G8j1Iaas4rFXd6vC3fVhbNrtpb9JhSuyekQ
         3GA24RxnoKkzObSRDPpgihtVhbJMtQMORoCpdSsUsvIDh8lEjmTH+J0ISm2MCOqOLamw
         2NK0P77ta2clGta8eUk9e68aaGOnOHye5eSZGUaz+l9z8w5JqdJRTDlhQ+Z2j3t7BVzf
         HfNwEJfrEQ6pe9kPS1AZsYLiMENW0YssaPefucwnPXCj7hfeEGux8aC085ET+cr/w0cc
         HGeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729353; x=1798334153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y1WFlALqahlBhXMZimiw5VKdasMpLin9yCptNageYfs=;
        b=Iw2W3b+v923iLAPeUGBNMn53EYsS/0M3PdrGH+4DKcfJazuNv+yNCMX1vyl0wHZxwY
         1hNABdyfL5HGCQK9WuJJhzsSyc36o0P64xrJ6Mhguh0MLutC7Bv1hUxfKvHYLBNC4nnc
         Uz6TdH5PnHVEKtYN2MWLTru/BxJFGWDBU9JIbpBLSjbJhEfs0YcNnbb2sEb5jCbuR7QO
         NMbgQ9N4UYKLHqoCJek7mAuFCVA3QT4XEWqzvJsUv1Tf07hjq+zpsnPUgQPRA7bWOQiK
         GKWM0FXTpX8PwlRMT1BA1m7LgC/UA4OUzjwEWQX+9ioIBtkAtK0im82NDUOKUfudQWoD
         OHmw==
X-Forwarded-Encrypted: i=1; AL+hErGlwAKaKxWY9bb21GfwrTvuOn02KxOeWgBqne85l/nPZMSRUqBDS9Jjxt2YnjOG+ghBLnTUZLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyg2BJ/vV2P+nSFSp578nKV80gtzJb9mP67CNWQ1OyC9NuaqW1
	40yDcsjbgioYhohg/ZsXDDTkNnUg5HxNhwPZK/nXQ0lvsUXalrz8HIYVu1Xlb+LxfDxlJiFdBMQ
	AtQnsIp8=
X-Gm-Gg: AZFdTZfG9017xEbRbiNih+A2W87IqQxzXa8UKZAM1DXxcGnc16J5WO+CS3Ohs2mit3n
	xzWmSRo214SvrI2yXDQ10gg94QqhVkAVuxyT7YGS/bilquWZEEl74rt/7iDVwzkDAZhGgBLGI4E
	xZ5layIHx+6XKbhGzD9IXboqzx0jm2Y4qJcpEm5xcr0zZWviceX5fPPiH/SL2+i9PStosIS9vmv
	oAsk0JY7qMzTbCdctcOBA59mqo7S51OmblrNBGxss16rmz3eGDulwpkEdDCP0tCMBDEV428e4WX
	j7Fu/MZ9YBkf/9mteuLRmv+BDWp10itPuCPh7AhcvIcU1Zv34lvjN3Sl7mfwnlQsnwJ3Mh9oX5v
	CrvAJQLc9jj0F2DWAinZq/d1guVil9ZhQpVpR95adtiLCpiZObwKSqji/WgHJQFCmIIL8bTwZIY
	t5s64dmBVdfpGiC6VlKHTwRIQGwMaQN/5rDe3t/BdchJqpN7IWtfm2oxSfOrN6WbW9dlCAHzsGa
	lSBBTV4G4taqSeWZGp1t6wA9OvAgVfXrUsXvZCExeucy6ygFJWUus4KHIw3vF7MDJpBsa7sOoba
	rRyy5+7y3TVI1GISDAlcWXyJJD4TgJq6DziAmAyY89ymDKp2OFJKeejKu+RnHPCfCA6t8pgucFg
	xEsCUh8rVyIfLlWi33n+sISWkI+MP
X-Received: by 2002:a05:7023:e4e:20b0:1b6:2cac:2268 with SMTP id a92af1059eb24-1c14fa28efcmr3136764c88.19.1797729352960;
        Sat, 19 Dec 2026 17:15:52 -0800 (PST)
Received: from ?IPV6:2600:1700:5ae0:228d:e58:7bff:fe94:34ed? ([2600:1700:5ae0:228d:e58:7bff:fe94:34ed])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm10423208c88.6.2026.12.19.17.15.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 17:15:52 -0800 (PST)
Message-ID: <a74a875d-3467-4781-ae42-031d36a0114e@wkennington.com>
Date: Sat, 19 Dec 2026 17:15:51 -0800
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
Subject: Re: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and
 serialize reset paths
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-11-william@wkennington.com>
 <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
 <20261219070142.2228413-1-william@wkennington.com>
 <f9ddc8c7-5c8f-48b0-9575-4c72a0638a7a@lunn.ch>
Content-Language: en-US
From: "William A. Kennington III" <william@wkennington.com>
In-Reply-To: <f9ddc8c7-5c8f-48b0-9575-4c72a0638a7a@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/19/26 02:57, Andrew Lunn wrote:
> On Sat, Dec 19, 2026 at 07:01:42AM +0000, William A. Kennington III wrote:
>> On Fri, Dec 18, 2026 at 02:00:59PM +0100, Andrew Lunn wrote:
>>> I don't know this driver too well.
>>>
>>> Why are we in this mess in the first place? Is the driver structured
>>> wrongly? Rather than adding more locks, would it be better to fix the
>>> structure of the driver?
>> Yeah... this definitely is a mess and adding more locks is not helping.
>> Let me do a bigger fixup of this and send it in v2.
> We are about to enter the merge window. Maybe split off the patches
> which are not controversial, and submit them for merging. A big
> rewrite as you suggest is net-next material, so will need to wait for
> the next cycle.


Will do, let me see if I can fix the issues I had while making sashiko 
happy enough to get them landed in a smaller changeset. I'll send some 
larger work as an RFC to net-next now and then I can follow up with the 
final set when the window opens. Feel free to drop comments on those.


William

