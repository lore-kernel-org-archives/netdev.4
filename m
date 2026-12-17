Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529547;
	b=V29A221GbjUFx3fOKhblvu3pt7NPdCA8byUhxVeJqozygJiAaOgIDKUoLU/ShPmhC9uL
	 Wxo6ZU0aKWRSdTdnE6N49Zu5O1A72aA4WKnxHagS0K8S0FPqTYOtYrr0qnSJB3UeRwvIy
	 +J6S3wGjvNRpiRuiEe3blRYB68jLrCiE/LdlHCyRBf+0SDET/1kLLvc8ySoh+5YcCVg22
	 cuTn7gi3QKbyvIPWNDGfibv2CxLehX7i2EM5cw+6qOSSrTz3a0hhAjoMpDCyz4bZCwhYd
	 IxsB+Y46mlyG51mYS5d92h1C0CQD6OIYSBj047Z6u3lPqo4zEX8ARecrINHrWL27A4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529547;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=+t53PFH96I8hXeyeNu0SnUj+BMVeHUpd88HadYrv3wc=;
	b=B2LyKoCc+JC3QI9OKsUo6nY05TE7qpWjSbdJRiZUpzIYivr00ntOXSRtZhc8yHPgNbTa
	 n4v4Bd4ogUGvpom60JHPHerlVA4WEEwwdTK/ZstdC96KPXHOfjF13+8euB9uWgjlR/bi9
	 BjPC1cPRat06SWGAhUCxfc96nQHs9HxpxfLHb2cDCFIp4b60E9DEImWcSHFtBx8HgcSlN
	 5SCOewYdbnbDw9PcuBiGOJAOJfFtbrjbyQ2aztIi63w4dIKPydplu+y2n5g+OEUXBeGF1
	 irBt3uGBr2eT5xagVp9GxXV2CJDpTxuOnnpTH9b24oOFJTH6WrSedOG237Rwuf23gpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SK0QcYJq;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2961606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 17:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2961606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SK0QcYJq
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b7c4178744so11927777b3.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:45:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529546; x=1798134346;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+t53PFH96I8hXeyeNu0SnUj+BMVeHUpd88HadYrv3wc=;
        b=kmVFOHM84NjtafzGpPvS1IVxGRo/DpCRXvUg3yL0eEBO6/x/zzUrBI1yGLcOOadSM6
         nfri9RwZNrF/t5dqs4SXyQu2km7kidYFsE1PC+aeoWl/wKY0oJeR5457g7Jx8lR+8KG1
         Qsl5jjjKW3z5jo1QBYlt96xMPFA9cYwJohvWVfcWSR8mbUdqbBtzkQxL8SaKhzFH0dly
         0HgOBeCS9cp4QjWdlR9zNiL8PQlZ0ixIvs64ya9ytMnjWMVVMBFEUnuy7in7DoRXeLjR
         6VfmLXXYwx0/pIQUUvRQfp1xwJJ0YE8vqyxXgrcHyMdKj8JE3mxJEOUBh7krhdLz39T4
         NfNA==
X-Gm-Message-State: AB4q+uHoF70AxK0THB4rwmHmKcZefEMoY7+1WWMgPBDcKB8ppCd6jgRm
	FqiqAEXPjFBWFPwSPctcazgAxtoPxdLdeG/4cTYb2ALgTYc/chWKLTGmzRaww49YRRdd2e8ki3o
	SXxO55IowXEKb/U0Wb52QdtzWoiVsxgsSLZiLnMMlll9XWETqKhFpeNb2ZMxlVF+FGzxbLqOAxP
	2fUwdENWgV5qnKEICLO5xkdfo8byxcljUqK1noXGWRG9l3ltebB+o+hHlPdWLONFgdCYg9lJrdw
	WqRGhR5nDPJyMLZ
X-Gm-Gg: AZFdTZd5Xm3RaI9Tw/DK2RbDFW9lkzQrOBNOGdoCdP4+W4McwqN2iZX9czpPYGc0g2+
	XzbBYpRNgcuDgOeEvHG6AXK/3cANDnXwDFfguLOLbJbnXECevKVpcnP1sXZjY11OhuymLlq0CRC
	MapS5lbetH+1w2nWu0WqhJlsoU6VbigFNf/EakxqWxQr/ECGY/rAcPuhhITLUWn1g80lPABT5yf
	YHzi6gPYajkITQYzhveFabz75vp6FiWYtd8BD1fPq1wUfqisQgEB8+q0sEdG3t1WUImmayY1rwJ
	n8itW8KOvjMqXvORa7oWpd/N7pqq94roLlbO/zdqSbstnUGrcJ0dyjfHOStmsqHpU5+rb30y4ER
	W/XhxM5gLxXugWhArb9ynMr1QTK4U/pYGejiqvA49oymN+6XFxYS8A9F0glVZtR4p2RkSvby5xg
	YmP5BAe+totypnrAg/aaIWH5F7X9kcOjDecKolJ85vgcgtCY+l
X-Received: by 2002:a05:690c:e298:20b0:8b7:dfc8:d2f7 with SMTP id 00721157ae682-8b7dfc8d76bmr6877337b3.81.1797529545759;
        Thu, 17 Dec 2026 09:45:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b7a8483ee5sm2073637b3.52.2026.12.17.09.45.45
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:45:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41b099809so808463a91.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 09:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797529544; x=1798134344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+t53PFH96I8hXeyeNu0SnUj+BMVeHUpd88HadYrv3wc=;
        b=SK0QcYJq5W+k1RQ41GRRAPR5rRnATy4Kb1PDE+Asp/6R/ZZjDah0jqRX6QJt7q4PE0
         qOqRIFPDbxyGv/d7MtamrVYd/RmTBzhBbWwBvEX95LWrE+atGTn0k9w0f3jS2fZroxq7
         wd5El0e2O8Ukz5jbI4i8S9+M7FSnc9PeXkw7s=
X-Received: by 2002:a17:90b:53cb:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b96ffcbf9cmr2429776a91.38.1797529544472;
        Thu, 17 Dec 2026 09:45:44 -0800 (PST)
X-Received: by 2002:a17:90b:53cb:b0:3b4:1621:ba5d with SMTP id 98e67ed59e1d1-3b96ffcbf9cmr2429743a91.38.1797529543988;
        Thu, 17 Dec 2026 09:45:43 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af8c0sm8946793b3a.37.2026.12.17.09.45.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:45:43 -0800 (PST)
Message-ID: <94de6fc0-9565-44f9-a5c3-3d5faaaf3f99@broadcom.com>
Date: Thu, 17 Dec 2026 09:45:42 -0800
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
Subject: Re: [PATCH net-next v5 0/7] net: phy: broadcom: Add cable test
 support for BCM54210E
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>,
 Michael Walle <michael@walle.cc>, Jonathan Lemon <jonathan.lemon@gmail.com>
References: <20261217173525.2300801-1-florian.fainelli@broadcom.com>
 <179752921325.3303.668946694725543668@kernel.org>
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
In-Reply-To: <179752921325.3303.668946694725543668@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/17/26 09:40, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

I forgot to update the cover letter to provide the link to v4 which 
provided the answer to that question:

http://lore.kernel.org/r/747758a2-d766-49c0-8a48-fa91a96c2b04@broadcom.com
-- 
Florian
