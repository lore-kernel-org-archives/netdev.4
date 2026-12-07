Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682972;
	b=YgMPTnEUFI+vC+w+6EvuyIoNiB6MzGzE+67PgikwP+4d6gg6DEWcSAvIoqbnILtBsnC4
	 qLcF0DDSCota3gJv+yjgFmvmhOTRAju1z9cn33xviAjzCkVqpBtUM5PVaqp0KT1IlIL+0
	 9tjCr/B14rhjbPSFBZbAhhCKKy1Hs6JmV1SkGjr4w+aF1k2uXRRYDUKzRS7VBXHY2Kaen
	 bVU8M6u7b1DJ24FrybayWPX4SGzbgUYth1dUvGTCRqr1zTG+sVwP+N8bcryzbTHSfq0ne
	 bVGYNfhSf5D1jnH6ThSZvU8EJ0MEOVZ7VXIPlWzCpuyYcVauxug/YMGH7WDyKa3HowA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682972;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=TZTRA4+XhBaMb0dUYgRB0kiubgBPCvwygMHoozIOz0o=;
	b=f6Er8kTQq/4IDUTzgxo2zO8jxCA+5QJkrLYLo8YhRnr3xDsohnqOhs9Bq1Zs9JPD4BDZ
	 4Mx5RSWA4lWuIbxI+nD7c+D7bOM0ZK05Eg339C8D6lz+A903AWrX2bj/SEz/Fw2eS7SG+
	 5PU7kbslI18vN+ydiqY4efRMQEkwXHGMETty5aToELxLcrXEgaE8dFErWdX+W/hFYyhMS
	 GxFl1hVJKItDrxVH+yyqh7jzNc+c72dK4fP73G3uaTlMm+PBZzduXrQ1g0TXYNvEbU1+W
	 3wraezNxjL5l3tfWHsWKxNHcTn8+G4/3IsjIlvsONcySrrWgkIA8SXu+ZTpA5nwv+Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TQSeackI;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A105C606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A105C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TQSeackI
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso1574375a12.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:36:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682971; x=1797287771;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TZTRA4+XhBaMb0dUYgRB0kiubgBPCvwygMHoozIOz0o=;
        b=yaQDgKYBx1RWQfFL9LT3CbXqdnpEw+5ySzsT1Wq2U8OUVxrikFwXaQpTz76DOvoa5z
         afOsclWscXZv2rnvfmeVJDmVLwDhiS3eH+SItgC7DphMfNWyrk1i3NYSlDhKMpcUut6p
         AkSzya23oeNAH/+Dq+bCO5pT371+lHlI84vfQvTAtbaKLKci3WYAfstkPXN1F2MM2ws8
         tsPAmDgXLsq8ib4lNwDF9KsiW3DdiySS6YfFgUQovu4eBM5iAFiw1eO1mjiCOdIMKenI
         TBT0sK0fbWFk7t5w6oLVUq1f0haT11XrvXMuEf3RLqYG/n30V3jT9hTc5vbvxFSwFS4D
         PX7Q==
X-Forwarded-Encrypted: i=1; AL+hErF2kOKuPnrM6vdNIxyAOYhDyTWFa9DHTaPchgSWFhduYlP8dlo06eCOaYN9P22JHLu28zIr4sQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z89e9Nl7HpzahxQUOZx4byre3ET9K6Is9KGK4ytmswNUi9eVKOg
	mktRScw1SdAHr3KMPVflKNgEb2RsPRx1qBmGB8G9KHgF/O8YovB9dvP98Bk1NW+rlfLJYK3Z8v7
	5IDQHXlXYP81oaL1MD45VMlQp6g9/gc7Q+niD09sohdDGwC46aYeRfuWaLmutNNmjvpYsgAvIpc
	joFhV124+Wkbyag+lwB6SnfaLZJyUda0XInWYKavOq1oXErVVjgJcL91sGrRrVfyxXvt+teqgWf
	uIjhVkTYnzddELh
X-Gm-Gg: AZFdTZfrqcuDqGC9NBLRWg8CLqv5L6A8BqNdr1Vc7MuFVyJlnyQKvJ1zGd6TZy+PyjW
	/13xcIoRmgY66pyYWUKwVXTfg/JleXjTlDSApRmt7ZnAjUDKslIQu1bJj/n1nec4wo0YzmUSphY
	DwgJOPPegMuQHUowBIKQaMPQFeKnCb9pdKTVx/wrlhfAkOYg3mQqloLsILj+uWDBw02kv10ofR2
	zX1pBlhgNHEM30Gcu7S1uuwMTgyo8ZXLa4WQl3zWaH+0wyS/vsLtXRQV080Dc5A46Tn+yfjJGqx
	B5SETVeS1CV0AYIdL8+YJ/OgNWxuReqSoasvxl9p2JGMq0EoRftIoXkOaOnnK+zG2RTtxoa7Y6C
	n7Ij01mC22GiKOLIZwmyfHun3ilQGcru3s7tfRoYfEvMleZubTEdwV0UgDN67Ru+GyCyOmm6Tn5
	zqjnl8j+4thu+KSzQaMqUknCQrE0W0H+RyCjVJpk/A
X-Received: by 2002:a05:6a20:a10d:b0:3de:46cc:b641 with SMTP id adf61e73a8af0-4155ef14c76mr13976135637.8.1796682970955;
        Mon, 07 Dec 2026 14:36:10 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-26.dlp.protect.broadcom.com. [144.49.247.26])
        by smtp-relay.gmail.com with ESMTPS id 41be03b00d2f7-ce15a295b37sm13343a12.25.2026.12.07.14.36.10
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:36:10 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd652c0385bso2413719a12.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796682969; x=1797287769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TZTRA4+XhBaMb0dUYgRB0kiubgBPCvwygMHoozIOz0o=;
        b=TQSeackIsX0azwF+rZhTqxTNzQJ5iCvyn6sR+N9OWd+Cnmv1B4vYNRVkNLcycZOwFh
         KSvwc330oU3Yw2tkexEtF/evOPcIyCel1oWo2SO6isBp/kqtuixLwXbzFz98Y3ZxpXYx
         BQnueFbxPTWdTNyD3wvZ+p3f+1F1ePpYkE+rc=
X-Forwarded-Encrypted: i=1; AL+hErGuduztIncFiBMCEfMm2Ov0a69R9U/ImfEmQPaor8FrMN46yeUmH7UzKUxsrIiL9e7EEE8y+8g=@vger.kernel.org
X-Received: by 2002:a17:90b:4f8f:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b5e0537856mr10219240a91.7.1796682968936;
        Mon, 07 Dec 2026 14:36:08 -0800 (PST)
X-Received: by 2002:a17:90b:4f8f:b0:3ac:bfa7:b079 with SMTP id 98e67ed59e1d1-3b5e0537856mr10219220a91.7.1796682968474;
        Mon, 07 Dec 2026 14:36:08 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca88sm1082471a91.3.2026.12.07.14.36.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:36:08 -0800 (PST)
Message-ID: <b92038c4-b688-4734-b26d-ddf20c0ef9f2@broadcom.com>
Date: Mon, 7 Dec 2026 14:36:06 -0800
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
Subject: Re: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for
 2.5G
To: Wadim Mueller <wafgo01@gmail.com>, netdev@vger.kernel.org,
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207221352.64396-1-wafgo01@gmail.com>
 <20261207221352.64396-5-wafgo01@gmail.com>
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
In-Reply-To: <20261207221352.64396-5-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/7/26 14:13, Wadim Mueller wrote:
> The IMP port of BCM53134 is a SerDes. Until now it worked only
> because CFE did set it up. After a switch reset it is in default
> mode and no traffic passes.
> 
> Do the same setup as the vendor driver: enable the IMP SerDes, put
> it in fiber mode and force 2.5G.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>   drivers/net/dsa/b53/b53_common.c | 29 +++++++++++++++++++++++++++++
>   drivers/net/dsa/b53/b53_regs.h   |  7 +++++++
>   2 files changed, 36 insertions(+)
> 
> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index 2a18a6393103..3b2ea282d00e 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1519,6 +1519,30 @@ static void b53_adjust_63xx_rgmii(struct dsa_switch *ds, int port,
>   		phy_modes(interface));
>   }
>   
> +static void b53_53134_serdes_write(struct b53_device *dev, u16 reg, u16 val)
> +{
> +	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
> +		    reg & 0xfff0);
> +	b53_write16(dev, B53_53134_SERDES_PAGE, 0x20 + (reg & 0xf) * 2, val);
> +}
> +
> +/* Force the IMP SerDes to 2.5G, sequence from the vendor driver */
> +static void b53_adjust_53134_serdes(struct b53_device *dev)
> +{
> +	b53_write8(dev, B53_53134_SGMII_CTRL_PAGE, B53_53134_SGMII_CTRL,
> +		   B53_53134_SGMII_IMP_EN);
> +
> +	b53_53134_serdes_write(dev, 0x8000, 0x0c2f);	/* stop PLL sequencer */
> +	b53_53134_serdes_write(dev, 0x8300, 0x010d);	/* fiber mode */
> +	b53_53134_serdes_write(dev, 0x8308, 0xc010);	/* force 2.5G */
> +	b53_53134_serdes_write(dev, 0x834a, 0x0001);	/* os2 mode */
> +	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
> +		    0x8000);
> +	b53_write16(dev, B53_53134_SERDES_PAGE, MII_BMCR * 2,
> +		    BMCR_FULLDPLX | BMCR_SPEED1000);
> +	b53_53134_serdes_write(dev, 0x8000, 0x2c2f);	/* start PLL sequencer */

I think you can use a few more checks here:

SGMII_STATUS (page 0xe6, offset 0x40) has PLL_LOCK, SPD_2P5G and 
LNK_STAT, but the patch never checks them.

> +}
> +
>   static void b53_adjust_531x5_rgmii(struct dsa_switch *ds, int port,
>   				   phy_interface_t interface)
>   {
> @@ -1678,6 +1702,11 @@ static void b53_phylink_mac_config(struct phylink_config *config,
>   		if (is531x5(dev) && phy_interface_mode_is_rgmii(interface))
>   			b53_adjust_531x5_rgmii(ds, port, interface);
>   
> +		if (dev->chip_id == BCM53134_DEVICE_ID &&
> +		    port == B53_CPU_PORT &&
> +		    interface == PHY_INTERFACE_MODE_2500BASEX)
> +			b53_adjust_53134_serdes(dev);
> +
>   		/* configure MII port if necessary */
>   		if (is5325(dev))
>   			b53_adjust_5325_mii(ds, port);
> diff --git a/drivers/net/dsa/b53/b53_regs.h b/drivers/net/dsa/b53/b53_regs.h
> index ee049927a63a..33ffc5903083 100644
> --- a/drivers/net/dsa/b53/b53_regs.h
> +++ b/drivers/net/dsa/b53/b53_regs.h
> @@ -60,6 +60,13 @@
>   /* CFP Configuration Registers Page */
>   #define B53_CFP_PAGE			0xa1
>   
> +/* BCM53134 IMP SerDes, MII registers at 2 * reg */
> +#define B53_53134_SERDES_PAGE		0x14

0x14 would be port 4's MII registers

> +#define  B53_53134_SERDES_BLKADDR	0x3e
> +#define B53_53134_SGMII_CTRL_PAGE	0xe6
> +#define  B53_53134_SGMII_CTRL		0x00
> +#define   B53_53134_SGMII_IMP_EN	BIT(0)

The datasheet calls this DETECT2P5_CTRL, a 32-bit register, bits 7:0 
DETECT2P5_CTRL_VALUE. There is no "SGMII IMP enable" bit. The patch does 
an 8-bit write of 1, so the macro names are misleading.
-- 
Florian
