Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422639;
	b=FedLKtaDLvcvJstx1WLde2XYFHHM1FN3LGC9O9xsesKgNQF/3hdzHXrjt0h5v4JMWjqg
	 g9AUUHNl904DshNV60t68JBqjpuAKa+16v0Kr/M8n6kCUT6RTog0MwxAI0SRUtaVADY2l
	 /8ytHeti+OWmixOK3qCXvuYtjxr12VCboWCPMtNkB4wcdlZKnKupbUGQN6Btpo+vU/nLG
	 oFQQa0bJbE7fRu7ysaKGPR2AgE74qjpIiwThvAtWN/FTdJI+HObiqPsCjTvKq6P/SmzWM
	 kOufY0qivQumjq0hoVqIqbSjy34AhzGe+ntt5mTVfOVy3kR82ipvaCKP6A5hVanrmJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422639;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=Su69gj9zKwJv66RZdNm4gT0DUQW+Mkflu8NLC+W3eJM=;
	b=iEQNaHpY+7apsAftlSUFC24ste2XZVHMjPbTzY2v1i0hL9Qqyz1Ll/5jugrjj/TnH1ln
	 77S+O+NIYDokCIJY+5uscWXS5JLLuoW6HSRA1acorsQZhVbpAVYpFNzBrZadJJa4XTEXO
	 DM8aZJWZK1r5vbZJ49N0/PI2CfbykutuWk12gLFrSCwE4A65D2dT+OV6kg4vv6GcTWaEd
	 61umwopNmxMy+A3AZ35QdnN7ItGIIxTdui7EFgCYXLTbNI1lt0DaJdeGKKpVoA/alEbjD
	 RE50BnxJIxyU86DVHSfanGXcixoc1LORwVfzb9byW0VHwAXHK5fAU/ZvyeGOVzLaI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IRbTb2M0;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2298E606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 01:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2298E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IRbTb2M0
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Su69gj9zKwJv66RZdNm4gT0DUQW+Mkflu8NLC+W3eJM=;
	b=IRbTb2M0vVnbgDwjuV7Z7/K16s08MPcQuBS+GG0tN3ZQUQiiexAdIyM8nLUHdojaCA7/0qiDV
	27ULIRCQv5Ds+vOvcfHRkFVRxYgJPrlLLUCOIlrbpC2mm29bUFrM9mfFC/vI0LLFiaQRSY5B/By
	nJxx62lZMGiTkTDycBW4OAg=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jyK4Z5mvpz1prLn
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:48:46 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id 102F14057D
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:50:26 +0800 (CST)
Received: from [10.174.176.236] (10.174.176.236) by
 kwepemk100014.china.huawei.com (7.202.194.62) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 09:50:25 +0800
Message-ID: <ecc04264-aea8-44a8-97ab-e8cc1f84c015@huawei.com>
Date: Mon, 28 Dec 2026 09:50:25 +0800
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
Subject: Re: [PATCH net-next] ipv6: mcast: factor out IPv6 source filter list
 cleanup
To: <netdev@vger.kernel.org>
References: <20261210023737.120189-1-yuehaibing@huawei.com>
 <20261214092657.GA986025@shredder>
Content-Language: en-US
From: Yue Haibing <yuehaibing@huawei.com>
In-Reply-To: <20261214092657.GA986025@shredder>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk100014.china.huawei.com (7.202.194.62)

On 2026/12/14 17:26, Ido Schimmel wrote:
> On Thu, Dec 10, 2026 at 10:37:37AM +0800, Yue Haibing wrote:
>> mld_clear_delrec() open-codes the detach-and-free loop used by
>> ip6_mc_clear_src(), which also freed entries before unlinking them.
>>
>> Add ip6_sf_list_clear_all() to detach the list head before freeing the
>> entries, and use it in both places.
>>
>> No functional change intended.
>>
>> Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
>> ---
>>  net/ipv6/mcast.c | 43 +++++++++++++++++--------------------------
>>  1 file changed, 17 insertions(+), 26 deletions(-)
> 
> Please read:
> 
> https://docs.kernel.org/next/process/maintainer-netdev.html#clean-up-patches
> 
> The list is currently flooded with non-trivial patches from author-only
> contributors that need careful review. Helping with those would be much
> more useful than clean-ups and would make me more receptive to clean-ups
> from you.

Sure, I will do my best to do it.
> 
> Not marking as rejected in case Paolo / Willem want to take this, but
> I'm not going to add my Reviewed-by tag either.
> 
> 
