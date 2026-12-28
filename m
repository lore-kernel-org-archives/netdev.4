Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450194;
	b=veEivLS4H7rSvf6dq1gZpMoI93v4jQzQSMuBz9q9cS09UUKW431c5CaEJIvN7Lr1VgkG
	 oH1ayEVcellE/saono7bdw35xHF2/m7BeZ8hqlwnKETmhOZ3v/DQHlbtR8GhuO9B7PfGj
	 U3ZgLNLidbuqXD3E9g4H/3D59CMePnqO77bBWafXS+mG9wW8mfNV8xEpuMlEwmmYT1JU5
	 eQJlyHYmBD5LQVW3mvR2VGYG76yo84jEez4a0Wpn4K+CXAa90+7+bHK2/Mnp4D3p3niQc
	 yacMF6N4kA7uPiRv3yFVKqTgNoj7TmLSJ/cc4GsbWuwYmOqn5gPLdl+bT39xn5vnqtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450194;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=a37PIINEJTjUANGonHNhFxgvmF4lYPBV6qTCp6LrlBM=;
	b=gXsYuPKiGEsPh4cDalZvGuo6GmxkNBYKHCGxV9FxwiFhpxq8C3M3gogh3coAGBl6oEk4
	 yjbKiQNnQ9M9PKF2LpHIJLutT1hiK53rbi9YZB0v1gdqxk54359h569MzvbMSwcMYyjxI
	 p69qENrHNeEYBKvUL6CMmsrUwczv+WBKOTnjOh0iy/FyWAYsukHDIJvRMjP9MpdSXzVQh
	 FbpMJ+zjbXTRi2ruVc72P6nk7PJmxGm+bN3w52Daz8hNN1DlRzHOUhpZtEulne4Juq+uN
	 lZon/E/CfITQksMFY7b2v9XjKjZ0mMyWpd/lrbVyT/stqqfKyY2rFH4C2oI2txIz+eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZMRBQIk3;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B3F606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZMRBQIk3
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=a37PIINEJTjUANGonHNhFxgvmF4lYPBV6qTCp6LrlBM=;
	b=ZMRBQIk3t6kxhsvlHics2Bq6nDOa0NzJmmdw6NKMJPFRGdUOlR5t+tgqAV9/mFf0Iy9F+9eVz
	FAbdsfKzvb+He5UJ/Z0Xv8w7OrWEKQvK0J2UV4yvXMSk+R9dPR2iS1sHKHD7aSJHpeMrEVphWiw
	qo0cFEnC8TodZjlMlTNWbhY=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jyWGm574cznTVs
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:28:16 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 7B9434057C
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:29:49 +0800 (CST)
Received: from [10.174.176.236] (10.174.176.236) by
 kwepemk100014.china.huawei.com (7.202.194.62) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 17:29:48 +0800
Message-ID: <ce03d992-a320-45cb-91c5-db6ed5d20d4d@huawei.com>
Date: Mon, 28 Dec 2026 17:29:48 +0800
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
Subject: Re: [PATCH net] tipc: fix skb leak in tipc_l2_send_msg() on bearer
 teardown
To: <netdev@vger.kernel.org>
References: <20261228091123.1795378-1-yuehaibing@huawei.com>
 <179844780795.3287.10616902279666913206@kernel.org>
Content-Language: en-US
From: Yue Haibing <yuehaibing@huawei.com>
In-Reply-To: <179844780795.3287.10616902279666913206@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk100014.china.huawei.com (7.202.194.62)


On 2026/12/28 16:50, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

Thanks. The issue was found during AI-assisted review of the backport of
f4c3d89fc986 ("tipc: fix UAF in tipc_l2_send_msg()").

> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
> 
Not observed at runtime. The issue was confirmed only by static code analysis.

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
