Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943533;
	b=IK6Om1ru4PFhosrajzl7Fus4YDYVGOdCgBNpoqYLpz80nincwy4GivHXqfQqrzAcFW7P
	 fJ+omXB6wzpRpuc+RyQHeXVhadvhKYGHnnupFM6dPLnemWWJ4/Gi1CuN/XfXrzeyhpdaY
	 vJ0LLnBXVVAPq+F3GHtehWolp+TymDhwawZ+iwobYTQi6ef5wsV4HHHjOG6iHlY8ocmyW
	 Jx5Z+5JvhlHL+7c7DKhc7+NWI6g3CR9kLh5EtrN4taisHhJMHcinBgQCPDDhmWEyjW0ZI
	 9uwVT5XgBU1foxbn8/ylmUWd1DASCHZ8ot24wffAPWXJtP9lrugH29sKSVe9DgNN4+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943533;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=i3eC4Vy8le6x+9ZbIJmyLRAqXQW5daDkqqKmqlJ+M/o=;
	b=ubNiN8Hck4GgaoF2oI2rWdBq/suSfULBJ4lxbvIK0/KznWeLTJzitlGFA2RcC9MepuF9
	 qZREaaKrYtQM9vF3LF36zHaZD3M90kUo5C2sF/ZlK9xSxcNJ3wUA5u/lc9PHH5H2sqZVL
	 8hT7d4tA++wzpXZGosAf0P+TY43p/NJVXfueuzEcDVxqa3ZgI0H+u5hmU8Or8kEuQpnmW
	 VDoCeLL7nlOye6iHVBqSk+xLYOGv/DqJbApv+zYUHf46vNuXpx98fY33TMnbc7QlQI57H
	 nszQFoFHKKKJrhFDvSW1dvB8Pblaucd/s0TBLqfwVAzaBptSmo/NSt9ule0ofzJ02Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3mCumOR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TZaJEzBA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CC5606A33A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CC5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e3mCumOR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TZaJEzBA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797943531;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=i3eC4Vy8le6x+9ZbIJmyLRAqXQW5daDkqqKmqlJ+M/o=;
	b=e3mCumOR5dwHglkRoLmnsor4gXMmT2bTrVNe2Gcge9AHaFYgXdfZcWH8t9pC4dIa8EGYVf
	IlBtZS7wr/Db9hzC/TVcK/dPLYybR65DZos6+1tYCllAhaNCc9Rdg9ioanTkBgCHM+ifui
	Gkdhpi4jA7y44Wg2vBsa5qg8URsGlYU=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-450-klCaITTEPkSdjVdF867j3g-1; Tue, 22 Dec 2026 12:45:28 +0000
X-MC-Unique: klCaITTEPkSdjVdF867j3g-1
X-Mimecast-MFC-AGG-ID: klCaITTEPkSdjVdF867j3g_1797943527
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4dddb4066baso873363f8f.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797943527; x=1798548327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i3eC4Vy8le6x+9ZbIJmyLRAqXQW5daDkqqKmqlJ+M/o=;
        b=TZaJEzBA9HL9fWGif+DagkIvG2hlVUUDGVVlH51bvvmZ367kUimmimj79J4tInrvHI
         nTxPsgCsq2+tqxaeb4mdItA8U3yTY6v3MMyrEtEbZ1H1BdbN8yefmve+0Mbye2n+wMEw
         Ka/MmT/hQBXC/VKbyLrnCDdwXYJ7c6EZjyJ0V0EaaVWksH1qX3Vig8h83qA3gKhS6Lf+
         N98S2tVFVk+XXw88BynriDW0o+k6XfpHnO5f3+K3Dcsyu4+vhbl/gjMcZriYIAfn2y29
         +QLlPeOWvGPb9HDTbKO1+Ki3dGrVb5wzQnMadopQWTDTbi+4GZjzVkM/ZI+CYPA1N2Ud
         zvng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943527; x=1798548327;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3eC4Vy8le6x+9ZbIJmyLRAqXQW5daDkqqKmqlJ+M/o=;
        b=R+4Vff9A0CbOXr9EAAIeq2qbiauskMRbb5JoQQ8IhV8rrQJyLc4oAhPowAwUwC3z2H
         orZ55cVIENwXZpF0GKVES4kqJoruKSXU/Zn6ETcddpMtVwndhdv9gqYlVvcpA9oMm7PV
         jlDLOOPDvS0LFYaQwHHOmHg9U5VTVKX2qhu4SevMDpyamFQMRXuAzrsAu5VXdlarQuI6
         UALCkRyLz+Fd0TdbcChQt2o2lXbfG0C3hH4XZ8qZwmcFbFUk4PH6tD06b+wwNAmCiZ4K
         AEh4ZqBij5SH3SuxSkfM9rATyqF7uD1W6yFPUZ6OMlmW0pXUutfUhKXZx0QxC1N6jNQe
         J0AQ==
X-Gm-Message-State: AB4q+uHba06eQFgufIzaxPygS3rxebfE4Gv+3Bow3NH2M4hFWWlrIM3/
	Trf/QaeFON4dYBh4L2Wz85PgTKgTYYYc2J93oBrh4o5KbIyUj2cDJKZrc5Av5ZwLHFjfeQ1yQQ6
	xKMqu2akNil8Z7ByQUEb6v9hOsKjlLoBroPck5Df6HLebNLZlc7gL0X3SGw==
X-Gm-Gg: AZFdTZd2n528r43rctqfoeq0ckSTwRPzdOoYStCd+4BcMRUXmkv88tI4fJ90mb7+Qgk
	WI2ZzPhnp0GdPSWQM7YZ7qh3eKQKc2KBqtIIU5Me+VMgciPl1RPFfi7LsqeTbSg4aEB2WEvmewg
	uylvwpLu0dQ+Kl+ZyRCPSKJ8cDD+EoGAgtQAI/jgeX2amps/ktfNDeCgNhOjd/XLIteyM5fpKO8
	McAm+UarHE6Oj9HXR9/1hcqu625kp2p55Hb9L5zjRKBdzIU0m+J/5RFTXOIPBidbe5gegHnGLCb
	y6fU/MqrRn/bT7W2ZaY8qLCfZgYuHkiGZNhm8ynDLQBH1IZ7DYYwEyMsc5fGQmqz9+khGKGnbZs
	v7e7VxQjhnBzCcGmLUwHLqnvmfBDgsDVR/5bK113Rh7I02J4PXFtuT90rwpKVHuitP8xR+RdqmA
	uHQ785z+tRwD2qX7nJp3VM02xRA5ckMegFEsr6tqAFMZr+1Ju1P0SBYVA=
X-Received: by 2002:adf:e198:0:b0:4ef:f951:bb22 with SMTP id ffacd0b85a97d-4f00dc0aefbmr3995244f8f.16.1797943527467;
        Tue, 22 Dec 2026 04:45:27 -0800 (PST)
X-Received: by 2002:adf:e198:0:b0:4ef:f951:bb22 with SMTP id ffacd0b85a97d-4f00dc0aefbmr3995171f8f.16.1797943527034;
        Tue, 22 Dec 2026 04:45:27 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm2644925f8f.10.2026.12.22.04.45.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:45:26 -0800 (PST)
Message-ID: <4612a791-d403-4fa8-bb61-8e6fb14a469d@redhat.com>
Date: Tue, 22 Dec 2026 13:45:24 +0100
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
Subject: Re: [PATCH net v7 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
To: netdev-bot+sashiko@kernel.org, f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com,
 sebastian.hesselbarth@gmail.com, linux-kernel@vger.kernel.org,
 manuel.lauss@gmail.com
References: <20261215040455.33732-10-f.fainelli@gmail.com>
 <179753432981.3147.4646278788598639214@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179753432981.3147.4646278788598639214@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 20:05, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] net: phy: unpaired second phy_suspend() on error in
>    phy_init_hw_and_resume()
> - [Medium] net: au1000: au1000_suspend() aborts system suspend on -EBUSY
>    from phy_suspend()
@Florian: you forgot to address the above comments. Both look relevant to me.

/P
