Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927769;
	b=26OOhvk18wDpNfEG3Odk1tgHcyf4TY2sc8mj8SR/GxuAkBYOiIYQtAjBSVo2puZl4i3m
	 KCAw1a+dYkY1AcH+oX4pdXpPC/6ef2Hhz0w1oygIotbmxlXkIXs5h6y3XeTFEd4giJePs
	 fJbrRq2ZMBaBs1t7SttUxO0z4C4BOxP1Hj5Sl3EknwC5JAnUgIkTE6Lv7wdSW5IaZCIUP
	 zS/DV+LVzmEntgT/HC1mIZmeuuYDW6pXgZJIdDsrWK5yqnNvoRIex3DoBitxtMDqc1qst
	 CVfx/LIqtQWw3D5Hx/ivCdKEG37CRL2TciLjbjg7naxsh63rtJTmk1mhrky1AcVRJnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927769;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QT3HO3SQp+eQNS3PZy3VWF6+ccBE/q9meBFKKSC+ygw=;
	b=R+3mMJpPyq3FQGt5eBi8Iwc5jxorGLRVFGnBtTEesUy2nxvRcPpqmEFkI9WL3qfZMHln
	 zDMSpmheYvavL8b3Vt7qSp1oBKP3JfcQmD3skwc9L+ggXLNcOwJBkME0vD2SETVfgW1R9
	 JnjgaLycQNFEOYiVOVirylVupobVNrdyO/4HIWHT5w39wqcnev0uewh13oyHAUqglE7sY
	 UZrtCoV+qE64CRNJtKBIKcWO0W//2t5yjDesf4szjDSQwYENPaaUvIgp5szJUel8jhiVK
	 YOC+iFfjwz3egcejO8gE8OSDrkirGJ/x27zQcDT2gRka9srrP/XTR9ZUuwnN/RbA2eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WF8sAK6V;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bxtaDVAv;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF43606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WF8sAK6V;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bxtaDVAv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796927767;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QT3HO3SQp+eQNS3PZy3VWF6+ccBE/q9meBFKKSC+ygw=;
	b=WF8sAK6VUqJq7HPtku5LCqKloafmn1t23PC+v2HrsKANc13EqkFKmBag+6mitQesGn61JR
	dM+1CICpGkRLLoJ1SaiLLW3GlBHJND7TCFYhQ9ttwK/lsZ48pndXQy2eo3/UKtzrS/TXgp
	tIn9p0INgRDm6CbTWg5F+63zMb7VeCw=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-576-2RmoAqx0Oca1YBuJgCHI-w-1; Thu, 10 Dec 2026 18:36:05 +0000
X-MC-Unique: 2RmoAqx0Oca1YBuJgCHI-w-1
X-Mimecast-MFC-AGG-ID: 2RmoAqx0Oca1YBuJgCHI-w_1796927765
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc2637e715so596645e9.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796927764; x=1797532564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QT3HO3SQp+eQNS3PZy3VWF6+ccBE/q9meBFKKSC+ygw=;
        b=bxtaDVAvgpEP7FMkrDzz3F52zCIS1W0ZI4P+RyeLAhSydGu889Fxyq8EdbBMOQiq7f
         qNyM/9QEcqkqKtQXO0J2lWLIDPJ0yGqYl7fhaEhcLOi0Uxm399mNdZwyeQu3zdwkXGBM
         +j/MRurM9OeDToufOSbOjMqUanpG/lec0ExIBLk4dx9F5Te0LOZ5Z0SuFRrY/k1tQ7CC
         m6OIJ5UprwGO88NraPoJ2q8r3psTzcR0kz4RDYq803xzt8Yp9Jp92ZDhoo//yPrdnb41
         HtxvaPHZTtkPldrzDWfIeAVFd35oTj3hmhsTjdtxX6xgx7phNoPUeP9wG+xoT0p1MmAI
         MBMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927764; x=1797532564;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QT3HO3SQp+eQNS3PZy3VWF6+ccBE/q9meBFKKSC+ygw=;
        b=eZLq84PzXLNIzoUq072epXo7gaYyotTMGXC4VscO9p1tWX4RcitUw0O4lhHbKTNQS0
         wzZ11gRYT1rOm6kT8g2syU2F+zNnO+XuYig+BFLsul45RYVaX6rb+4HyijUkbqcpWtXV
         mrpe+9ho6IEjgyJvWDIx3vUeMm/N9gd5dj1sBWLn7LZXg9z0uifBux8pXypi7BXMQM9/
         lhGuhvXhH3vi4dooUgh4/rIywQSs8mYxKBqNCaH3CYzUZmnVic7hj/rdhG0SvP67txXB
         eqV9MPxSJEvACJ5q7NyyquCoSCL9EaqzqW+O9wAmqzDCsE/6M/ljPsLGXmEW7Sutxhz5
         gOKA==
X-Forwarded-Encrypted: i=1; AL+hErF3xs6aqSZjJrh1N1cv6WbKx65AkklUV/8yOEh5vLa/rLkeSJYT7HXbfbbNJe9DMVbFndC4t2I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uqO9mT6Beq8d5ogWyxNnPdb9QO9/MBJPs2CfjhhSVfOxr8QyZ
	wEH31hWyNa6X9iPpX3CaVZZmTxE6urrPoQ/ueuqxlsyfPXH7xT9PtD1OcUJqSbOtscp2lkCKup8
	Vm41di7h66uQR14pDUcNU2uuP4Itm92kK6kwYEfdhI5I4lFBZZo+AasUTYA==
X-Gm-Gg: AZFdTZcnioI5AJWfVb7Wltqa2BPbltGS0aJm/BiPZxCXPVYeZSBAVT3y8rFmHn2dv0s
	C0OJa127gxf/UIqVK6Ax3Mm4/KYigqYS2qHt1e4Bv25tAR9ufkRvardXEn3dk43sTVaHQoTavgV
	i92ATXaN+PlmcWQ7hwJ0peR0LFwxx5BYTQ5vaL/29eROSNeJMTOkd5Y4yxk9yCNnU0B/yUx0xp2
	xddT7H/rOV1GNwD9kn5r+uu+cm+SWpHmlgaQlLPoGBiDW68KNX4Za6rleS6ZDPAaAyfNM1AV89t
	S7uol4ycY4SFjzJzI1Rlj5mAkvmtce5Zl5EUf0jfd/spnwngO8maQqXutHiFRpYDSUf0nyKQKvH
	ODEnmTsiNeeyrdMF33OKPwhFU3g8tUXgEQMB2Ae4ooVKeHkPPBOrtr6yvYxZG4ZWo9LFudEH82Y
	V1CxUVyvZ+FiKHHkYjtlJ6Y4sIanFYs7+gZ6ezP9mkl351
X-Received: by 2002:a05:600c:4688:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc27a202c1mr4020285e9.20.1796927764641;
        Thu, 10 Dec 2026 10:36:04 -0800 (PST)
X-Received: by 2002:a05:600c:4688:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc27a202c1mr4019945e9.20.1796927764222;
        Thu, 10 Dec 2026 10:36:04 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27f4a35fsm3516795e9.12.2026.12.10.10.36.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 10:36:03 -0800 (PST)
Message-ID: <750f5c3d-3d88-4d7b-bc47-6d506bf515af@redhat.com>
Date: Thu, 10 Dec 2026 19:36:02 +0100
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
Subject: Re: [PATCH net-next 0/4][pull request] Intel Wired LAN Driver Updates
 2026-12-02 (ice)
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: arkadiusz.kubalewski@intel.com, poros@redhat.com,
 david.m.ertman@intel.com, marcin.szycik@intel.com,
 przemyslaw.kitszel@intel.com, willemb@google.com, andrew+netdev@lunn.ch,
 edumazet@kernel.org, davem@davemloft.net, kuba@kernel.org,
 netdev@vger.kernel.org
References: <20261203002248.348492-1-anthony.l.nguyen@intel.com>
 <364202e0-0619-401b-8192-b77942e57164@redhat.com>
 <6d250ff5-4144-402c-a1cc-88f62c6c1117@intel.com>
 <27cafb44-9e81-460e-bfe7-346ebcd34858@redhat.com>
 <ed7902c6-7015-4ee0-bb27-7963a927480e@intel.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <ed7902c6-7015-4ee0-bb27-7963a927480e@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 18:33, Tony Nguyen wrote:
> On 12/10/2026 2:59 AM, Paolo Abeni wrote:
>> On 12/9/26 22:23, Tony Nguyen wrote:
>>> Would you take patches 2-4 and we'll send the updated patch 1 at a later time?
>> Ok. Please note that the above implies I will apply the patches (as opposed to
>> pull them from the specified tag): hashes will be re-written.
> 
> Understood. Thanks Paolo.
> 
> I noticed patch 3 wasn't picked up. 

Uhm?!? I did not pick patch 1/4, and apply the following 3:

$ git remote show origin
* remote origin
   Fetch URL: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git

$ git pull
 From git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next
    acf3ccff1b69..71a58f7ebc7c  main       -> origin/main
Already up to date.

$ git log --oneline -4 6e77b9b10d84
6e77b9b10d84 (builder/tmp_ice) Merge branch 'intel-wired-lan-driver-updates-2026-12-02-ice'
321c503e81aa ice: remove excessive memory allocation in ice_create_lag_recipe()
1fc71b79063a ice: translate FW to SW for max num TCs encoding
95e826cdc975 ice: describe generic DPLL pins from firmware pin classification

patch 3/4 should be: '1fc71b79063a ice: translate FW to SW for max num TCs encoding',
right?

/P
