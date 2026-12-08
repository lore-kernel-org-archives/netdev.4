Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718798;
	b=qoRcBn/NJquv5n0juLaDXc9ZUeKvILuFOMUUJ16VW0NEGyPnzUprAEBQ1CPopctYZfz8
	 YYoJyO7tziG6/Wonob54zObtiMceJeZ46YEJDVENpIrxNPtoZ7E5hEMuHmF9CsUTRfHz6
	 8ffJhy5N784/bqq6b85vzJK6Xcx3nSNCeoeJcq1Hiruy93EPQlevUTzU0imk/kZLg5vaT
	 4IY8Nhlg8xEIMquNUUJ8XHbV81Gpehe48ZuraSNx+7odLH13k1BNVsrNEW3SIYqa3w9ij
	 t6B1wCrscYBALSbojydCwLrYLximQ2CfOU8BJvvoKAVUnvqm/fuX9kJuFKezxu+4LwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718798;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/WIV67qVKV3uwexlrJZ+uV1/8w8Lcc2mugk6ntJ/gYk=;
	b=B+5YfibEG+WHyQg/FzCzeOeATpXIw8tHOFrif9rdu4kf3JvwgJbMf87B4yynJeoQ5iyI
	 tML+TuhwiwWFrQ9MTd8j2V7emSjZCntqWAZcT3owF2wE/QarsxsWhjt8Oj0D9N1pUZcSm
	 igb0uyTWg7oMKl1hLV94ZJBeOwlm8qj2kXlHym92IVoqjBCQvfKOBE1J7il3mesMKWCRl
	 mUh2M0FYDk/UvENIuEIZWxmd3FsubLOBNY2RBC0AcIUb+XrzVt2FD0cFfN0DOChuOhNJz
	 N9urFpswULveBOZsRaZBqKjW35QAbIhOAc8aOV4ed/MZfuWuhwPMlzexcxjlbGsYnnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="eVJ+GC4/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nhMXPXPT;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645A8606A333
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 08:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645A8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eVJ+GC4/;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nhMXPXPT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796718797;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/WIV67qVKV3uwexlrJZ+uV1/8w8Lcc2mugk6ntJ/gYk=;
	b=eVJ+GC4/N0+vQoWD9OU+/Xol1Q7+65Bhxc1j9hUpmpConQvuTVFKdcBGUVlyPC4TNdlbn3
	TBz/tc4nVsPAV2lzxCQ/oA0V/vMF4shUxo8rF9tSZLEjkTIxVBb+kDEFB66wkOO7nap9uI
	nQPLOvRpnKSvhEGfGhC17n73As7OoXI=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-448-obJGcTenO1CKUmcHhG8qnQ-1; Tue, 8 Dec 2026 08:33:15 +0000
X-MC-Unique: obJGcTenO1CKUmcHhG8qnQ-1
X-Mimecast-MFC-AGG-ID: obJGcTenO1CKUmcHhG8qnQ_1796718795
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so2933210f8f.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 00:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796718794; x=1797323594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WIV67qVKV3uwexlrJZ+uV1/8w8Lcc2mugk6ntJ/gYk=;
        b=nhMXPXPTXlnzDY+piDW9zWv4A8Z9gRqKwDPCY1NUMGqkekie/Q0sa07HNBEhc9HWLC
         BC33fSK+0w74R9nIwoiYwpdWMGnixxiThQgKDVRz5LZiU21bNaEqPQGEwN0ZBXz7DCj3
         Zze6bJRql1ZoZkDw0dy+luACK63UQ+b/5WpiLuwTmK491QK7AfKF+7zarBduIhfHzv/O
         KBNmzwFxiqSOEB6DAgZ7XT2pXhrTJH+gKchGQs9/S6gAowdMhqPGXk65I9ZlXNDBJm3T
         w4z0U4c61KZkD8fY6MkgWhY8IF484ynF3chPcsvsHhPSkZYdjAveIyoB0bJzy6y9a/c9
         XolQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718794; x=1797323594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/WIV67qVKV3uwexlrJZ+uV1/8w8Lcc2mugk6ntJ/gYk=;
        b=tbv8ESOLyCBWnVuIXkQZ0Mz1r9H2fRn/6pK8Ou7IcER1omSZAlSqIAhONqURIHNhRm
         1SNkCeauuWRHyyP2BMSYJZbl2M7XtdD0tC5Nyv/4K3tYoz3WFFgLSjVFU2qnPuHU0ssq
         bcH6V9aBnZoVJ5q84n7D+vnhtexUoZPaA4EoErsg4f08llGh9+cV2YqYIrYJEqBfQDuu
         bOaGu04n9YfukjwrYspdhPEG5F2/Y0QR1OqRbyDRWT9thGduejCwGHUZH7we0EsHWNWB
         7n1FSstedhVR+EsDH1J0CdZevGzSi3nSTvgEHsuveAcKtMttECmx2exN9w7TyR+MciPD
         ziqQ==
X-Forwarded-Encrypted: i=1; AL+hErFk6Upd89ws95KNglzLZgM+IG2x6jqJ+cXEuUnHL/fn7FFGgNPl8ljCCwMVM0BqSvHDTe0/2/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0EUJGN9ppXPpi53P6vYlOC8bC9S/YvsBxLxOemjuipJV7IFvI
	mGQDIF6KQ+OmL+OWLWq4KEetOeLRLMaCUhtEABFTC7s05DIapTB8IyEqsS6GaOslE1q9aeTvCJV
	TTYyDA7r+f3lka60Qm2QtyZz/xol0PQbq1XYcrXrq4wbL8dwl5aB2XPlQStmgtbaDWg==
X-Gm-Gg: AZFdTZcwVoObt8gMa7Ch24dp/FAsE+uB/7Jlf7Wx9Vgbudyf8eAb8Pr7J6oFxnWkW1/
	6sx9+gdTeS/iqnIoy1++eo99sfbDw50j/F6phT8eMVt7n1ZRKvIRxDHE/osuiA8TVYS8zHWj0hx
	qz6QzIQcJ3+WZKJ11zUTrh15Zg2Z/jK30I6IaUvHYczRwx8hHbWW/n2A+ilIZJcCMfDaIqHJNC2
	+CDqe66yw0I5JAYOgmHfHKNvHzurf5vFqYvGGQjYl97JXzBg60c1GzZqd7roXHTbqeuekydm6dg
	QYwX8VJmbsEQzTs1IcU6lA9oORLNb1WzHIh/wuaTKtUv3/xfPIt6wQc4MjyeGMVbHfDi78eG9m+
	1UKb7LXuvOM3eDHMHJ4yWTyO80elAU86b//GRDG2WgVjHHGPP0HQpN1o8LaCdn5GwIb0KKglN9y
	3/ge26V62meRTgLP2Nm/YtwqaKWEZAtDAZpXx2/d6G/yE=
X-Received: by 2002:a05:6000:2c09:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4d1e8cc360dmr27142206f8f.18.1796718794504;
        Tue, 08 Dec 2026 00:33:14 -0800 (PST)
X-Received: by 2002:a05:6000:2c09:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4d1e8cc360dmr27142155f8f.18.1796718794049;
        Tue, 08 Dec 2026 00:33:14 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm6506328f8f.42.2026.12.08.00.33.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:33:13 -0800 (PST)
Message-ID: <7fc63004-e227-49cc-934e-30aa728e1590@redhat.com>
Date: Tue, 8 Dec 2026 09:33:12 +0100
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
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, davem@davemloft.net,
 kuba@kernel.org
Cc: linux-bluetooth@vger.kernel.org, netdev@vger.kernel.org
References: <20261207195347.2245531-1-luiz.dentz@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261207195347.2245531-1-luiz.dentz@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 20:53, Luiz Augusto von Dentz wrote:
> The following changes since commit 4fe38719e6738feaa90486e36b0790dd5d960a96:
> 
>    Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access() (2026-11-20 10:57:23 -0500)

It looks like there is something off? I already pulled 2026-11-30:

https://lore.kernel.org/netdev/179616300850.1032040.11187506973336952408.git-patchwork-notify@kernel.org/

but it's included here. I guess git pull will handle that just fine,
but sounds a bit strange?

Also this is quite large for rc7, is there anything that could be
postponed to net-next? i.e. lowpan issues present from day 1 and
triggered at device removal time could be candidates for that.

Finally 'Assisted-by' tags are not required anymore and should be
actually be stripped. Definitely not a blocker, to be considered
only if this is going to be slimmed down.

Thanks,

Paolo
