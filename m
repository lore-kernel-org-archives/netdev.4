Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665564;
	b=ETy2nxCPjEp1UvVDOnjkLCeoJW27JnKg6glHBycjUBhd4jl3Jsgil/7YsH1a2i+eT35r
	 S4e7pBgS63WFVW7JAAlkVDb9OHftq0HQmpaQ2E8UVX1072aEcLcyhSd4aaz700YAde/u2
	 tiH0vZvQCtFskTfFNxWpIUIYBalXh+oNv9C2BhpFL1BwunhwlC67wvyJnpqVURNJuCsuq
	 vrdvAfEmrqpu5em3uQC1mYfBqpcWzHOhdiWMTtWYtxHB11ngI5pqAgitJw08xIojRdHzD
	 Z/mZLQhfrkPeJvuZtDHtirieLmFzzprpvCfO7Kj4WDLF2D1TCbN5dXi7P6gXh2Z0lhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665564;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=s4V8CzKAQSV59Xn12fvK1Auk3cHzrC3ciA7C4k+dlp0=;
	b=1T3T4UwUzi7SFYc5B30Vd68uBBQ394KyUKJMd9iaqSu4tUukOw1QjaFITPsvUxpMPh5x
	 EliZHLtylxtmMbpN8NxQJceFfihYHKCw4CDQykHf9SgzxdYy72AcEvnxhUDVJGarowgMs
	 ZeLYwltRLLnIbSwKRdh5u4Jc895FcUIU8K98ksZkqrp+Sfm3cHJuRT1+stYetvOt6TPpe
	 p+ptgzclPCpifWszM/PWGUafcNKVfN+gIkr/ADeB1+V2UGwWpgiehpUumdz1Z/DHoP+nJ
	 ffjgkhh/SANfbA9/55egZFW577F5KmLp4Fb2WL4PXQNAFrLId81i/rYUhgAgJKr3L4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TJ9BYraC;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332A8606A32D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TJ9BYraC
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1715614a12.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:46:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665563; x=1797270363;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=s4V8CzKAQSV59Xn12fvK1Auk3cHzrC3ciA7C4k+dlp0=;
        b=W/g+P51H/ZE1RzqXupOaYylD2239WuesNAtW5zoj0CeV5qScblgKss4wEtDUaI2vUj
         o+tiLHMJhWZXng+mzgGkZBXfAvidpBjny63q2qDmatNmVlG8/BKA1fByfUXwcd/67cda
         JmqjBNrTco+Ii/KFzuvDN53Y5HZjG6sMhwlo1ORkEt/32m12hbGHbkH1v7XWOHwk7ibB
         ripMs2RzzBooHXH9/flftUH+hnUEds06jnOb+fklRd+n6KpdK6pmc7kbLEFIdaQEc7Ff
         ISD2WN8c+FWMd9P8jhShHCfBCIqNHAqvLSxDPaDsbhtCy9F7hCrk17OSvduVD8Ay7LgT
         KFJQ==
X-Gm-Message-State: AB4q+uG7VryXdATbRAqnnFVtMRNh8Ealv/GRA+n2TXbKY0MsH/Vg26Uz
	Z1xOD9MBXX2WEHZ8nv8WYrLiOGBpl38NVZHIJHw3ipVXrsVKk994E3pTi6i59aMXi0Ar9uijfOb
	6ATae4KzVQedVNKD05l6j8Dew2T/AiaoLbETsV1WBQpi0m4cLNzgZXngJpwsGSmSNvuCdBPm1iP
	GhkLXzjBTRnFxcmUJBogKhpRHWfvARA56Xqsi0yA3ZgdbqKEphb7RA2OgJRvACpvJZDSBMYU3Q7
	b1+32fboX7+4eJp
X-Gm-Gg: AZFdTZfrzAhDqHFGUfqMjbFLHTSSuz8rxLEDbQAJxAAdq6Z/PO4G8qJrhfO0IAx0yaQ
	bzDaGyUkfKyQRBKB3q2EaYJAsTm4JKYFJwIP3E+bsEI/aCJuCRvOzUeRQ/GbQI7BoUs6QY50tVe
	tnvkCdFLNu9yFGBMngKt7ik1FkHpONCdfyAZ73DYwaGzFrgH5qnVdZj0qvK2vlkfIVfRX7pIvdw
	Yf3VheqiJL3fTUSorAho5kpwRyfRB+3X26qtcENH5mTcYebW/nXxlItOVIHcKvkvNnUQPQOxaqB
	WMZW/T3r3FmIpwYzZErLmj1yjFQjC4bV4ENiNEJ+l76yFPMqw/uxs1BP7ibVLXQS0671XBHXf8e
	2u2B8Rd1azUAJUAf9dg1gGO10mzPUFZYZfo9M/ROD0APzqBLvj6xnz73CbO37/GXKElb6iySOkd
	mgAod3WqmJ6mGHfHgTBvO1hJEs7fsTp44v+gX7haGN
X-Received: by 2002:a17:90b:2749:b0:3b4:c66d:262e with SMTP id 98e67ed59e1d1-3b5e06723a4mr9266577a91.64.1796665563246;
        Mon, 07 Dec 2026 09:46:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bdc121bsm94402a91.5.2026.12.07.09.46.02
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:46:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so609340285a.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 09:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796665562; x=1797270362; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4V8CzKAQSV59Xn12fvK1Auk3cHzrC3ciA7C4k+dlp0=;
        b=TJ9BYraCg55DOhKzwqMYzy3CkKDmF03dkHGI4vpY4e1h1HV1YCquEFXkaoac3L//Dm
         ukav2TshvKw/+Ekd7Yr+Gk58ew9xSg8QRt+w+jPB/eHjS9ScyK3Udnx6SnvGe2m/1p5I
         f4pyv7CsK3i4kQHGaWbZFYC4lskUz/n03D8o0=
X-Received: by 2002:a05:620a:3710:b0:949:bbc8:4965 with SMTP id af79cd13be357-94a82de43a3mr1562262085a.60.1796665561833;
        Mon, 07 Dec 2026 09:46:01 -0800 (PST)
X-Received: by 2002:a05:620a:3710:b0:949:bbc8:4965 with SMTP id af79cd13be357-94a82de43a3mr1562258185a.60.1796665561330;
        Mon, 07 Dec 2026 09:46:01 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4eba7asm985359185a.28.2026.12.07.09.45.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:46:00 -0800 (PST)
Message-ID: <5e81a4cd-c34e-402f-b5c8-70d4272b408b@broadcom.com>
Date: Mon, 7 Dec 2026 09:45:58 -0800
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
Subject: Re: [PATCH net-next 1/2] net: bcmgenet: keep FCS forwarding when
 exiting Wake-on-LAN
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, opendmb@gmail.com, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
References: <20261204230048.3554713-2-florian.fainelli@broadcom.com>
 <179651344306.3148.4944015682516225848@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <179651344306.3148.4944015682516225848@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/5/26 15:30, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] Not a bug in the final state of the series; kept only because
>    requires_validation=true.
> - [Low] Not a bug in the final state of the series; kept only because
>    requires_validation=true.
> 
> --
> 
> net: bcmgenet: keep FCS forwarding when exiting Wake-on-LAN
> 
> Before this change, bcmgenet_wol_power_up_cfg() always cleared
> priv->crc_fwd_en. It now sets it from NETIF_F_RXFCS in dev->features and
> clears CMD_CRC_FWD in UMAC_CMD only when the FCS is not wanted. This
> prepares for a later change that adds NETIF_F_RXFCS support.
> 
>> diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c b/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
>> index 984432952963a..ff34c4df4f4ab 100644
>> --- a/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
>> +++ b/drivers/net/ethernet/broadcom/genet/bcmgenet_wol.c
>> @@ -223,7 +223,8 @@ int bcmgenet_wol_power_up_cfg(struct bcmgenet_priv *priv,
>>   	}
>>   
>>   	clk_disable_unprepare(priv->clk_wol);
>> -	priv->crc_fwd_en = 0;
>> +	/* Keep forwarding the FCS if the user asked for it */
>> +	priv->crc_fwd_en = !!(dev->features & NETIF_F_RXFCS);
> 
> [Severity: Low]
> In bcmgenet_wol_power_up_cfg(), this assignment runs before the two
> "already reset" early returns:
> 
> 	reg = bcmgenet_umac_readl(priv, UMAC_MPD_CTRL);
> 	if (!(reg & MPD_EN))
> 		return -EPERM;	/* already reset so skip the rest */
> 	...
> 	reg = bcmgenet_hfb_reg_readl(priv, HFB_CTRL);
> 	if (!(reg & RBUF_ACPI_EN))
> 		return -EPERM;	/* already reset so skip the rest */
> 
> If either return is taken, bcmgenet_resume_noirq() falls through to
> bcmgenet_umac_reset(). bcmgenet_resume() then takes the "MAC was reset"
> path and calls init_umac().
> 
> In init_umac(), reset_umac() clears CMD_CRC_FWD. RBUF_SKIP_FCS, though,
> is set from crc_fwd_en:
> 
> 	if (priv->crc_fwd_en)
> 		reg |= RBUF_SKIP_FCS;
> 	else
> 		reg &= ~RBUF_SKIP_FCS;
> 
> Once RXFCS can be turned on, could RBUF_SKIP_FCS end up set while
> CMD_CRC_FWD is clear?
> 
> At this commit, crc_fwd_en is always 0 on this path, because
> NETIF_F_RXFCS is not in hw_features.
> 
> The follow-up patch "net: bcmgenet: add support for NETIF_F_RXFCS" covers
> this. bcmgenet_resume() calls bcmgenet_set_features(dev, dev->features)
> after init_umac() and before bcmgenet_netif_start() enables RX. After
> that patch, this call writes CMD_CRC_FWD, crc_fwd_en and RBUF_SKIP_FCS
> together. So by the end of the series, received frames should never see
> the mismatch.
> 
> [ ... ]
> 
>> @@ -248,10 +249,11 @@ int bcmgenet_wol_power_up_cfg(struct bcmgenet_priv *priv,
>>   	reg &= ~RBUF_ACPI_EN;
>>   	bcmgenet_hfb_reg_writel(priv, reg, HFB_CTRL);
>>   
>> -	/* Disable CRC Forward */
>> +	/* Disable CRC Forward unless NETIF_F_RXFCS needs it */
>>   	spin_lock_bh(&priv->reg_lock);
>>   	reg = bcmgenet_umac_readl(priv, UMAC_CMD);
>> -	reg &= ~CMD_CRC_FWD;
>> +	if (!priv->crc_fwd_en)
>> +		reg &= ~CMD_CRC_FWD;
>>   	bcmgenet_umac_writel(priv, reg, UMAC_CMD);
> 
> [Severity: Low]
> With this change, priv->crc_fwd_en is set from two different sources.
> bcmgenet_wol_power_up_cfg() sets it from the user's NETIF_F_RXFCS
> setting. bcmgenet_set_features() still reads it back from the hardware
> and never writes CMD_CRC_FWD:
> 
> 	/* Make sure we reflect the value of CRC_CMD_FWD */
> 	reg = bcmgenet_umac_readl(priv, UMAC_CMD);
> 	priv->crc_fwd_en = !!(reg & CMD_CRC_FWD);
> 
> bcmgenet_desc_rx() also strips the FCS whenever crc_fwd_en is set:
> 
> 	if (priv->crc_fwd_en) {
> 		skb_trim(skb, skb->len - ETH_FCS_LEN);
> 	}
> 
> Looking at this commit alone, wouldn't bcmgenet_desc_rx() trim the FCS
> that the new comment says the user asked to keep?
> 
> As the commit message says, this has no runtime effect at this commit.
> NETIF_F_RXFCS is not in hw_features, so the expression always evaluates
> to 0.
> 
> The follow-up patch "net: bcmgenet: add support for NETIF_F_RXFCS"
> resolves this by the end of the series. It makes bcmgenet_set_features()
> program CMD_CRC_FWD from NETIF_F_RXFCS. It also changes bcmgenet_desc_rx()
> to trim only when crc_fwd_en is set and NETIF_F_RXFCS is not.
> 
> [ ... ]
> 

As noted in the response to patch #2, I will be leaving this one as-is 
for v2.
-- 
Florian
