Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385745;
	b=cLaLWwgoCIL+8NRLzQj2ad3DNwAVwCDrHpebUtgNHn1MFJqtpWYaqfxhljSjN9Opxemn
	 QBcrAGMWCOZEoTko87QIqHWTKW9qy8P9ElYpKuq+ZuGAri4e2eEHqcyiYQDrJSiAi7Q0f
	 plPRBqJbSFc9kgrFGhLojjLxVtXweC+OTqdzoOssoBMiyB/PRRsIvtwbLWNFFYW6VWcwN
	 H0w/yGljwhMo9CLI57JtoqxdtHRpV7kznQxl4H6nbGo+nbwgvZGt/xosqMVGLPM8oKWHD
	 r/1FMVRReKo9Yo1zrIHHwtoPzpBqW9wTO7r7jnPBD6qRuEOelKJxScbjPxUDbdLCGxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385745;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7e6GQU0M4kyfQvMfrgM/opa7c/b/efm89J9uUP9NYIs=;
	b=OnaHnJA58GrLI90fPs1J92OMYS/Ql2sQwi3BqZqyJxhKYa2qRhdkYsh3vbzLrnAjWJsI
	 BFjIw9KTARJFOU0kPcelTDjXYp4P+39GjZTgUQUkKJc66n8qawNsQDkFnfY/p57XhO3qC
	 JiwtjlkSEATx6MClfBNiqxM1En7cKBCsKUQwhKC93OxX+ILe7IvRzu1bqomYeFspj0OOB
	 /SWkOREI32ivZTq34nbmiesZ7M/imoSk1yRkEsNpb6WFP1+NK7s49AuEHcORenZXPz0De
	 uSaQyaV/R0+ZirfqNPm3Bph+wo3KIjhmJ/86apSHiGWotww5PadmNFWnAbMt4UeLw/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PIoE6EC4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OYMVReko;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478B2606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 12:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478B2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PIoE6EC4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OYMVReko
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796385744;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7e6GQU0M4kyfQvMfrgM/opa7c/b/efm89J9uUP9NYIs=;
	b=PIoE6EC4SlM4lmwoLojt4vI8oAxRR81dGXphn3q9CG86x/Y6OUgKvxV4W6b0QKutestock
	iWCkXwRDanrdjA6bvqF75sCcDYLfJJ7hkVgkReHpphaW7r86poeGF8bVyTgjO4NwOw1eg6
	6vMfdk0jZHvgHIxBt14UVoyhWOxUJNQ=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-516-bocNWOwjNf2BWhc0ctCuBQ-1; Fri, 4 Dec 2026 12:02:21 +0000
X-MC-Unique: bocNWOwjNf2BWhc0ctCuBQ-1
X-Mimecast-MFC-AGG-ID: bocNWOwjNf2BWhc0ctCuBQ_1796385741
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ab855a8c21so793264f8f.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 04:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796385740; x=1796990540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7e6GQU0M4kyfQvMfrgM/opa7c/b/efm89J9uUP9NYIs=;
        b=OYMVRekoY/eRwgMI4aSS0DHhgP2BU7OIU+wLFv03HgvTgwxCBslM+QU09JVzOvcZVj
         p6VqJlwhTZtplJV1V/Z7sVwuQgygnx6ijhsZ8iQAfaSOwMbxb1aE1k8YxxvwXmix7/EC
         rxZEd8jGhaiSmnUbEwy8zWWpb/w0avTPumBb//oOeSz+Cc9kYLBuHzrqt8mderuwqfEX
         ehDitUxEanOJQqDyAUReQqQL+LXl+4c/2pj6LnEAH+GUToYVG0S4LjeN29o1WbJTtfCK
         /n/T8q0ajXHKjMg2GBCjNLbLwsuON+qHjYSYZ/9XTM5BAi+g/+0EfQfXK1QBtycIueV2
         9fQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385740; x=1796990540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7e6GQU0M4kyfQvMfrgM/opa7c/b/efm89J9uUP9NYIs=;
        b=YCIrmzAZwfqDg0RlqYX3P++u/QdbrafFkv+I5h6/zcOnaxfWI3a2ws0Z4f/e8xtlhy
         tg1UHLOkCMw2PcqiuPtAmsyHwjKhPi35UnCwed+8yAHf+aHAVYnR1DM76Knm+buOdMCm
         KtO4cuZxuvo/4lOeq9ZDc/nVJkb29/zHaIwgXH3EU33UsGHsY0R2RCAHXdGrRvSvsstO
         rZHOLxj/XFCpHzIEvGSCeD2BIU8lppTJDkZ/p08g0++Mp7NTI/pKMxw7MOa4L3m4pJJ6
         9D9U5VTpB1ajwLS1OcD+/36L3Ily0NkTGVlPRCwCNjZHaDJ6gfygt1LSr85ZXVXnNaoK
         A9dA==
X-Forwarded-Encrypted: i=1; AL+hErEJJVuCzUL4M/+kepwQ5BatQy1FIMsqqnv5EKXcI5EsDjoQ03pkFp7YAg96AvhiRp1YOXt99to=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z5SqHix7xbGj0RFEqqkom6PhTp09b1YyxDlQvJR0OFK7wbzAE
	YOJC1Zb50bGLU7sWfms3wrdkXJYxvcGfcTDty7+x4StO9OOs0ipgErR/Xfl150MMjwA7dMgstyW
	aD5Fvo90d/YFTgouvVtdJ4CWXmQOGxXAiFExGSzowi4G4FJ/Qtwamstq4Zg==
X-Gm-Gg: AZFdTZcH4OqBSqk+udki9AuXEhmKbiWF0QCR/1htvrlqDACR23J/D53nxPRLTT3Gofv
	nd3X66FiSR1MR86j6zoL0dgF6ubMzeCmlwVuG66W5mDka1CwKga+enjAWm9U3eO/yuESmj+5ZKf
	bMP+TeXJ0fmciY4jrITE6KcdRnAL/47/DXfBH+BkmC9oP0gnU9f2KH/yfxbw/jvIr6p+kwKk7Rs
	OvwzCYu7+IvXN5vt+IX2XR5gkLF5doxDmKO5F7QTbztkQpbfcAbVHSbh54NChnM8EevG3f1usHo
	+RHXTEZRYJ9iqW3uicW3eKpUxKddEHFQ+jN2gKIk61GrdB5GzHb0PX+NYcc1yvomuUAgDnx1RNt
	oZ0gr7nAea+0P30KJqjN9+unp1phiQLf+8Pwzvb6zKexejx8UDQdFOYNQVrdSeS3dLLotmzSY3m
	2b3cel1v5sBqyqgQuKnOg5c5npfekbqDzIi4y22duoxco=
X-Received: by 2002:a5d:6f18:0:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4d1ec63441amr3236684f8f.49.1796385740322;
        Fri, 04 Dec 2026 04:02:20 -0800 (PST)
X-Received: by 2002:a5d:6f18:0:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4d1ec63441amr3236615f8f.49.1796385739638;
        Fri, 04 Dec 2026 04:02:19 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm5094446f8f.53.2026.12.04.04.02.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 04:02:19 -0800 (PST)
Message-ID: <9307bd6a-5444-478b-8382-bf53964237c7@redhat.com>
Date: Fri, 4 Dec 2026 13:02:17 +0100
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
Subject: Re: [PATCH net] fsl/fman: Drop device references when
 dpaa_eth_add_device() fails
To: Yige Jiang <yigejiang86@gmail.com>, Madalin Bucur
 <madalin.bucur@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: Sean Anderson <sean.anderson@linux.dev>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <rc-b1-20261110-vc-177-85d2478ac4b9@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <rc-b1-20261110-vc-177-85d2478ac4b9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 10:37, Yige Jiang wrote:
> When dpaa_eth_add_device() fails at the end of mac_probe(), the error
> is returned directly. This skips the _return_dev_arr_put and
> _return_dev_put labels, so the references held on the FMan device and
> on both FMan port devices are never dropped. mac_remove() would drop
> them, but it does not run after a failed probe.
> 
> Jump to _return_dev_arr_put instead, as the init() failure above does.
> The devices are created from the device tree and are not normally
> removed, so the leaked references have no visible effect in practice.
> The MAC state allocated by init() is still not freed on this path, as
> in mac_remove(); that needs a separate change.
> 
> Fixes: 1dec67e0d9fb ("fsl/fman: Fix refcount handling of fman-related devices")
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
The same error path has more issues, please address all of them together:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/rc-b1-20261110-vc-177-85d2478ac4b9@gmail.com

/P
