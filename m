Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671842;
	b=DV1ofTAEXB1zGQto2U9X4DtCIVEUTp1ZUvNhxXOz8G9fnDr1r+S/q5zUb6aOfkjKX6Js
	 ada6pcMMsTgZuB+lypzt0EgVQEUIzvRBWWZZ98wWvtdNzdlO3tJG4hOmXFadzMShm5HgM
	 dB1oPvzh0nsEArwnJZbnp583Y/j+oyn95L4MJhysScOP+2GA5lb9oTm5l3ilztXB2lSL/
	 /wqVT2bqUnK3egk5vnw2/sJNo+A68LnnHaEmrVB80A2KssptZjuL1tPiliFKtuaHTWFnC
	 cDHO3PdFEEpwV4JA35guH8P8BJSmiC5T4f7I+a46ITj9VzYDmKEGfzkDF9QIpQx1Vig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671842;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=TMDv52TRU/qxMypiKFyIKK97bqmJE7JGGFcuRkzvRAw=;
	b=0LnRdYy1IyUFBrJ+sT8bL3AFrivjlsxDI0DbGtSpEg1YewsfjMakPJ1+KcpHG5pjEumD
	 pp5gEi6HahG2h80cEQtH8H1mW7qBHZl2BJVTeoU61Ua3ng8HMbJXzV/YGDoWtA+/x/xVf
	 aJZF/ampkwa8h491kQqv5NIJsl8xRyIow3nbgFP8AUx+N4WlDYJZZC/1MOlC1mAfqgb2e
	 o7Zz6tbaD3/6hZWOTNOZq99H6ccSP1YgPO+pB+C/zCUEP6RGnQI7eZSxN9pwgiQbQSo/f
	 EezLmnqgxIeboP29JxEAAUlFtDImcrtT+rg5/WVlKMiBVgsIjLMGGYmEdSiCKYVbRPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y1ZM9YM8;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87407606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87407606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y1ZM9YM8
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2279983a91.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:30:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671841; x=1797276641;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TMDv52TRU/qxMypiKFyIKK97bqmJE7JGGFcuRkzvRAw=;
        b=Fszf4SpuCIRKIB7AjJLYWLVUEl+19lZX47ZJQn7cQB0dLhzOvWUSk8562z6JfuIMOl
         /ipo3EJoPZ166HiOhZTjVaml+Ra58r7sR0CEgDcdKUflEsiqKSpjWU6emYHCyyFX6bRi
         5ikOnmRjbvxUp8L1REBMS5ZkCFP9cAccbvjiHoF4+ivm0WCb5cdSouN6NQhExt9Py8OZ
         N64+50Qe05ScTR9zgJt0cr9zStZ44hmjiauM36HkkBWISBnv5nayofQJEMfTjnoj7xcu
         IXLDWvw+Enz34zezfP9SI2lAn11kJrlSpn1yPEbET8q3x0JSE92ZpA1vughF98yAT55b
         skFg==
X-Gm-Message-State: AB4q+uE1dafyhFrWJFOFXS7ecSNBS0SkBIZnc/Logvw9hcgX+x3+hdQe
	nTibtrf08HaCBQdt+cdoc0fV01Brq0Ajn2vgBcdxMjCYwoMuPCdghGJVqtXqVppPl971J15OlN3
	hdYnm+8ucDb2fYNsGbpj/85E6LyT0WHmlTLhZSm4KiErpxWEsC740QrJMOKc+zNhhXWgAnVugf/
	srTTJ/nxHLSHj0TTAXABKk+s/0jdIXvH1zosSOBisnTbmvv53GNxgHpI/gowf7lhZMFAMD99YmJ
	uEH925PnASgo1Pm
X-Gm-Gg: AZFdTZd0ljMTG3Jqz0U4alNyDgpdLAA8/RzV8n4wsX4UF/G51i6FAKO9/r9AjakkhGV
	vZPC/wb6OkzZ+rfLwxOUw7COnvAi7JHl0yTqxkRu4rvI8gmHz5NfmJm6OU4ErKrpSzw9I7fi/PC
	EHkpbd9pD/kCxcIptqQ1Dz0kTpYVMHqAPlnCW9Pl3af/AtGB9yDexK90ePvIBldc+05mDMW8oYP
	f0h4lW5rrA1L1E0YmGo7BQhUHgzrxPc9nRcPjwEOo7O5xss0WJJAVkqNxj8O1NYVMB1QAhPfWKd
	17JFwdCmCLw9cMWLuFHswUq27iY4adQyF01/vVujvKY6gAH9cfJlW2q/z0oauGmBM0jPJ2B9bUC
	Q/eEA98CCZsK5bbZFZ4RyXzEI0DOV86jmL5w1t/gby00ZHY5Fb0g+ugC0C372f5h7nmG3Bgcrd4
	yvLOoJXDCXQStDNVK9pWJ/alFTu+FGR0F3nRXr7yH5
X-Received: by 2002:a17:90b:3d8d:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b5e06be122mr11361339a91.63.1796671840805;
        Mon, 07 Dec 2026 11:30:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd56ca9sm270491a91.6.2026.12.07.11.30.40
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:30:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495dd0f07eso760003185a.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796671839; x=1797276639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMDv52TRU/qxMypiKFyIKK97bqmJE7JGGFcuRkzvRAw=;
        b=Y1ZM9YM8WouhYFe8r8c/5/BRjPM2pASotkJa4K4vaPGP1Wddr7jegulSMSnkFuNn2J
         SfEd6q2wz6MNYyceCMajmwS7mSHBNtnbCwcVRtZnNjr9bcOtf5DsZko2EXuH4Bvworv8
         NPGJDZCbHjdk5GnLtByfxPEN08CVZUlG6LhJo=
X-Received: by 2002:a05:620a:471f:b0:93f:3829:8492 with SMTP id af79cd13be357-94a82f3f3a5mr1655724285a.78.1796671839287;
        Mon, 07 Dec 2026 11:30:39 -0800 (PST)
X-Received: by 2002:a05:620a:471f:b0:93f:3829:8492 with SMTP id af79cd13be357-94a82f3f3a5mr1655715885a.78.1796671838532;
        Mon, 07 Dec 2026 11:30:38 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1003500585a.12.2026.12.07.11.30.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 11:30:38 -0800 (PST)
Message-ID: <c2e8c1d6-550f-438c-83a6-a7a5b047b66d@broadcom.com>
Date: Mon, 7 Dec 2026 11:30:35 -0800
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
Subject: Re: [PATCH net-next v2 4/4] net: phy: broadcom: Recover BCM54210E
 from aborted cable tests
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com
References: <20261204233633.3790143-5-florian.fainelli@broadcom.com>
 <179651565647.3148.14123507342197810039@kernel.org>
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
In-Reply-To: <179651565647.3148.14123507342197810039@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/5/26 16:07, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 3 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] bcm54210e_soft_reset() (drivers/net/phy/broadcom.c) adds a
>    BMCR_RESET through genphy_soft_reset() to every cable-test abort on…

The reset is still needed to stop a stuck ECD run, but I agree with the 
way it was hooked in, see below.

> - [Medium] net: phy: broadcom: bcm54210e_soft_reset() falsely clears
>    phydev->suspended

Agreed. Adding a .soft_reset callback makes phy_init_hw() clear 
phydev->suspended after every call, including when no reset took place. 
In v3 the .soft_reset callback is gone. The reset is done at the start 
of bcm54xx_config_init() when the state is PHY_CABLETEST, as suggested, 
so phylib's view of the power state is not affected.

> - [Medium] net: phy: broadcom: bcm54210e_soft_reset() drops unpolled PHY
>    stats counters

Agreed. v3 calls bcm_phy_update_stats_shadow() before the reset. The 
abort path runs with phydev->lock held, so no additional locking is needed.

> - [Low] Any error inside bcm54210e_soft_reset()
>    (drivers/net/phy/broadcom.c) is returned to phy_init_hw().
> 
> --
> 
> net: phy: broadcom: Recover BCM54210E from aborted cable tests
> 
> This patch adds a five second timeout to the BCM54210E cable test. It also
> adds a .soft_reset callback that resets the PHY through genphy_soft_reset()
> when phy_init_hw() runs while the state is still PHY_CABLETEST. When WoL is
> enabled, the WoL filter registers, WoL interrupt mask and TOP_MISC_LED_CTL
> are saved before the reset and restored after it.
> 
>> diff --git a/drivers/net/phy/broadcom.c b/drivers/net/phy/broadcom.c
>> index 19b97beb8be8d..3b32c15e4dd60 100644
>> --- a/drivers/net/phy/broadcom.c
>> +++ b/drivers/net/phy/broadcom.c
> 
> [ ... ]
> 
>> +static int bcm54210e_soft_reset(struct phy_device *phydev)
>> +{
>> +	static const u16 wol_regs[] = {
>> +		BCM54XX_WOL_MPD_DATA1(0), BCM54XX_WOL_MPD_DATA1(1),
>> +		BCM54XX_WOL_MPD_DATA1(2), BCM54XX_WOL_MPD_DATA2(0),
>> +		BCM54XX_WOL_MPD_DATA2(1), BCM54XX_WOL_MPD_DATA2(2),
>> +		BCM54XX_WOL_MASK(0), BCM54XX_WOL_MASK(1), BCM54XX_WOL_MASK(2),
>> +		BCM54XX_WOL_INT_MASK, BCM54XX_TOP_MISC_LED_CTL,
>> +	};
> 
> [Severity: Medium]
> What happens to the PTP timestamping configuration across this reset?

I cannot confirm that BMCR_RESET clears those registers, but the cached 
state in struct bcm_ptp_private would be stale if it does. v3 adds a new 
patch before this one that splits the register programming out of 
bcm_ptp_hwtstamp_set() and re-applies it from bcm54xx_ptp_config_init() 
when a configuration is active, so it runs after the reset.

> 
> The commit message says "A soft reset may clear register settings outside
> config_init()", and this list covers the WoL and LED registers. It does
> not cover the PTP expansion registers that bcm_ptp_hwtstamp_set() programs
> at runtime:
> 
> drivers/net/phy/bcm-phy-ptp.c:bcm_ptp_hwtstamp_set() {
>      ...
> 	bcm_phy_write_exp(priv->phydev, TX_EVENT_MODE, mode);
>      ...
> 	bcm_phy_write_exp(priv->phydev, RX_EVENT_MODE, mode);
> 
> 	bcm_phy_write_exp(priv->phydev, SLICE_CTRL, ctrl);
> 
> 	if (ctrl & SLICE_TX_EN)
> 		bcm_phy_write_exp(priv->phydev, TX_TS_CAPTURE, TX_TS_CAP_EN);
>      ...
> }
> 
> PTP is only attached to PHY_ID_BCM54210E, the same device that now gets
> the reset. After the reset, config_init() runs
> bcm54xx_config_init()->bcm54xx_ptp_config_init()->bcm_ptp_config_init().
> That path only writes NSE_CTRL, TIME_SYNC, DPLL_SELECT, TIMECODE_CTRL,
> SHADOW_CTRL and SYNC_IN_DIVIDER.
> 
> priv->hwts_rx and priv->tx_type in struct bcm_ptp_private survive the
> reset. So bcm_ptp_rxtstamp() and bcm_ptp_txtstamp() keep treating
> timestamping as enabled.
> 
> If BMCR_RESET clears these registers, would TX timestamp requests sit in
> tx_queue until they expire? Would RX PTP frames arrive without inserted
> timestamps, with no error reported?
> 
> Before this patch the BCM54210E entry had no .soft_reset, so phy_init_hw()
> on the abort path never reset the chip.
> 
> The LED routing has a smaller version of the same gap. TOP_MISC_LED_CTL is
> only preserved when BCM54XX_WOL_EN is set. bcm_phy_set_wol() with
> wolopts == 0 clears WOL_EN but leaves BCM54XX_LED4_SEL_INTR set in
> TOP_MISC_LED_CTL. Is that LED setting expected to be lost in that case?

TOP_MISC_LED_CTL is now saved and restored regardless of whether WoL is 
enabled.

> 
>> +	u16 wol_values[ARRAY_SIZE(wol_regs)];
>> +	int wol_ctl, ret;
>> +	unsigned int i;
> 
> [ ... ]
> 
>> +	wol_ctl = bcm_phy_read_exp(phydev, BCM54XX_WOL_MAIN_CTL);
>> +	if (wol_ctl < 0)
>> +		return wol_ctl;
>> +
>> +	/* Preserve the programmed wake filters and interrupt routing. */
>> +	if (wol_ctl & BCM54XX_WOL_EN) {
>> +		for (i = 0; i < ARRAY_SIZE(wol_regs); i++) {
>> +			ret = bcm_phy_read_exp(phydev, wol_regs[i]);
>> +			if (ret < 0)
>> +				return ret;
>> +
>> +			wol_values[i] = ret;
>> +		}
>> +	}
>> +
>> +	ret = genphy_soft_reset(phydev);
>> +	if (ret < 0) {
>> +		phydev_err(phydev, "Failed to reset PHY after cable test: %d\n",
>> +			   ret);
>> +		return ret;
>> +	}
> 
> [Severity: Medium]
> Are the PHY error and LPI counters lost across this reset?

Yes, bcm_phy_update_stats_shadow() is called to preserve those.

> 
> The counters behind bcm54xx_get_stats() are clear-on-read in the
> PHY. They only reach priv->stats when bcm_phy_update_stats_shadow()
> runs, which is why bcm54xx_suspend() flushes them before powering
> down:
> 
> drivers/net/phy/broadcom.c:bcm54xx_suspend() {
>      ...
> 	mutex_lock(&phydev->lock);
> 	bcm_phy_update_stats_shadow(phydev, priv->stats);
> 	mutex_unlock(&phydev->lock);
>      ...
> }
> 
> bcm54210e_soft_reset() calls genphy_soft_reset() without a similar
> flush. Anything counted since the last ethtool -S read is then
> discarded. That happens on every aborted cable test:
> 
> - on the new -ETIMEDOUT path,
> - on a status read error,
> - on phy_stop() during the test.
> 
> In the phy_stop() case, phy_abort_cable_test() runs phy_init_hw()
> before phy_suspend() reaches bcm54xx_suspend(). The flush there
> runs only after the counters are already gone.
> 
> Should the reset path call bcm_phy_update_stats_shadow() on
> priv->stats before genphy_soft_reset()? The abort path already runs
> with phydev->lock held, so it could not take the lock the way
> bcm54xx_suspend() does.
> 
> [Severity: Low]
> What state is the PHY left in if one of these error returns is taken?

With the reset moved into config_init() it is best effort: a failed read 
only skips the corresponding restore, a failed reset is logged, and 
config_init() always runs to completion, so auto power-down and the 
other defaults are re-applied.

pw-bot: cr
-- 
Florian
