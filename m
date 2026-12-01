Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111895;
	b=0GEsJFz55AanuxHCFceYmitPgcSHndNsPlQEEAzukEZtTpVw7j8sPZm/nv3rW0+6k2an
	 8Ka0OHcDPwph9Xcp9vAzO2BlJaOwqQGoZ5+BoJM64epPwdAcyGML1kluZ+Ogl6z4IWdfw
	 GUwhV7/0rLqxVtJw1bE2G2JCpMwZUf/6T9vSkLpDLp2BBHEt6yMOzTBElpHFh1oWVpkPG
	 dbOkWGGmyVhZwjathOhUt3cqbvAPzYNBi1PnXeguGa+0aRC+GHgKLCShf3+gkXwJ1hVCJ
	 IH9gLQ+ZHIPlnssvPj5P1pmvZoK0rSn32WG3I00t14maVrk38slnBV2LpTzD8Q8FWyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111895;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1JSSDiJ0lveYJiePrZOHovGPgQasu6qwnn+7v3xSLEI=;
	b=yP3Svu7uSzfQP+dYEFeNmsppvh9OgHer2ZF/Km+4Tzn5ezBuV7GXnBGbzyEr32drgtxk
	 5RikD+b2peNVq6/Ltoo9FrsjgXPiQRyheF78kquzzD9I5G7ECLTsB7Olw7OfmBpZRO/E8
	 Szo5VfptpVnt3xewZ1BXUNinu6rK7uhWu4Kv5rHmpIWvy5dAZ59SAoKtgZihPum5ZD1JG
	 LcuTbPwbiu+S4PT7vw3yMXtesVKYTVEgnpRzyzN5psLD/JBTie3dc+TY+CChZS6fJhb6w
	 pfm/QgBDD0stfpQBa0ptkG0kwf6OuOFrD2bRuH7WnMBC2Mv7P49iyMD9JuF+BNuG3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lBKu4de5;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5052606A320
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5052606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lBKu4de5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=1JSSDiJ0lveYJiePrZOHovGPgQasu6qwnn+7v3xSLEI=;
	b=lBKu4de5F7DBt4T6HT/8h3maupTa2h1nrW8eweKn2WBwacIVSUBICvqI2J9hbB
	iIC7X/lWZldXomvtWv1LiuIkY5xDsMTmZmCxnfB74T1ybd178Cm6ip4/9Bd/qyY5
	FHZIDMXMPQ31xEwHUPsOHfxgi9rQjWM3oXGvppj44K3yI=
Message-ID: <dd112a46-d93e-47a2-84f9-b1c7162b67c8@163.com>
Date: Tue, 1 Dec 2026 15:57:18 +0800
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
Subject: Re: [PATCH v2 3/3] net: use dev_err_probe() for MDIO bus registration
 errors
To: Jijie Shao <shaojijie@huawei.com>, andrew@lunn.ch, hkallweit1@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: linux@armlinux.org.uk, netdev@vger.kernel.org,
 Liwen Gan <1006811761@qq.com>
References: <20261201042302.846523-1-18255117159@163.com>
 <20261201042302.846523-4-18255117159@163.com>
 <c7060fae-a220-4af2-aac3-636156c50943@huawei.com>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <c7060fae-a220-4af2-aac3-636156c50943@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wB3P8_efQ5rQ_83LQ--.17126S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gw4UGFWUtr43Xr1xWw1rZwb_yoWkXFc_Cr
	y5uF9rCan8WFW5Ga12krs7XrW29Fyqv348Crsak39Iy3srCF43CF1rArs3C34DGw1IvFn8
	Gr4aqrWfu3s0gjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRR7Ks7UUUUU==
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7B-0mGsOfd8imAAA3i



On 12/1/26 14:18, Jijie Shao wrote:
>>       }
>> diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_mdio.c 
>> b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_mdio.c
>> index cf881108fa570..c3b8017443326 100644
>> --- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_mdio.c
>> +++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_mdio.c
>> @@ -154,8 +154,8 @@ int hclge_mac_mdio_config(struct hclge_dev *hdev)
>>       mdio_bus->phy_mask = ~(1U << mac->phy_addr);
>>       ret = mdiobus_register(mdio_bus);
>>       if (ret) {
>> -        dev_err(mdio_bus->parent,
>> -            "failed to register MDIO bus, ret = %d\n", ret);
>> +        dev_err_probe(mdio_bus->parent, ret,
>> +                  "failed to register MDIO bus\n");
>>           return ret;
> 
> Hi:
> 
> Could you please simplify this to`return dev_err_probe(...)` and remove 
> the braces.


Hi Jijie,

Thanks for the review.

I'll simplify that to return dev_err_probe(...) and remove the braces, 
and apply the same cleanup to the other call sites in patch 3 where the 
error block only logs and returns. I'll send v3 with these changes.

Best regards,
Hans

