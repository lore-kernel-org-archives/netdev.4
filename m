Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274373;
	b=OBtmBUiWX0y0IQ4u6BrbvbxrVb0Ppsw39zL69COwLTkJ/xwKbHK+lPQzBcaGjI0ODtRH
	 znpRSInsFp6xfMWvFOenLbOXzLv1Jd0ny1qdLUM/C+mgGOU1lxv1cFrJo6LCgbEf8JLeL
	 VIH4FQJJLqfPIFNYz9oZr0342ePttDQ5qwcdAP9jbR8gjUTa/FGqBacDEkL47TDTgs6yh
	 VvHwLYgKJyqLPm7GYApgl5MGmbZtxnb2GznfYz/tXFEqv+iI0moJmftYO/1qpUbt+ghtJ
	 x5GscqTf/9KGhSwMhoWSL2rFnNMnN0WTmxshdwGia3QOVmMQ8tHrncvVedRtlEJa4nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274373;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=TwU/IsLuk+sVY83FvcYBqBmZAOmvckS5N2uMwsNnxRQ=;
	b=APW64F2BcSh/rRzcOBH9w9hdi4Wvk2lY1bVngLVf2WyRv4MMbH5Fyr6AcfmHkyoLXHOl
	 F9wo4KsdlaktbXsUbFzW0dFUfAp/4/PezkYw/djtLNfDhVcSzNtKpSlKvJ8PBp9MhNboL
	 qA1kWIY9fjRuBq1hGBZzKDcWQxVi3ctOMwQU3GGK9p4dJPPfLyvGUnGfVydZ4KILKt3ym
	 ycdF/cGa74hCJLD2eN6epkiksYb6jUEmmb5btUpcDzNaPzCXswAXXmq/4xk4+NfBciqQg
	 fY/Tt1XPxO4HyTm+i3IxINiXAaz5iYHn83krar5C3Zz6wAUExHYiof5FTTnJG3xKIng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DKwWRlQ3;
	arc=none smtp.remote-ip=209.85.221.225
Received: from mail-vk1-f225.google.com (mail-vk1-f225.google.com [209.85.221.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35969606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 05:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35969606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DKwWRlQ3
Received: by mail-vk1-f225.google.com with SMTP id 71dfb90a1353d-5eadef147ffso10753227e0c.3
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 21:06:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796274372; x=1796879172;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=TwU/IsLuk+sVY83FvcYBqBmZAOmvckS5N2uMwsNnxRQ=;
        b=LKvBUAJvViihvhxHFYHDt56p3MDyzhKSwlDXIepLh5Zx9wyGwAcKLUCAtaADmyAUAU
         ptbsGt9+c+H9kcSShQ4h1kiEovPOUfmOQLBG2998kMnq05bGMAh/fyb9elFanI4VQuiA
         sBN7YlQQ3Th8ikBrA1p3BmYRROmDFqxQSiQp0oHrO+tQnUi/HhgCoY0XIwMfFRrbcwr/
         QODRJAFIO5T7V7/opp02LhiCpKoY78gXhtEcIh9iO0064ctBK1xuj48TKP3wYui3VkPC
         LAduJHdeJbBHipA024k6oV0/QvWBDUmrnPj2tjc/N14l3g5Culqbuz9I8ECSh3QM/IZx
         Eq7A==
X-Forwarded-Encrypted: i=1; AL+hErEXM4SnEUVKD65QESG3oDK36/rBMG4Gg4JfMGOyUsGcXViGckVtnepPDdWGLsMsbhWtCvZtYKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fcLhVqSC13dvQZDniFmDcdyhyUIhphCHan36StylolS4IAZRE
	8CyA7XFQTzm0i+DX18q3W+khBwTBumGwIZRT2TAQPEAu8ohijszFaL/VGwQB1g6JAculMSTmfOA
	dhiCjzD7XpZ8gF1tkdOXGV5/MGKIX2ln7HeFl8Pu/+SdjNfSYPvXnLVXrJfkEezhbCExMX+D7sk
	+TwBorAs1tK97U3tJ3HtidVb9kk4ZMMa5egeLfb1jcgoxnt2TdHn/T3jxVKxGZkPJ0f46cuZw4Y
	YIRTpRWJQWMA4EZ
X-Gm-Gg: AZFdTZdIJ13bGw+Mol3XHtnxIMl9MIBcWptDYk2hsP3UdWoAJOJu4hf5ETw4XWCVCrs
	RHNEkvzTEH9BtdMfyiibsnPPEVik8bpwCynafYDAWVqQLUbQwoQNX9hsaPF1NCMBI4wYNmdy60I
	w28f/s3js3ip+9uK5E2rlYDwmf4CFFRwJaqyzenTgnJf3Xfpfxj2+/7Dk/J++DfHofHpev15Wl/
	zd8i1sralglrb0VhmjJTCcPpONnkSbM/NXxet2caimqiwCm8ILHnKXSHsyTTj8sXN/VACfzL5Wy
	RegOrbuhKDqNkCh/Y10JhpvorVD+WK17xsmnOZeUujmrFPKIiRmLZ1gAOnUr1pGw1KKZFhU/rvB
	X5lWYgkkcyceb/nno8ym9Ulv8U0RoEufUzpB1Tq6RTTKS1/gLldfHrOU4pztAAS56FZI280oPru
	0eMq/AD6mMmW/NiCtQyUTvdUd/oyygh3tJugIQUB7+zVU=
X-Received: by 2002:a05:6122:628b:b0:5ea:d18e:dca5 with SMTP id 71dfb90a1353d-5ee8af76532mr34755866e0c.16.1796274372044;
        Wed, 02 Dec 2026 21:06:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-99e6e120c2esm3180920241.10.2026.12.02.21.06.11
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 21:06:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so12232839eec.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 21:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796274370; x=1796879170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TwU/IsLuk+sVY83FvcYBqBmZAOmvckS5N2uMwsNnxRQ=;
        b=DKwWRlQ3wQ219mdO+g9q8/kGV1SJfs5da8/inHOgRgUPF4qqI9ie6BDYFwlZzQI6Mn
         /H0Q9v16OboM3jsxFf0Zq7tvAaplcwg3m+XTkeA1bKW25qtQtn8TAqeuVx9mw40/NJyU
         S3ilpwAELxo1klEAfOu4s41UDa8FUo0LEyoqQ=
X-Forwarded-Encrypted: i=1; AL+hErGI9jieLnnZRtjrTlKhrLujEff6B4WKu5paFJ5vJMHr2beqN6ton4EFgn8NMJwvlmf8Y+SCYi8=@vger.kernel.org
X-Received: by 2002:a05:7301:4b10:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-386ab5ad528mr32357766eec.19.1796274369989;
        Wed, 02 Dec 2026 21:06:09 -0800 (PST)
X-Received: by 2002:a05:7301:4b10:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-386ab5ad528mr32357734eec.19.1796274369336;
        Wed, 02 Dec 2026 21:06:09 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm132235837eec.14.2026.12.02.21.06.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 21:06:08 -0800 (PST)
Message-ID: <1035afed-85d9-4a23-9a60-894a51e472a6@broadcom.com>
Date: Wed, 2 Dec 2026 21:06:08 -0800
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
Subject: Re: [PATCH net] net: dsa: bcm_sf2: don't warn when BCM4908 port 7 is
 not used
To: Kordian Chmielewski <kudzo51@gmail.com>, netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
References: <20261202095743.157195-1-kudzo51@gmail.com>
Content-Language: en-US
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
In-Reply-To: <20261202095743.157195-1-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/2/2026 1:58 AM, Kordian Chmielewski wrote:
> bcm_sf2_crossbar_setup() connects port 7 of the BCM4908 switch to the
> internal GPHY4 or to the RGMII pins, depending on the port's mode, and
> warns "Invalid port mode" otherwise. A device tree that does not use
> port 7, such as bcm94908.dts, leaves that mode at PHY_INTERFACE_MODE_NA,
> so bcm_sf2_crossbar_setup() hits the WARN on every call, from
> bcm_sf2_sw_probe() and from bcm_sf2_sw_resume(), although nothing is
> wrong.
> 
> Return before setting up the port 7 route when port 7 has no mode. The
> function did not write the register in that case before either, so
> only the warning goes away. A port 7 node without a valid phy-mode is
> treated the same way. A port 7 with a mode that the crossbar code does
> not handle still warns.
> 
> Fixes: a9349f08ec6c ("net: dsa: bcm_sf2: setup BCM4908 internal crossbar")
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>

Just a nit, and only if Sashiko requires you to respin: there is a 
disabled encoding with the value 0b11 which would be more appropriate 
for a disabled port than leave it to GPHY4, but that would be a 
potential behavioral change, potentially a subsequent change?
-- 
Florian

