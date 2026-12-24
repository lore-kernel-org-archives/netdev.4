Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108021;
	b=1+Udsq9D6DCkZhfA1CEhDMJ3xQFVdK/VLcOozmMVziOWJrV1jGiIHmNHjkyQikqufEtP
	 2bt+wpxQ9g1Wvd/sq5d90Ybx1/Ww6whDyRskodLqmN/67JaBad58C+WgBy2qzB1Yfbt/E
	 yCa/I6X0AeWRsAVcZM9yHMY2UgSGKV9i0eBHlcb62Z1ICEECDvcKIT31HZjw0zuqY8ywQ
	 XxwTWzlB2vBlf2WeXop5m6780Aj0DC/NaPB6hbO3pHYUNH21oXTMMHVaOwdhSGaIG0t7f
	 RC2ToWrvpaNobtkWHvSTC60riDZbelP9eHBf1YoFZdACo5E72jEMklyY9D4cYe0qdQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aZKFWJKYxE1mqQNHdOaalcaiWt6yKnIQ/zuRjXWb89I=;
	b=OPe84nKjGSUTsypfoE6uOWeyn5lrXY/Hd61/reQtTToJINHrvQHMtN3ec8JzvVrGPRfR
	 PXr7N1mFJubjqogowHr4YnybyyE+4+7vO5Od039mTsGlKPknvZBB2nuFGEcfyIoBz0EUY
	 Sq5KXf1EIU50MimnCM5vpapWhczLDCpIe2CezLtviBFKSQuWrENVot9uGvoKeSnPGe6gQ
	 iLv1esRzn9ZCkL8cfBxlr29kJTo1e8lGwEioRLJIzFHQkG0yths/NhXgAEvyXh7OpAzRc
	 wcqx8jfua2RpCOFbOl8K/Ija8nhYm82O4CWL4Eg988gtGySfsRBl1nvUPZBVvAymRgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWGdfjs+;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2713606A321
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 10:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2713606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWGdfjs+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so22267645e9.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 02:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108019; x=1798712819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aZKFWJKYxE1mqQNHdOaalcaiWt6yKnIQ/zuRjXWb89I=;
        b=sWGdfjs+QvqXZqlfLu2sI7/ZH4q17MKmKIvUQRb2rjlIivtOK6YR06UkyAjbnzlVPw
         nMAeqPt51hi2fqhr4oCZP8mFYy2W3PRv66bOkaaAyJnLQ2xQznQvYh8ZuUjsSclpwk/W
         YXMWortql5S1XPNB1MmxOAvsoc2RoZFpqMCiaFQYK57H63JnMi3XLyxoSXtbH+kMVBEd
         Pcyelph7ehHm3HaKxvW3lsupvrQuIQ+WhcPDskmeAqg90KzEDEjWxt0/vmYoFKgJMhW3
         adnXOuCsCNu4ZLNIsDu1XQZCjO5Mi7VSapwHnBQrrA5CgrTN2N/o0sDlK73UaNkKn/wO
         btGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108019; x=1798712819;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aZKFWJKYxE1mqQNHdOaalcaiWt6yKnIQ/zuRjXWb89I=;
        b=bsdVmBAVPdKtJsYITxJh9Y433t/E1rc8ZozNz7toQRQZlbk0Pyim8Au3epagzCGs1b
         TJOF2VfeuZmwSfujz+XvTuXHQyWB52tAISFCG3HdQal3Jh/BzGIzRR7ehe06/O/MEfs7
         jp3zlbKxQgh7iH/uMu9/Rtc0lj0kondcqNPJIozxUCwuLR00hu5pOArTmWuXlD5quqGm
         SZssUFNZ5SmKgk8Ws9niBN+aHH6hBdF9/bu5afbpendB53tQWSjJhfNBlHWxe0Jj2y4T
         IU9k9Qdy0nH6utZA9U2OUNmrmxrTAVY7UmB7q9U6WB6WSmezoDqHVD5LQLHVc4YI6Poq
         oDgw==
X-Forwarded-Encrypted: i=1; AL+hErFkyx5KAJEqOACnRN1338SkhbbThjL+uJM7ZzH/I1GhLiLblGGqq++jtj4DlR/+CuVCtq32M3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo2rpCK18AjXNuow7wj20XDClogteYETB4SqxOivu6XnNkQTB9
	q4mzoubSAncU7p8f7yxwBbRfEWUX8WRXjaWtX7ODHF8OjU4HZZn4/c0L
X-Gm-Gg: AZFdTZczOwhTANRthU/PEgZqQyulCj3MkhqO4d6BztDIf9AmhlKBGMtxsJqgUXSzkdt
	WOlVYe2arZc0MTA/6hXeHlidkKxaJ4ZdyntjoDZSlrD8EIdAXdKVeEC3h/aDdQREPwBV/GuVC41
	LBABl8rM2w2HPGpHlPk/HwkBXygTbzAKpYc16eB2neFpy8tdMKCtiTgzjmkyVJLcKF2aCwRziZ0
	hl1tOand5LWoSjJMeNzuf8zo0M3Cq3h1da64+rGGN4/wx2B4S7N/uUQeP2Dkmob10tlEmiIACMH
	t4ZZOD2pWKvPhYzomL1OEkOFj5AO2fMSKVA0s76x+scM7eAeGFSpVBQAo+cjrqMNyvmLyDUijK5
	mxG63Xw6yF5ee5apqQdNl5UZIRJaI1dkXFmrpy4DNJR/B0UrCRsEn5Un3tmQ4EssrQPqWUrMZXC
	d0ThnUYJcaKVndzc6SWOke3RRrVW23FTU5nGBQ/N30mLPx6/ABP1EFO5cYd4goo/g5hM/PJOAHZ
	jvPJK2Hg6a3OD4UpGxIArSyY1I81RbaX9uk/Ltf0I543NCs0tZ/GAzrJzJxaE9+Yh3f2FvF8EPM
	BRW3vIiv/I7Em1nZHvG2xgYUsqMyn7CeuA8OqK0lLti4Wb0YCQW93AwEpbG2IXpVtGnEo5n/cIw
	4/uEQmgS6evZS+gSpfkpZcu3HvR8vj9wh7qBqtQ==
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr146194105e9.21.1798108018987;
        Thu, 24 Dec 2026 02:26:58 -0800 (PST)
Received: from ?IPV6:2a00:23c7:df82:3001:f120:83fe:2c65:7247? ([2a00:23c7:df82:3001:f120:83fe:2c65:7247])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm29367773f8f.25.2026.12.24.02.26.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:26:57 -0800 (PST)
From: Paul Durrant <xadimgnik@gmail.com>
X-Google-Original-From: Paul Durrant <paul@xen.org>
Message-ID: <cd3746d9-6dae-4559-b9b5-eb67866b5a5d@xen.org>
Date: Thu, 24 Dec 2026 10:26:57 +0000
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
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
To: chunjie.zhu@citrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: xen-devel@lists.xenproject.org, jgross@suse.com, jbeulich@aol.com,
 sstabellini@kernel.org, wei.liu@kernel.org, linux-kernel@vger.kernel.org
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
Content-Language: en-US
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 07:29, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> Wei Liu and Paul Durrant are listed as maintainers of the Xen network
> backend driver, but neither of them is active on it any more:
> 
> - Wei Liu confirmed by private email that he no longer works on
>    xen-netback and agreed to be removed.
> 
> - Paul Durrant stated in his QEMU MAINTAINERS patch that he is no
>    longer actively involved in the Xen Project:
>    https://patchew.org/QEMU/20260224112215.83355-1-paul@xen.org/
> 
> Remove both from the XEN NETWORK BACKEND DRIVER entry and add them to
> CREDITS for their work on the driver.
> 
> Thank you both for maintaining xen-netback for so many years.
> 
> Juergen Gross, who has reviewed and fixed xen-netback patches for a
> long time, agreed to take over as maintainer. Add myself as reviewer.
> 
> Link: https://lore.kernel.org/qemu-devel/20260224112215.83355-1-paul@xen.org/
> Link: https://lore.kernel.org/xen-devel/73655b31-46ef-4492-aad0-11302e3c30d8@suse.com/
> Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
> ---
> v2:
> - Do not mark the entry Orphan; keep S: Supported (Jan).
> - Add Juergen Gross as M: and myself as R: (Juergen).
> 
> v1: https://lore.kernel.org/netdev/20261223020640.119272-1-chunjie.zhu@citrix.com/
> 
>   CREDITS     | 8 ++++++++
>   MAINTAINERS | 4 ++--
>   2 files changed, 10 insertions(+), 2 deletions(-)
> 
Acked-by: Paul Durrant <paul@xen.org>
