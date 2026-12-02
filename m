Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242427;
	b=ZD3MjwPPS0No2dEYt9mH6hmMMBHl99X+AsUofYj8YNTYN80TLKpf+2OtBOCJgBd5dgSF
	 p4FP58/r/O9js3DfqNqqXkCuCYnihzP3Us+A7KJKh3iny16Zl2UJYk04yTE3+eYUNyucQ
	 z+MKIW0jsZqaVzn9jYj++uh3Ln+lhqkUmWssZCpNVKqVFxExmuk+BfynbHnlh0/lI4LX7
	 95CVBqHfHdyUgGQTxYu5SKx1oVY65vwdzsVyeSLX6RXlUEdC0n8dv12yHwwahrupSx7w+
	 SGKIa+bdYu2vV9WeoGkpvNJUBzfbw8L8VsgVORCAeFjhibvNz8lSpg2w6p/ivS3UShQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242427;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=TDN30d2z1hc9RsAcuYRGtUaFsAKSjtd/wY5Eqvrp4j0=;
	b=4QqGcRlMY9Ss1aUIX1JervxYs2zozXPekucCGo/PwJwAj6LZ5bC3OWrWqIN6uW+G1Ggb
	 AqKCcZcbSjcRNBPct/rl0qog3n8OBfcdoefIJfcxAFH/IHsg1/2Qd3l+HT11tcCELcvRZ
	 1SgA0J4IuaGQlY+4sBFNeL4DA2yhpHbR6kzPrqR6fIidTyZKIuTDRPZYcPfwdT8IdIT4P
	 AWw/GOvHSUlh433MwfS0kTpKDnhh4nSMJ+4jHvE9jcTB8Gjm7DHRfTdFXTh6oHD1nOeh9
	 gvJZGb2sZGNzxB1cL22jqKkyEyoLBLsvvQudEuohuYUygoaY2XhVvXkyFegNOfc19zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XInIMZVf;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB49606A32C
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 20:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB49606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XInIMZVf
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-386c71feeeaso11423643eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 12:13:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242426; x=1796847226;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TDN30d2z1hc9RsAcuYRGtUaFsAKSjtd/wY5Eqvrp4j0=;
        b=0fO9qSrwPERvxdMQ/t9oiqR5ldykwLX7WaDqsN3usOSIYCqGiNrFRMULrS6kUiY7t5
         iBvo/9XjLuajs89v98/dY/Ijtvqx3GMom81GZtUvp8UldOSBdm2y+qO9eQPzZVBH/egw
         aI3L6AeAsyHtmUW3pQ5ZOCMM5EN/YaqeYDKVbwGshopHJL9UpsIbWzdXOXQwc9EBVkCY
         +5AkmUvurW+kyYto98R+SCWxmjYtVr+eXlDCDsotpja3oh/J0gpXb2l6cu0ad7qM/CKV
         TfzpQXWP2QD3PGEk7MmNEd5aNpu08y8R14XZAXkLydRKsHSRF8vKj7kL+ivolWrTtiVo
         1mYg==
X-Gm-Message-State: APuU4Z+BPiAwDGSmNaZ1tXfNl+FdwDeTICvbnNiPTa3vjKIjqn7hud76
	CCLLe/cAxAmw9ke9cCAUbMMRr2Y8Nj4Agcn0jCH7EL6vLa5D6IxCshYs7HTN7fefPGG/eIuHq/P
	iD45X2b0nIc977meG9OhWrhrJt3nHoqngp836YOaovk0dpbZSW3bY9Lb7QBWfMesMN+o82pdYlX
	ec/ZYsBLmYOOPTpOTElIG4S4zsHUQR33DR4S8W86ghVZda64+d/0uLVNqeNWxFs9h67mb11/M8g
	5dgd0A0UJP5eOC7
X-Gm-Gg: AZFdTZeslu14osoNZmeV7WLUfgb5PxrhY6FjInjutyQbmZ9WoeVMMsDJtEzx5VzQQCD
	RBoEu/vbiFuZj9uqnIqykWnPGTSmoz4PX8bVljS8ce7AGGqDPQWOBK2Q1GjcMOIKdUPXB9OM7km
	8uUHTWj/ALM169FRyjxpdww5Vzd/r2iMRgagE6zF8I1ST1W17hcJgc/GHcUN3le1IB1w69uULOl
	DmCcbcbqoHACqvc5TgYBfsL71KBWW9y01vJ4ZqRW0shsSCY/GsVSzZlb703VVPDk0O2+Zo5vkCd
	he+Z93Ju0QLSgfau9QAfcTUPX8qYWg/68BY2xSvV/NUcruiYLF5lriKtdhUyAuhyG7DRXNs1f/N
	RiKXkRn6fc3eR1po7SDM6WcbwSPD62lqU97J2OZVuEEO2ArycIpCH8fS1N6xV5U4p2KmXMsZzaf
	ef2vKkkSKHfL9NrNjuNVYJK6AUi2EFtAA6IxiPQpi+KdU=
X-Received: by 2002:a05:693c:8817:20b0:387:312c:1d5f with SMTP id 5a478bee46e88-387312c1dccmr3652890eec.21.1796242425368;
        Wed, 02 Dec 2026 12:13:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3856466a037sm6858994eec.1.2026.12.02.12.13.44
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 12:13:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f1f2fafeaso1498754585a.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 12:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796242424; x=1796847224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TDN30d2z1hc9RsAcuYRGtUaFsAKSjtd/wY5Eqvrp4j0=;
        b=XInIMZVfYCrPIY7TzhxM2VpHa97GAT6xDpHcVMWtQ74UgUZd/UI/9VYejUJWMmqKuH
         Zi5ckt1192LPgyXxji+TNyLAsYUlpXCx9iio1kozfpMRuyy4pNMWvp1wOIV4SWMLLhMN
         kE3zDjaJHgTGruZ+J6lxmqTUbHwSRL97FJcPY=
X-Received: by 2002:a05:620a:8081:b0:944:192:85f1 with SMTP id af79cd13be357-949ba9dd015mr7616742085a.48.1796242424186;
        Wed, 02 Dec 2026 12:13:44 -0800 (PST)
X-Received: by 2002:a05:620a:8081:b0:944:192:85f1 with SMTP id af79cd13be357-949ba9dd015mr7616738385a.48.1796242423778;
        Wed, 02 Dec 2026 12:13:43 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb4219c4sm3185544685a.41.2026.12.02.12.13.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 12:13:43 -0800 (PST)
Message-ID: <c7984fbb-fb37-4eb5-818b-14f11a709d3f@broadcom.com>
Date: Wed, 2 Dec 2026 12:13:41 -0800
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
Subject: Re: [PATCH net-next V4] net: dsa: b53: prefer CPU port 8 for
 Northstar devices
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, Jonas Gorski <jonas.gorski@gmail.com>
Cc: netdev@vger.kernel.org, Rosen Penev <rosenp@gmail.com>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>
References: <20261202103450.24657-1-zajec5@gmail.com>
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
In-Reply-To: <20261202103450.24657-1-zajec5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/2/26 02:34, Rafał Miłecki wrote:
> From: Rafał Miłecki <rafal@milecki.pl>
> 
> Port 8 allows using all switch features as in opposite to ports 5 and 7.
> 
> Signed-off-by: Rafał Miłecki <rafal@milecki.pl>
> ---
> V4: Add check for NULL pointer
> 
>   drivers/net/dsa/b53/b53_common.c | 27 +++++++++++++++++++++++++++
>   1 file changed, 27 insertions(+)
> 
> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index ee2d27732c0c..53625090131e 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -758,6 +758,32 @@ void b53_disable_port(struct dsa_switch *ds, int port)
>   }
>   EXPORT_SYMBOL(b53_disable_port);
>   
> +static struct dsa_port *b53_preferred_default_local_cpu_port(struct dsa_switch *ds)
> +{
> +	struct b53_device *dev = ds->priv;
> +	struct dsa_port *cpu_dp;
> +
> +	/*
> +	 * Northstar SoCs devices have 3 Ethernet controllers and 3 CPU ports:
> +	 * 5 (IMP1), 7, 8 (IMP0). This design was meant for dual IMP setups when
> +	 * WAN traffic goes to port 5 and LAN traffic goes to port 8.
> +	 *
> +	 * While all 3 ports support Broadcom header, ports 5 and 7 have their
> +	 * limitations. Features that relay on trapping to CPU (e.g. EAP, STP)
> +	 * won't work when using those as CPU ones.

typo: s/relay/rely/

> +	 *
> +	 * Prefer CPU port 8 if available.
> +	 */
> +	if (is5301x(dev)) {

Appreciate you want to be somewhat conservative here but the list is 
much longer, in fact, we should probably implement this by exception, 
the norm is to use port 8, and the exception is to use another one.
-- 
Florian
